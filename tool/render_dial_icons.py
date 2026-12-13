"""Render the original Dial / root-and-equals identity, without source bitmaps.

Run python3 tool/render_dial_icons.py with CairoSVG 2.8.2. No build-time
dependency. The SVG is the editable master. Sizes come from the platform
asset catalogs; adaptive and splash vectors use the same centre lines.
"""

import io
import re
import struct
from pathlib import Path
from xml.etree import ElementTree as ET

import cairosvg

ROOT = Path(__file__).resolve().parent.parent
WEB = ROOT / "flutter/web"
ASSETS = ROOT / "flutter/assets/branding"
ANDROID = ROOT / "android/app/src/main/res"
SPLASH = ROOT / "tool/platform_templates/android/res/drawable"
MASTER = ASSETS / "supercalculator-mark.svg"
XML = MASTER.read_text()
spec = ET.fromstring(XML)
parts = [
    (p.attrib["id"], p.attrib["d"], p.attrib["stroke"], p.attrib["stroke-width"])
    for p in spec.iter()
    if p.tag.endswith("path")
]
assert [p[0] for p in parts] == ["curve", "axisX", "axisY"]


def render(size, style="round"):
    source = XML
    if style in ("opaque", "safe"):
        source = source.replace('rx="12"', 'rx="0"')
    if style == "safe":
        source = source.replace(
            "<g stroke-linecap=",
            '<g transform="translate(4.8 4.8) scale(.8)" stroke-linecap=',
        )
    return cairosvg.svg2png(
        bytestring=source.encode(), output_width=size, output_height=size
    )


def vector(art, content, size=108):
    return f"""<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="{size}dp" android:height="{size}dp"
    android:viewportWidth="{art}" android:viewportHeight="{art}">
{content}
</vector>
"""


def lines(mono=False):
    return "\n".join(
        f'    <path android:name="{name}" android:strokeColor="{"#FFFFFFFF" if mono else color}" '
        f'android:strokeWidth="{width}" android:strokeLineCap="round" '
        f'android:strokeLineJoin="round" android:pathData="{d}" />'
        for name, d, color, width in parts
    )


def ico():
    frames = [(size, render(size)) for size in (16, 24, 32, 48, 64, 128, 256)]
    data = io.BytesIO()
    data.write(struct.pack("<HHH", 0, 1, len(frames)))
    offset = 6 + 16 * len(frames)
    for size, frame in frames:
        data.write(
            struct.pack(
                "<BBBBHHII", size % 256, size % 256, 0, 0, 1, 32, len(frame), offset
            )
        )
        offset += len(frame)
    for _, frame in frames:
        data.write(frame)
    return data.getvalue()


def main():
    (ROOT / "SuperCalculator.ico").write_bytes(ico())
    (ASSETS / "supercalculator-icon-512.png").write_bytes(render(512))
    (WEB / "favicon.png").write_bytes(render(64))
    for size in (192, 512):
        (WEB / "icons" / f"Icon-{size}.png").write_bytes(render(size))
        (WEB / "icons" / f"Icon-maskable-{size}.png").write_bytes(render(size, "safe"))
    for p in ASSETS.rglob("*.png"):
        if p.parent.name != "AppIcon.appiconset":
            continue
        m = re.search(r"(\d+(?:\.\d+)?)x\1(?:@(\d+)x)?\.png", p.name)
        if m is None:
            raise ValueError(p)
        size = int(float(m[1]) * int(m[2] or 1))
        p.write_bytes(render(size, "opaque" if "ios" in p.parts else "round"))
    for name, size in [
        ("mdpi", 48),
        ("hdpi", 72),
        ("xhdpi", 96),
        ("xxhdpi", 144),
        ("xxxhdpi", 192),
    ]:
        (ANDROID / f"mipmap-{name}" / "ic_launcher.png").write_bytes(render(size))
    dest = ANDROID / "drawable"
    (dest / "ic_launcher_background.xml").write_text(
        vector(
            108,
            '  <path android:fillColor="#103D38" android:pathData="M0 0H108V108H0Z" />',
        )
    )
    for name in ("foreground", "monochrome"):
        g = '<group android:translateX="14.4" android:translateY="14.4" android:scaleX="1.65" android:scaleY="1.65">'
        (dest / f"ic_launcher_{name}.xml").write_text(
            vector(108, g + "\n" + lines(name == "monochrome") + "\n  </group>")
        )
    box = '    <path android:fillColor="#103D38" android:pathData="M12 0H36Q48 0 48 12V36Q48 48 36 48H12Q0 48 0 36V12Q0 0 12 0Z"/>'
    group = '  <group android:name="mark" android:pivotX="24" android:pivotY="24">'
    (SPLASH / "sc_splash_glyph.xml").write_text(
        vector(48, group + "\n" + box + "\n" + lines() + "\n  </group>", 140)
    )


if __name__ == "__main__":
    main()
