#!/usr/bin/env python3
"""Dependency-free regression checks for Python wrappers and the native ABI."""
from __future__ import annotations

import ctypes
import importlib.util
import math
import random
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from finance_calc import irr, loan_monthly_payment
from probability_calc import conditional_probability, event_union, variance_discrete


class BackendTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.temp = tempfile.TemporaryDirectory()
        cls.addClassCleanup(cls.temp.cleanup)
        folder = Path(cls.temp.name)
        library = folder / "calc_core.so"
        subprocess.run(
            ["gcc", "-std=c11", "-Wall", "-Wextra", "-Wpedantic", "-Werror",
             "-O2", "-fPIC", "-shared", str(ROOT / "calc_core.c"), "-lm",
             "-o", str(library)],
            check=True,
        )
        shutil.copy(ROOT / "calc_bridge.py", folder)
        spec = importlib.util.spec_from_file_location("tested_bridge", folder / "calc_bridge.py")
        assert spec is not None and spec.loader is not None
        bridge = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(bridge)
        cls.engine = bridge.CalcEngine
        cls.lib = ctypes.CDLL(str(library))
        cls.lib.evaluate.argtypes = [ctypes.c_char_p, ctypes.c_double]
        cls.lib.evaluate.restype = ctypes.c_double

    def test_rectangular_sparse_matrix(self):
        rows, cols, vals = [2, 0, 1], [1, 0, 0], [4.0, 1.0, 3.0]
        self.assertEqual(self.engine.sparse_spmv(3, 2, rows, cols, vals, [2, 3]), [2, 6, 12])
        self.assertEqual(self.engine.sparse_from_triplets(3, 2, rows, cols, vals), [1, 0, 3, 0, 0, 4])
        self.assertIsNone(self.engine.sparse_spmv(3, 2, rows, cols, vals, [2]))
        self.assertIsNone(self.engine.sparse_from_triplets(3, 2, rows[:1], cols, vals))
        self.assertIsNone(self.engine.sparse_from_triplets(1000000, 1000000, rows, cols, vals))

    def test_finance(self):
        self.assertAlmostEqual(loan_monthly_payment(1200, 1e-16, 12), 100)
        self.assertIsNone(loan_monthly_payment(1200, math.nan, 12))
        self.assertIsNone(irr([-100, 10000]))  # root outside documented clamp
        self.assertAlmostEqual(irr([-100, 110]), 10)

    def test_probability(self):
        self.assertIsNone(conditional_probability(0.9, 0.2))
        self.assertIsNone(event_union(0.9, 0.9, 0.1))
        self.assertAlmostEqual(event_union(0.8, 0.7, 0.6), 0.9)
        self.assertEqual(variance_discrete([1e12, 1e12 + 2], [.5, .5]), 1.0)

    @unittest.skipUnless(importlib.util.find_spec("numpy"), "NumPy is not installed")
    def test_legacy_distributions(self):
        from stat_dist import BinomialDist, ChiSquaredDist, FDist, PoissonDist, StudentTDist

        self.assertAlmostEqual(float(StudentTDist(1).cdf(12)), .5 + math.atan(12) / math.pi, places=12)
        self.assertTrue(math.isfinite(float(StudentTDist(1000).pdf(0))))
        self.assertAlmostEqual(float(BinomialDist(1000, .5).pmf(500)), .02522501817836, places=10)
        self.assertAlmostEqual(float(BinomialDist(1000, .5).cdf(500)), .51261250908918, places=9)
        self.assertEqual(BinomialDist(1000, .5).ppf(.5), 500)
        self.assertAlmostEqual(float(PoissonDist(1).cdf(2)), 2.5 / math.e, places=12)
        self.assertEqual(PoissonDist(1000).ppf(.5), 1000)
        self.assertEqual(float(PoissonDist(0).pmf(1)), 0)
        self.assertTrue(math.isfinite(float(ChiSquaredDist(1000).pdf(1000))))
        self.assertTrue(math.isfinite(float(FDist(1000, 1000).pdf(1))))

    def test_random_arithmetic(self):
        rng = random.Random(20261206)

        def expression(depth):
            if depth == 0:
                n = rng.randint(-8, 8)
                return f"({n})", float(n)
            left, a = expression(depth - 1)
            right, b = expression(depth - 1)
            op = rng.choice("+-*")
            result = {"+": a + b, "-": a - b, "*": a * b}[op]
            return f"({left}{op}{right})", result

        for _ in range(1000):
            source, expected = expression(rng.randint(1, 4))
            self.assertEqual(self.lib.evaluate(source.encode(), 0), expected, source)

    def test_malformed_expressions(self):
        for source in ["1+", "1..2", "sin()", "1+*2", "(1/0)^0", "1,2+", "1e309"]:
            self.assertTrue(math.isnan(self.lib.evaluate(source.encode(), 0)), source)


if __name__ == "__main__":
    unittest.main(verbosity=2)
