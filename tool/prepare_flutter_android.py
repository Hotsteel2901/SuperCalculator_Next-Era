"""Opt in the generated v2 Flutter host only. Safe to repeat after flutter create."""

from pathlib import Path
import xml.etree.ElementTree as ET

MANIFEST = (
    Path(__file__).resolve().parents[1]
    / "flutter/android/app/src/main/AndroidManifest.xml"
)
ANDROID = "{http://schemas.android.com/apk/res/android}"
FLAG = ANDROID + "enableOnBackInvokedCallback"


def prepare(manifest: Path) -> None:
    source = manifest.read_text(encoding="utf-8")
    app = ET.fromstring(source).find("application")
    if app is None or not any(
        node.get(ANDROID + "name") == "flutterEmbedding"
        and node.get(ANDROID + "value") == "2"
        for node in app.findall("meta-data")
    ):
        raise ValueError("Expected a Flutter embedding v2 application")
    if any(activity.get(FLAG) == "false" for activity in app.findall("activity")):
        raise ValueError("Remove the activity-level back opt-out before building")
    if app.get(FLAG) == "true":
        return
    if app.get(FLAG) is not None or source.count("<application") != 1:
        raise ValueError("Review the custom host application before changing it")
    source = source.replace(
        "<application",
        '<application\n        android:enableOnBackInvokedCallback="true"',
        1,
    )
    if ET.fromstring(source).find("application").get(FLAG) != "true":
        raise ValueError("Failed to opt in the generated Flutter host")
    manifest.write_text(source, encoding="utf-8")


if __name__ == "__main__":
    prepare(MANIFEST)
    print("Flutter embedding v2: android:enableOnBackInvokedCallback=true")
