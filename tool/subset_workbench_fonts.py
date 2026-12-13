"""Rebuild the offline UI fallbacks. Requires fonttools 4.61.1 and the
Noto CJK / Noto core fonts listed in flutter/assets/fonts/NOTICE.txt.
No network or build-time dependency; all three subsets are checked in.
"""

import hashlib
from pathlib import Path
import sys

from fontTools import subset
from fontTools.ttLib import TTFont

FLUTTER = Path(__file__).resolve().parents[1] / "flutter"
SOURCE = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("/usr/share/fonts")
OUT = FLUTTER / "assets" / "fonts"
FONTS = [
    (
        "SCWorkbench",
        "opentype/noto/NotoSansCJK-Regular.ttc",
        "b76b0433203017ca80401b2ee0dd69350349871c4b19d504c34dbdd80541690a",
    ),
    (
        "SCMath",
        "truetype/noto/NotoSansMath-Regular.ttf",
        "8242bd1e55368b27e32455260754cf9aa58f3ad7ea80664b66c21f1b09910d6c",
    ),
    (
        "SCIndices",
        "truetype/noto/NotoSans-Regular.ttf",
        "89c3c497f618fdaa0b2d1e98fef93582f28c71debd2c4a8cdf41f190ced2909d",
    ),
]


def main() -> None:
    characters = set(range(0x20, 0x7F)) | set(range(0x2070, 0x20A0))
    for path in (FLUTTER / "lib").rglob("*"):
        if path.suffix in {".dart", ".arb"}:
            characters.update(map(ord, path.read_text(encoding="utf-8")))
    characters.update(range(0x2200, 0x2300))
    characters.update(range(0x0390, 0x03CA))
    for family, source, digest in FONTS:
        path = SOURCE / source
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f"Unexpected version: {path}")
        collection = source.endswith("ttc")
        font = TTFont(path, fontNumber=2 if collection else 0, recalcTimestamp=False)
        subsetter = subset.Subsetter()
        subsetter.populate(unicodes=characters)
        subsetter.subset(font)
        characters.difference_update(font.getBestCmap())
        for entry in font["name"].names:
            if entry.nameID in {1, 3, 4, 6, 16, 18, 21}:
                entry.string = family.encode(entry.getEncoding())
        if "CFF " in font:
            cff = font["CFF "].cff
            cff.fontNames = [family]
            cff.topDictIndex[0].FamilyName = family
            cff.topDictIndex[0].FullName = family
        font.save(OUT / (family + (".otf" if collection else ".ttf")))
        print(f"{family}: {len(font.getBestCmap())} mapped characters")


if __name__ == "__main__":
    main()
