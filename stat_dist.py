"""
Statistical Distribution Calculator for SuperCalculator.

Implements common probability distributions using only numpy (no scipy).
Supports:
  - Normal (Gaussian) distribution
  - Student's t-distribution
  - Chi-squared distribution
  - F-distribution
  - Binomial distribution
  - Poisson distribution

Each distribution provides:
  - PDF / PMF (probability density / mass function)
  - CDF (cumulative distribution function)
  - PPF (percent-point function / inverse CDF)
  - Random sampling (for visualization)
"""

import math
import numpy as np
from typing import Any

# Type alias for array-like inputs (ndarray, scalar float, or list of floats)
ArrayLike = np.ndarray | float | list[float]


def _trapz(y: np.ndarray, x: np.ndarray) -> float:
    """Trapezoidal integration that works on both NumPy 1.x and 2.x.

    NumPy 2.0 removed ``np.trapz`` in favour of ``np.trapezoid``.  Keep a
    single call site so the desktop statistics module does not crash on a
    modern NumPy install.
    """
    trapezoid = getattr(np, "trapezoid", None)
    if trapezoid is not None:
        return float(trapezoid(y, x))
    return float(np.trapz(y, x))  # type: ignore[attr-defined]


# ---------------------------------------------------------------------------
#  Helper: Gamma and Beta functions via Lanczos approximation
# ---------------------------------------------------------------------------

def _beta_inc_reg(a: float, b: float, x: float) -> float:
    """Regularized incomplete beta via a bounded continued fraction."""
    if not all(math.isfinite(v) for v in (a, b, x)) or a <= 0 or b <= 0:
        return math.nan
    if x <= 0:
        return 0.0
    if x >= 1:
        return 1.0
    if x > (a + 1) / (a + b + 2):
        return 1.0 - _beta_inc_reg(b, a, 1.0 - x)

    def nonzero(v: float) -> float:
        return v if abs(v) >= 1e-300 else math.copysign(1e-300, v)

    qab = a + b
    c = 1.0
    d = 1.0 / nonzero(1.0 - qab * x / (a + 1))
    h = d
    for m in range(1, 1001):
        m2 = 2 * m
        aa = m * (b - m) * x / ((a - 1 + m2) * (a + m2))
        d = 1.0 / nonzero(1.0 + aa * d)
        c = nonzero(1.0 + aa / c)
        h *= d * c
        aa = -(a + m) * (qab + m) * x / ((a + m2) * (a + 1 + m2))
        d = 1.0 / nonzero(1.0 + aa * d)
        c = nonzero(1.0 + aa / c)
        delta = d * c
        h *= delta
        if abs(delta - 1) < 3e-14:
            log_factor = (a * math.log(x) + b * math.log1p(-x)
                          - math.lgamma(a) - math.lgamma(b) + math.lgamma(a + b))
            return min(1.0, max(0.0, math.exp(log_factor) * h / a))
    return math.nan


def _igamma(a: float, x: float) -> float:
    """Lower regularized incomplete gamma function P(a, x) via series."""
    if x < 0.0:
        return 0.0
    if x == 0.0:
        return 0.0
    if np.isinf(x) or x >= 1e10:
        return 1.0
    if x < a + 1:
        # Series representation
        ap = a
        summation = 1.0 / a
        delta = summation
        for _ in range(1, 20000):
            ap += 1.0
            delta *= x / ap
            summation += delta
            if abs(delta) < abs(summation) * 1e-15:
                break
        else:
            return math.nan
        return summation * np.exp(-x + a * np.log(x) - math.lgamma(a))
    else:
        # Continued fraction
        b = x + 1.0 - a
        c = 1e30
        d = 1.0 / b
        h = d
        for i in range(1, 20000):
            an = -i * (i - a)
            b += 2.0
            d = an * d + b
            if abs(d) < 1e-300:
                d = np.sign(d) * 1e-300 if d != 0 else 1e-300
            c = b + an / c
            if abs(c) < 1e-300:
                c = np.sign(c) * 1e-300 if c != 0 else 1e-300
            d = 1.0 / d
            delta = d * c
            h *= delta
            if abs(delta - 1.0) < 1e-14:
                break
        else:
            return math.nan
        return 1.0 - h * np.exp(-x + a * np.log(x) - math.lgamma(a))


# ---------------------------------------------------------------------------
#  Normal Distribution N(mu, sigma^2)
# ---------------------------------------------------------------------------

class NormalDist:
    """Normal (Gaussian) distribution with parameters mu and sigma."""

    def __init__(self, mu: float = 0.0, sigma: float = 1.0):
        self.mu = float(mu)
        self.sigma = float(abs(sigma))
        if not math.isfinite(self.mu) or not math.isfinite(self.sigma) or self.sigma == 0:
            raise ValueError("sigma must be positive")

    def pdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        z = (x - self.mu) / self.sigma
        return np.exp(-0.5 * z * z) / (self.sigma * np.sqrt(2 * np.pi))

    def cdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        z = (x - self.mu) / (self.sigma * np.sqrt(2))
        return 0.5 * (1.0 + np.vectorize(_erf_approx)(z))

    def ppf(self, q: float) -> float:
        q = float(q)
        if q <= 0 or q >= 1:
            raise ValueError("q must be in (0, 1)")
        return self.mu + self.sigma * np.sqrt(2) * _erfinv_approx(2 * q - 1)

    def sample(self, n: int = 1) -> np.ndarray:
        return np.random.normal(self.mu, self.sigma, n)

    def mean(self) -> float:
        return self.mu

    def var(self) -> float:
        return self.sigma ** 2

    def std(self) -> float:
        return self.sigma


def _erf_approx(x: float) -> float:
    """Approximation of erf(x) using Abramowitz & Stegun."""
    sign = 1 if x >= 0 else -1
    x = abs(x)
    t = 1.0 / (1.0 + 0.3275911 * x)
    poly = t * (0.254829592 + t * (-0.284496736 + t * (1.421413741 + t * (-1.453152027 + t * 1.061405429))))
    return sign * (1.0 - poly * np.exp(-x * x))


def _erfinv_approx(y: float) -> float:
    """Inverse erf using rational approximation (Abramowitz & Stegun 26.2.23)."""
    # For small range, use Newton's method with erf approximation
    if y < -1 or y > 1:
        raise ValueError("y must be in [-1, 1]")
    if abs(y) >= 1.0:
        return float(np.sign(y))
    if abs(y) < 1e-10:
        return y * np.sqrt(np.pi) / 2.0
    # Initial guess
    a = 0.147
    ln = np.log(1 - y * y)
    s = np.sign(y)
    t = 2.0 / (np.pi * a) + ln / 2.0
    result = s * np.sqrt(np.sqrt(t * t - ln / a) - t)
    # Newton refinement
    for _ in range(5):
        e = _erf_approx(result) - y
        de = 2.0 / np.sqrt(np.pi) * np.exp(-result * result)
        result -= e / de
    return result


# ---------------------------------------------------------------------------
#  Student's t-distribution
# ---------------------------------------------------------------------------

class StudentTDist:
    """Student's t-distribution with nu degrees of freedom."""

    def __init__(self, nu: float = 1.0):
        self.nu = float(nu)
        if not math.isfinite(self.nu) or self.nu <= 0:
            raise ValueError("nu must be positive")

    def pdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        nu = self.nu
        coeff = math.exp(math.lgamma((nu + 1) / 2) - math.lgamma(nu / 2)) / math.sqrt(nu * math.pi)
        return coeff * (1.0 + x * x / nu) ** (-(nu + 1) / 2)

    def cdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        result = np.zeros_like(x)
        for i, value in enumerate(x.ravel()):
            xi = float(value)
            if math.isnan(xi):
                result.flat[i] = math.nan
            elif xi == 0:
                result.flat[i] = 0.5
            else:
                beta = _beta_inc_reg(self.nu / 2, 0.5, self.nu / (self.nu + xi * xi))
                result.flat[i] = 1.0 - beta / 2 if xi > 0 else beta / 2
        return result

    def ppf(self, q: float) -> float:
        q = float(q)
        if q <= 0 or q >= 1:
            raise ValueError("q must be in (0, 1)")
        # Use bisection with CDF, dynamically expanding range
        lo, hi = -10.0, 10.0
        while float(self.cdf(np.array([lo]))[0]) > q:
            lo *= 2
        while float(self.cdf(np.array([hi]))[0]) < q:
            hi *= 2
        for _ in range(100):
            mid = (lo + hi) / 2.0
            if float(self.cdf(np.array([mid]))[0]) < q:
                lo = mid
            else:
                hi = mid
        return (lo + hi) / 2.0

    def mean(self) -> float:
        if self.nu > 1:
            return 0.0
        raise ValueError("mean undefined for nu <= 1")

    def var(self) -> float:
        if self.nu > 2:
            return self.nu / (self.nu - 2)
        raise ValueError("variance undefined for nu <= 2")


# ---------------------------------------------------------------------------
#  Chi-squared distribution
# ---------------------------------------------------------------------------

class ChiSquaredDist:
    """Chi-squared distribution with k degrees of freedom."""

    def __init__(self, k: float = 1.0):
        self.k = float(k)
        if not math.isfinite(self.k) or self.k <= 0:
            raise ValueError("k must be positive")

    def pdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        k = self.k
        result = np.zeros_like(x)
        mask = x > 0
        xm = x[mask]
        log_pdf = (k / 2 - 1) * np.log(xm) - xm / 2 - \
                  (k / 2) * np.log(2) - math.lgamma(k / 2)
        result[mask] = np.exp(log_pdf)
        return result

    def cdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        result = np.zeros_like(x)
        x_flat = x.ravel()
        for i in range(x_flat.size):
            xi_val = float(x_flat[i])
            if xi_val <= 0:
                result.flat[i] = 0.0
            else:
                result.flat[i] = _igamma(self.k / 2, xi_val / 2)
        return result

    def ppf(self, q: float) -> float:
        q = float(q)
        if q <= 0 or q >= 1:
            raise ValueError("q must be in (0, 1)")
        lo, hi = 0.0, 1.0
        while float(self.cdf(np.array([hi]))[0]) < q:
            hi *= 2
        for _ in range(100):
            mid = (lo + hi) / 2.0
            if float(self.cdf(np.array([mid]))[0]) < q:
                lo = mid
            else:
                hi = mid
        return (lo + hi) / 2.0

    def mean(self) -> float:
        return self.k

    def var(self) -> float:
        return 2 * self.k


# ---------------------------------------------------------------------------
#  F-distribution
# ---------------------------------------------------------------------------

class FDist:
    """F-distribution with d1 and d2 degrees of freedom."""

    def __init__(self, d1: float = 1.0, d2: float = 1.0):
        self.d1 = float(d1)
        self.d2 = float(d2)
        if not math.isfinite(self.d1) or not math.isfinite(self.d2) or self.d1 <= 0 or self.d2 <= 0:
            raise ValueError("d1 and d2 must be positive")

    def pdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        d1, d2 = self.d1, self.d2
        result = np.zeros_like(x)
        mask = x > 0
        xm = x[mask]
        log_pdf = (d1 / 2) * np.log(d1) + (d2 / 2) * np.log(d2) + \
                  ((d1 / 2) - 1) * np.log(xm) - \
                  ((d1 + d2) / 2) * np.log(d1 * xm + d2) + \
                  math.lgamma((d1 + d2) / 2) - \
                  math.lgamma(d1 / 2) - \
                  math.lgamma(d2 / 2)
        result[mask] = np.exp(log_pdf)
        return result

    def cdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        result = np.zeros_like(x)
        x_flat = x.ravel()
        for i in range(x_flat.size):
            xi_val = float(x_flat[i])
            if xi_val <= 0:
                result.flat[i] = 0.0
            elif np.isinf(xi_val) or xi_val >= 1e10:
                result.flat[i] = 1.0
            else:
                z = self.d1 * xi_val / (self.d1 * xi_val + self.d2)
                result.flat[i] = _beta_inc_reg(self.d1 / 2, self.d2 / 2, z)
        return result

    def ppf(self, q: float) -> float:
        q = float(q)
        if q <= 0 or q >= 1:
            raise ValueError("q must be in (0, 1)")
        lo, hi = 0.0, 1.0
        while float(self.cdf(np.array([hi]))[0]) < q:
            hi *= 2
        for _ in range(100):
            mid = (lo + hi) / 2.0
            if float(self.cdf(np.array([mid]))[0]) < q:
                lo = mid
            else:
                hi = mid
        return (lo + hi) / 2.0

    def mean(self) -> float:
        if self.d2 > 2:
            return self.d2 / (self.d2 - 2)
        raise ValueError("mean undefined for d2 <= 2")


# ---------------------------------------------------------------------------
#  Binomial distribution
# ---------------------------------------------------------------------------

class BinomialDist:
    """Binomial distribution B(n, p)."""

    def __init__(self, n: int = 10, p: float = 0.5):
        self.n = int(n)
        self.p = float(p)
        if self.n < 0 or not (0 <= self.p <= 1):
            raise ValueError("n must be non-negative and p in [0, 1]")

    def pmf(self, k: ArrayLike) -> np.ndarray:
        k = np.asarray(k, dtype=np.float64)
        result = np.zeros_like(k)
        k_flat = k.ravel()
        for i in range(k_flat.size):
            if not math.isfinite(k_flat[i]):
                result.flat[i] = math.nan if math.isnan(k_flat[i]) else 0.0
                continue
            ki_val = int(float(k_flat[i]))
            if float(k_flat[i]) != ki_val:
                result.flat[i] = 0.0
                continue
            if 0 <= ki_val <= self.n:
                if self.p == 0.0:
                    result.flat[i] = 1.0 if ki_val == 0 else 0.0
                elif self.p == 1.0:
                    result.flat[i] = 1.0 if ki_val == self.n else 0.0
                else:
                    log_pmf = (math.lgamma(self.n + 1) -
                               math.lgamma(ki_val + 1) -
                               math.lgamma(self.n - ki_val + 1) +
                               ki_val * np.log(self.p) +
                               (self.n - ki_val) * math.log1p(-self.p))
                    result.flat[i] = np.exp(log_pmf)
        return result

    def cdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        result = np.zeros_like(x)
        for i, value in enumerate(x.ravel()):
            if math.isnan(value):
                result.flat[i] = math.nan
            elif value < 0:
                result.flat[i] = 0.0
            elif value >= self.n or self.p == 0:
                result.flat[i] = 1.0
            elif self.p != 1:
                k = math.floor(value)
                result.flat[i] = _beta_inc_reg(self.n - k, k + 1, 1 - self.p)
        return result

    def ppf(self, q: float) -> int:
        q = float(q)
        if not math.isfinite(q) or not 0 <= q <= 1:
            raise ValueError("q must be in [0, 1]")
        if q == 0 or self.p == 0:
            return 0
        if q == 1 or self.p == 1:
            return self.n
        lo, hi = 0, self.n
        while lo < hi:
            mid = (lo + hi) // 2
            value = float(self.cdf(mid))
            if not math.isfinite(value):
                raise ArithmeticError("Binomial CDF did not converge")
            if value >= q:
                hi = mid
            else:
                lo = mid + 1
        return lo

    def mean(self) -> float:
        return self.n * self.p

    def var(self) -> float:
        return self.n * self.p * (1 - self.p)


# ---------------------------------------------------------------------------
#  Poisson distribution
# ---------------------------------------------------------------------------

class PoissonDist:
    """Poisson distribution Poisson(lambda)."""

    def __init__(self, lam: float = 1.0):
        self.lam = float(lam)
        if not math.isfinite(self.lam) or self.lam < 0:
            raise ValueError("lambda must be non-negative")

    def pmf(self, k: ArrayLike) -> np.ndarray:
        k = np.asarray(k, dtype=np.float64)
        result = np.zeros_like(k)
        k_flat = k.ravel()
        for i in range(k_flat.size):
            if not math.isfinite(k_flat[i]):
                result.flat[i] = math.nan if math.isnan(k_flat[i]) else 0.0
                continue
            ki_val = int(float(k_flat[i]))
            if float(k_flat[i]) != ki_val:
                result.flat[i] = 0.0
                continue
            if ki_val >= 0:
                if self.lam == 0.0:
                    result.flat[i] = 1.0 if ki_val == 0 else 0.0
                else:
                    log_pmf = ki_val * np.log(self.lam) - self.lam - \
                              math.lgamma(ki_val + 1)
                    result.flat[i] = np.exp(log_pmf)
        return result

    def cdf(self, x: ArrayLike) -> np.ndarray:
        x = np.asarray(x, dtype=np.float64)
        result = np.zeros_like(x)
        for i, value in enumerate(x.ravel()):
            if math.isnan(value):
                result.flat[i] = math.nan
            elif value < 0:
                result.flat[i] = 0.0
            elif self.lam == 0 or math.isinf(value):
                result.flat[i] = 1.0
            else:
                result.flat[i] = 1.0 - _igamma(math.floor(value) + 1, self.lam)
        return result

    def ppf(self, q: float) -> int:
        q = float(q)
        if not math.isfinite(q) or not 0 <= q <= 1:
            raise ValueError("q must be in [0, 1]")
        if q == 0 or self.lam == 0:
            return 0
        if q == 1:
            raise ValueError("Poisson quantile is unbounded at q=1")
        lo, hi = 0, max(1, math.ceil(self.lam * 2))
        for _ in range(64):
            value = float(self.cdf(hi))
            if not math.isfinite(value):
                raise ArithmeticError("Poisson CDF did not converge")
            if value >= q:
                break
            hi *= 2
        else:
            raise ArithmeticError("Poisson quantile did not converge")
        while lo < hi:
            mid = (lo + hi) // 2
            value = float(self.cdf(mid))
            if not math.isfinite(value):
                raise ArithmeticError("Poisson CDF did not converge")
            if value >= q:
                hi = mid
            else:
                lo = mid + 1
        return lo

    def mean(self) -> float:
        return self.lam

    def var(self) -> float:
        return self.lam


# ---------------------------------------------------------------------------
#  Distribution registry
# ---------------------------------------------------------------------------

DISTRIBUTIONS: dict[str, dict[str, Any]] = {
    "normal": {
        "name_en": "Normal (Gaussian)",
        "name_zh": "正态分布（高斯）",
        "params": [("mu", "Mean (μ)", "μ", 0.0), ("sigma", "Std Dev (σ)", "σ", 1.0)],
        "class": NormalDist,
        "pdf_label_en": "PDF",
        "pdf_label_zh": "概率密度函数",
    },
    "t": {
        "name_en": "Student's t",
        "name_zh": "学生 t 分布",
        "params": [("nu", "Degrees of Freedom (ν)", "ν", 5.0)],
        "class": StudentTDist,
        "pdf_label_en": "PDF",
        "pdf_label_zh": "概率密度函数",
    },
    "chi2": {
        "name_en": "Chi-squared",
        "name_zh": "卡方分布",
        "params": [("k", "Degrees of Freedom (k)", "k", 3.0)],
        "class": ChiSquaredDist,
        "pdf_label_en": "PDF",
        "pdf_label_zh": "概率密度函数",
    },
    "f": {
        "name_en": "F-distribution",
        "name_zh": "F 分布",
        "params": [("d1", "df1 (ν₁)", "ν₁", 5.0), ("d2", "df2 (ν₂)", "ν₂", 10.0)],
        "class": FDist,
        "pdf_label_en": "PDF",
        "pdf_label_zh": "概率密度函数",
    },
    "binomial": {
        "name_en": "Binomial",
        "name_zh": "二项分布",
        "params": [("n", "Number of Trials (n)", "n", 20), ("p", "Probability (p)", "p", 0.5)],
        "class": BinomialDist,
        "pdf_label_en": "PMF",
        "pdf_label_zh": "概率质量函数",
    },
    "poisson": {
        "name_en": "Poisson",
        "name_zh": "泊松分布",
        "params": [("lam", "Rate (λ)", "λ", 5.0)],
        "class": PoissonDist,
        "pdf_label_en": "PMF",
        "pdf_label_zh": "概率质量函数",
    },
}


def create_distribution(name: str, **params: Any) -> Any:
    """Create a distribution instance by name."""
    if name not in DISTRIBUTIONS:
        raise ValueError(f"Unknown distribution: {name}")
    dist_info = DISTRIBUTIONS[name]
    dist_class = dist_info["class"]
    return dist_class(**params)


def get_distribution_names(lang: str = "en") -> list[tuple[str, str]]:
    """Get list of distribution names for display."""
    return [(k, v[f"name_{lang}"] if f"name_{lang}" in v else v["name_en"])
            for k, v in DISTRIBUTIONS.items()]


def get_pdf_x_range(dist_name: str, params: dict[str, Any], n_points: int = 500) -> np.ndarray:
    """Get appropriate x-range for plotting a distribution's PDF/PMF."""
    if dist_name == "normal":
        mu: float = float(params.get("mu", 0))
        sigma: float = abs(float(params.get("sigma", 1)))
        return np.linspace(mu - 4 * sigma, mu + 4 * sigma, n_points)
    elif dist_name == "t":
        return np.linspace(-6.0, 6.0, n_points)
    elif dist_name == "chi2":
        k = float(params.get("k", 3))
        return np.linspace(0.0, max(k + 4 * np.sqrt(2 * k), 1.0), n_points)  # type: ignore
    elif dist_name == "f":
        d2 = float(params.get("d2", 10))
        return np.linspace(0.01, min(d2 / max(d2 - 2.0, 0.1) + 3.0, 10.0), n_points)
    elif dist_name == "binomial":
        n: int = int(params.get("n", 20))
        return np.arange(0, n + 1, dtype=np.float64)
    elif dist_name == "poisson":
        lam: float = float(params.get("lam", 5))
        return np.arange(0, int(lam + 4 * np.sqrt(lam)) + 1, dtype=np.float64)
    else:
        return np.linspace(-5.0, 5.0, n_points)
