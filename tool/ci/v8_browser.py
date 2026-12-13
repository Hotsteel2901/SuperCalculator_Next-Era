"""Run against flutter/build/web under its repository deployment prefix."""

import http.server
import json
from pathlib import Path
import threading
import os
from playwright.sync_api import sync_playwright

directory = Path(os.environ["SC_WEB"]).resolve()
out = Path(os.environ["SC_BROWSER"]).resolve()
out.mkdir(parents=True, exist_ok=True)
prefix = "/SuperCalculator_Next-Era/"


class Site(http.server.SimpleHTTPRequestHandler):
    def translate_path(self, path):
        from urllib.parse import unquote, urlsplit

        path = unquote(urlsplit(path).path)
        if not path.startswith(prefix):
            return "/dev/null"
        local = (directory / path[len(prefix) :]).resolve()
        return str(local) if local.is_relative_to(directory) else "/dev/null"

    def log_message(self, *args):
        pass


server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Site)
url = f"http://127.0.0.1:{server.server_port}{prefix}"
thread = threading.Thread(target=server.serve_forever, daemon=True)
thread.start()
with sync_playwright() as p:
    browser = p.chromium.launch(
        executable_path=os.environ.get("CHROMIUM", "/usr/bin/chromium"),
        args=[
            "--disable-dev-shm-usage",
            "--enable-unsafe-swiftshader",
            "--disable-background-networking",
        ],
    )
    print("Chromium", browser.version, flush=True)

    def run(
        locale,
        theme,
        size,
        tag,
        path="",
        scale=1,
        seed="amber",
        mobile=True,
        semantics=True,
    ):
        if os.getenv("SC_CASES") and tag not in os.environ["SC_CASES"].split(","):
            return
        context = browser.new_context(
            viewport={"width": size[0], "height": size[1]},
            device_scale_factor=1,
            is_mobile=mobile,
            has_touch=mobile,
            locale=locale,
            color_scheme=theme,
            reduced_motion="reduce" if tag.endswith("reduced") else "no-preference",
        )
        init = {
            "seedPalette": seed,
            "locale": "english" if locale.startswith("en") else "simplifiedChinese",
            "themeMode": theme,
            "cornerStyle": "squircle",
            "textScale": scale,
            "monetEnabled": False,
        }
        context.add_init_script(
            "if(!localStorage.getItem('flutter.supercalculator.next_era.settings.v1'))localStorage.setItem('flutter.supercalculator.next_era.settings.v1',"
            + json.dumps(json.dumps(json.dumps(init)))
            + ");"
        )
        page = context.new_page()
        external = []

        def no_external(route):
            if route.request.url.startswith(url):
                route.continue_()
            else:
                from urllib.parse import urlsplit

                external.append(urlsplit(route.request.url).hostname)
                route.abort()

        page.route("**/*", no_external)
        errors, resources = [], []
        page.on(
            "console",
            lambda m: (
                print("console", m.type, m.text[:300], flush=True)
                if m.type in ["error", "warning"]
                else None
            ),
        )
        page.on("pageerror", lambda e: errors.append(str(e)[:400]))
        page.on(
            "response",
            lambda r: resources.append(
                [r.status, r.url.split("?")[0].replace(url, "/")]
            ),
        )
        page.on(
            "requestfailed",
            lambda r: print(
                "request failed", r.url[:90], str(r.failure)[:90], flush=True
            ),
        )
        print("start", tag, flush=True)
        page.goto(url + path, wait_until="domcontentloaded")
        page.locator("flutter-view").wait_for(state="attached", timeout=60000)
        page.wait_for_timeout(3200)

        def snap(stage):
            page.screenshot(path=out / f"{tag}-{stage}.png")
            print("stage", tag, stage, "route", page.url.replace(url, "/"), flush=True)

        def explore():
            return page.evaluate(
                """()=>Array.from(document.querySelectorAll('flt-semantics,[role],flt-semantics-container')).filter(e=>e.getAttribute('aria-label')||e.getAttribute('role')||(e.textContent&&e.childElementCount===0)).map(e=>{
             const a=e.getBoundingClientRect();return [e.getAttribute("role"),e.getAttribute("aria-label")||e.innerText.slice(0,55),[a.x,a.y,a.width,a.height].map(Math.round),e.getAttribute('aria-checked'),e.tagName]})"""
            )

        def dump(name):
            (out / f"{tag}-{name}.json").write_text(
                json.dumps(explore(), ensure_ascii=False, indent=1)
            )

        snap("before-sem")
        if semantics:
            print(
                "placeholder",
                page.evaluate(
                    """()=>{const q=document.querySelector('flt-semantics-placeholder');if(q){q.click();return true}return false}"""
                ),
            )
            page.wait_for_timeout(700)
            dump("dom")
        from PIL import Image, ImageChops
        import io, collections, traceback

        w, h = size

        def current():
            return Image.open(io.BytesIO(page.screenshot())).convert("RGB")

        def rgb(rgb):
            return "#" + "".join("%02X" % i for i in rgb)

        def lumi(col):
            x = [v / 255 for v in col]
            return sum(
                k * (v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4)
                for k, v in zip((0.2126, 0.7152, 0.0722), x)
            )

        def contrast(a, b):
            x, y = sorted([lumi(a), lumi(b)])
            return (y + 0.05) / (x + 0.05)

        result = {
            "browser": browser.version,
            "width": w,
            "height": h,
            "page": path,
            "theme": theme,
            "locale": locale,
            "scale": scale,
            "checks": [],
        }
        checks = result["checks"]

        def wait(ms=300):
            page.wait_for_timeout(ms)

        def tap(x, y, time=350):
            if mobile:
                page.touchscreen.tap(x, y)
            else:
                page.mouse.click(x, y)
            wait(time)

        def wheel(x, dy, time=340):
            page.mouse.move(x, int(h * 0.4))
            page.mouse.wheel(0, dy)
            wait(time)

        def seek(
            name, role="button", margin=80, top=65, prefix=False, scroll=True, at=12
        ):
            last = None
            for n in range(28):
                rows = explore()
                candidates = [
                    r
                    for r in rows
                    if (r[0] == role or not role)
                    and (r[1].startswith(name) if prefix else r[1] == name)
                ]
                if not candidates and role == "button":
                    candidates = [r for r in rows if r[1] == name and r[2][3] < 140]
                if candidates:
                    candidates.sort(
                        key=lambda r: (r[2][3] > 200, abs(r[2][1] - h * 0.45), r[2][3])
                    )
                    r = candidates[0]
                    x, y, ww, hh = r[2]
                    if y > top and y + hh < h - margin and hh >= 24:
                        return r
                    target = int(y + hh * 0.5 - h * 0.45)
                else:
                    target = max(210, int(h * 0.51))
                if not scroll:
                    break
                signature = (target, str(rows))
                if signature == last:
                    wait(520)
                    if str(explore()) == signature[1] and n >= 4:
                        break
                last = signature
                wheel(at, min(500, max(-500, target)))
            dump("seek-fail")
            snap("seek-fail")
            raise AssertionError((name, role, candidates, page.url.replace(url, "/")))

        def press(name, role="button", ms=325, **kwargs):
            row = seek(name, role=role, **kwargs)
            x, y, ww, hh = row[2]
            tap(x + ww / 2, y + hh / 2, ms)

        def local():
            raw = page.evaluate(
                "()=>localStorage.getItem('flutter.supercalculator.next_era.settings.v1')"
            )
            val = json.loads(raw)
            return json.loads(val) if isinstance(val, str) else val

        def glyph(box, img):
            x, y, ww, hh = box
            cx = round(x + ww / 2)
            cy = round(y + hh / 2)
            circle = img.crop((cx - 14, cy - 14, cx + 14, cy + 14))
            colors = collections.Counter(
                circle.get_flattened_data()
                if hasattr(circle, "get_flattened_data")
                else circle.getdata()
            )
            bg = colors.most_common(1)[0][0]
            ratio, fg = max((contrast(bg, col), col) for col in colors)
            ink = sum(num for col, num in colors.items() if contrast(bg, col) >= 4.5)
            return {
                "bounds": box,
                "surface": rgb(bg),
                "foreground": rgb(fg),
                "contrast": round(ratio, 3),
                "inkPixelsAt4.5": ink,
            }

        def stage(name):
            snap(name)
            dump(name)

        def settings():
            page.set_viewport_size({"width": w, "height": h + 92})
            wait(420)
            assert int(page.evaluate("visualViewport.height")) == h + 92
            page.set_viewport_size({"width": w, "height": h})
            wait(460)
            assert int(page.evaluate("visualViewport.height")) == h
            checks.append({"viewportHeights": [h, h + 92, h]})
            names = {
                "加粗文字": "boldText",
                "高对比度": "highContrast",
                "更大的触控区域": "largeTouchTargets",
                "工具提示": "showTooltips",
                "自动保存计算记录": "autoSaveHistory",
            }
            values = {
                "boldText": False,
                "highContrast": False,
                "largeTouchTargets": False,
                "showTooltips": True,
                "autoSaveHistory": True,
            }

            def fields():
                data = local()
                return {k: data.get(k, v) for k, v in values.items()}

            def align(row, slot):
                img = current()
                x, y, width, height = row[2]
                left = x + (40 if width >= 289 else 12)
                right = x + width - (89 if slot == "switch" else 75)
                bg = img.getpixel((x + width // 2, y + 3))

                def ink(a, b):
                    pts = [
                        (i, j)
                        for j in range(y + 2, y + height - 2)
                        for i in range(a, b)
                        if contrast(bg, img.getpixel((i, j))) > 2.15
                    ]
                    assert len(pts) > 6, (row[1], slot, "missing glyph/text", len(pts))
                    xx, yy = zip(*pts)
                    return [min(xx), min(yy), max(xx), max(yy)]

                label = ink(left, right)
                control = ink(x + width - 72, x + width - 12)
                offset = abs((label[1] + label[3] - control[1] - control[3]) / 2)
                check = {
                    "name": row[1].split("\n")[0],
                    "row": row[2],
                    "labelInk": label,
                    "endInk": control,
                    "offsetY": offset,
                }
                checks.append(check)
                print("aligned", check, flush=True)
                assert offset <= 9 and label[2] < control[0] and height >= 48, check
                return x + width - 42, y + height / 2, check

            for i, (name, field) in enumerate(names.items()):
                r = seek(name, "switch", margin=100)
                if i == 0:
                    stage("switches")
                if i == 4:
                    stage("save")
                x, y, check = align(r, "switch")
                before = fields()
                wanted = dict(before)
                wanted[field] = not before[field]
                tap(x, y, 550)

                def verify_control(expected):
                    # Await the settings write, not only a visual animation frame.
                    for tick in range(32):
                        actual = fields()
                        if actual == expected:
                            return
                        wait(90)
                    raise AssertionError((name, actual, expected))

                verify_control(wanted)
                r = seek(name, "switch", margin=94)
                assert r[3] == str(wanted[field]).lower(), (name, r)
                x, y, ww, hh = r[2]
                tap(x + ww - 42, y + hh / 2, 640)
                verify_control(before)
                check["tapOnly"] = field
                check["restored"] = True
            r = seek("清空历史", margin=100, prefix=True)
            align(r, "chevron")
            stage("clear")
            wheel(12, 760, 650)
            r = seek("超级计算器 · 新纪元", margin=88, prefix=True)
            x, y, check = align(r, "chevron")
            stage("about-link")
            tap(x, y, 880)
            stage("about")
            assert "/settings/about" in page.url, page.url
            check["tapOnly"] = "/settings/about"

        def plot():
            controls = ["缩小", "放大", "适配曲线", "重置视图"]
            seek("缩小", margin=155, at=19)
            # Keep enough chart in view for the interaction comparison.
            r = seek("缩小", margin=122, at=19)
            y = r[2][1]
            if y < h * 0.48:
                wheel(19, int(y - h * 0.52), 550)
            stage("controls")
            img = current()
            boxes = {}
            for name in controls:
                b = seek(name, margin=85, at=19)[2]
                boxes[name] = b
                measures = glyph(b, img)
                checks.append(dict(name=name, **measures))
                print("glyph", name, measures, flush=True)
                assert (
                    measures["inkPixelsAt4.5"] >= 10
                    and measures["contrast"] >= 4.5
                    and b[2] >= 48
                    and b[3] >= 48
                ), (name, measures)
            top = min(b[1] for b in boxes.values())
            region = (44, max(68, top - 290), w - 42, top - 58)
            assert region[3] - region[1] > 70, region

            def chart():
                return current().crop(region)

            def change(before, after):
                pixels = ImageChops.difference(before, after).convert("L").histogram()
                return sum(pixels[12:])

            original = chart()
            before = original
            for index, name in enumerate(
                ["缩小", "放大", "放大", "适配曲线", "缩小", "重置视图"]
            ):
                x, y, ww, hh = boxes[name]
                tap(x + ww / 2, y + hh / 2, 620)
                after = chart()
                changed = change(before, after)
                checks.append(
                    {
                        "tap": name,
                        "chartChangedPixels": changed,
                        "defaultDiff": change(original, after),
                        "chartBox": region,
                    }
                )
                print("tap", name, changed, checks[-1]["defaultDiff"], flush=True)
                assert changed >= 60, checks[-1]
                if index in [0, 3, 5]:
                    snap("tap-" + str(index))
                before = after
            press("全屏", margin=85, ms=750, at=19)
            stage("full")
            press("隐藏信息", role=None, margin=0, top=-1, scroll=False, ms=450)
            assert any(r[1] == "显示信息" for r in explore()), explore()[:13]
            stage("hidden")
            press("返回", margin=0, top=-1, scroll=False, ms=800)
            seek("适配曲线", margin=58, at=19)
            checks.append({"fullScreen": True, "toggleDetails": True, "return": True})

        def flow():
            fromhome = path.endswith("home")
            if fromhome:
                press("普通计算器", prefix=True, top=-2, margin=0, ms=1000)
                assert "/calculator" in page.url, page.url
            stage("basic")

            def key(name, ms=140):
                press(name, top=-2, margin=1, ms=ms, at=14)

            def result(value, hint):
                wait(160)
                assert any(r[0] == "group" and r[1] == value for r in explore()), (
                    value,
                    [(r[0], r[1][:20]) for r in explore()][:13],
                )
                checks.append({"step": hint, "result": value})

            for name in ("2", "0", "0", "加", "1", "0", "百分比", "等于"):
                key(name)
            result("220", "touch: 200+10%")
            stage("percent")
            key("等于")
            result("240", "repeat equals")
            key("存入记忆")
            key("清空算式")
            key("读取记忆")
            result("240", "MS AC MR")
            page.reload(wait_until="domcontentloaded")
            page.locator("flutter-view").wait_for(state="attached")
            wait(2800)
            page.evaluate(
                "()=>document.querySelector('flt-semantics-placeholder')?.click()"
            )
            wait(550)
            key("读取记忆")
            result("240", "persisted memory after reload")
            key("历史与记忆", 500)
            stage("history")
            press("200+20", prefix=True, top=0, margin=0, ms=500)
            result("220", "persisted history to editor")
            key("清空算式")
            key("科学", 480)
            page.keyboard.type("sin(30)+sqrt(81)", delay=55)
            page.keyboard.press("Enter")
            result("9.5", "physical keyboard: DEG + sqrt")
            stage("science")
            key("普通", 400)
            key("清空算式")
            page.keyboard.press("Control+i")
            wait(700)
            stage("quick")
            for name in ("2", "小数点", "5", "科学计数指数", "3"):
                key(name)
            stage("exp")
            key("等于", 700)
            result("2500", "panel decimal + E")
            key("清空算式")
            key("智能快捷输入", 740)
            page.keyboard.type("sqtr(16)", delay=68)
            wait(280)
            stage("suggest")
            assert any(r[0] == "button" and "→ sqrt(16)" in r[1] for r in explore())
            page.keyboard.press("Alt+1")
            wait(300)
            stage("adopt")
            assert any(r[1].startswith("= 4 ") for r in explore())
            page.keyboard.press("Control+z")
            wait(300)
            stage("undo")
            assert any(r[0] == "button" and "→ sqrt(16)" in r[1] for r in explore())
            page.keyboard.press("Control+y")
            wait(300)
            stage("redo")
            assert any(r[1].startswith("= 4 ") for r in explore())
            page.keyboard.press("Enter")
            wait(950)
            result("4", "explicit repair sqtr, undo, redo, commit")
            stage("done")

        def keyscreen():
            english = locale.startswith("en")
            standard, science = (
                ("Standard", "Scientific") if english else ("普通", "科学")
            )
            stage("standard")

            def keyboard(line, expect):
                page.keyboard.type(line, delay=72)
                page.keyboard.press("Enter")
                wait(450)
                assert any(r[0] == "group" and r[1] == expect for r in explore()), [
                    (r[0], r[1]) for r in explore()
                ][:10]
                checks.append({"keys": line, "answer": expect})

            keyboard("2+3*4", "20")
            page.keyboard.press("Escape")
            wait(220)
            press(science, top=-2, scroll=False, margin=0, ms=580)
            keyboard("2+3*4", "14")
            stage("science")
            if h >= 590:
                r = seek("Equals" if english else "等于", top=0, margin=1, at=w // 2)
                checks.append({"equals": r[2]})
            page.keyboard.press("Control+i")
            wait(720)
            stage("numberpad")
            assert any(r[0] == "button" and r[1] == "7" for r in explore())
            assert any(r[0] == "button" and r[1] == "0" for r in explore())
            if mobile and w >= 360:
                for name in ("7", "0", "科学计数指数", "等于"):
                    x, y, ww, hh = seek(name, top=0, margin=0, scroll=False)[2]
                    assert 0 <= x and x + ww <= w + 1 and y >= 0 and y + hh <= h + 1, (
                        name,
                        [x, y, ww, hh],
                    )
                    checks.append({"visible": name, "rect": [x, y, ww, hh]})
            checks.append({"panel": True})

        def more():
            press("更多", margin=0, top=0, ms=710, scroll=False)
            stage("sheet")
            names = [r[1] for r in explore() if r[0] == "button"]
            assert any(t.startswith("设置") for t in names), names
            row = seek("设置", prefix=True, top=155, margin=96, at=w // 2)
            dock = seek("更多", margin=0, top=0, scroll=False)
            x, y, width, height = row[2]
            assert y + height < dock[2][1] and height >= 48, (row, dock)
            checks.append(
                {"settings": row[2], "dock": dock[2], "gap": dock[2][1] - y - height}
            )
            stage("bottom")
            tap(x + width / 2, y + height / 2, 890)
            assert "/settings" in page.url
            stage("settings")
            checks.append({"tap": "更多 → 设置", "route": "/settings"})

        try:
            if tag.startswith("flow"):
                flow()
            if tag.startswith("keys"):
                keyscreen()
            if tag.startswith("more"):
                more()
            if path.endswith("settings"):
                settings()
            if path.endswith("plotting"):
                plot()
            assert not errors and not external, (errors, external)
            assert all(v[0] < 400 for v in resources), [
                v for v in resources if v[0] >= 400
            ]
            assert any("SCWorkbench" in v[1] for v in resources), resources
            assert any("canvaskit.wasm" in v[1] for v in resources), resources
            result["passed"] = True
        except Exception as e:
            stage("failure")
            result["passed"] = False
            result["error"] = str(e)[:580]
            traceback.print_exc()
        finally:
            result["nonlocalHosts"] = external
            result["pageErrors"] = errors
            result["resources"] = resources
            (out / f"{tag}-report.json").write_text(
                json.dumps(result, ensure_ascii=False, indent=2)
            )
            print("finished", tag, result.get("passed"), flush=True)
            context.close()

    run("zh-CN", "light", (390, 700), "settings390", "#/settings", seed="amber")
    run("zh-CN", "dark", (360, 610), "settings360", "#/settings", seed="teal")
    run(
        "zh-CN",
        "light",
        (320, 564),
        "settings320",
        "#/settings",
        scale=1.30,
        seed="amber",
    )
    run(
        "zh-CN",
        "dark",
        (280, 555),
        "settings280",
        "#/settings",
        scale=1.45,
        seed="teal",
    )
    run("zh-CN", "light", (390, 700), "graph390", "#/plotting", seed="amber")
    run("zh-CN", "dark", (360, 610), "graph360", "#/plotting", seed="teal")
    run(
        "zh-CN", "light", (320, 564), "graph320", "#/plotting", scale=1.30, seed="amber"
    )
    run("zh-CN", "dark", (280, 555), "graph280", "#/plotting", scale=1.45, seed="teal")
    run("zh-CN", "light", (390, 760), "flow390", "#/home", seed="teal")
    run("zh-CN", "dark", (360, 610), "keys360", "#/calculator", seed="teal")
    run(
        "zh-CN",
        "dark",
        (1280, 800),
        "keys1280",
        "#/calculator",
        seed="teal",
        mobile=False,
    )
    run(
        "en-US",
        "light",
        (1120, 780),
        "keys1120",
        "#/calculator",
        seed="teal",
        mobile=False,
    )
    run("zh-CN", "dark", (740, 360), "keys740-reduced", "#/calculator", seed="teal")
    run("zh-CN", "light", (360, 640), "more360", "#/home", seed="amber")
    run("zh-CN", "light", (414, 896), "flow414", "#/home", seed="teal")
    run(
        "zh-CN",
        "dark",
        (390, 680),
        "settings390dark",
        "#/settings",
        scale=1.45,
        seed="rose",
    )
    run("zh-CN", "light", (360, 620), "settings360light", "#/settings", seed="rose")
    run("zh-CN", "dark", (390, 700), "graph390dark", "#/plotting", seed="rose")
    run("zh-CN", "light", (360, 620), "graph360light", "#/plotting", seed="rose")
    browser.close()
server.shutdown()
for report in out.glob("*-report.json"):
    if os.getenv("SC_CASES") and report.name[:-12] not in os.environ["SC_CASES"].split(
        ","
    ):
        continue
    if not json.loads(report.read_text()).get("passed"):
        raise SystemExit("Failed: " + report.name)
