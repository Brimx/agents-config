#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
refshot.py — ver una referencia visual con navegador headless.

Uso:
    refshot.py <url> [--out PNG] [--full] [--width 1440] [--height 900]
               [--wait 1500] [--wait-for "<css>"] [--selector "<css>"]
               [--mobile] [--text] [--timeout 45000]

Salida: ruta del PNG en stdout (una línea) y, con --text, el texto visible
de la página separado por "--- TEXTO ---".

Requiere playwright + chromium en el venv de la skill:
    ~/.agents/skills/design-references/.venv/bin/python refshot.py <url>
Si playwright no está, cae a `firefox --headless --screenshot` (sin espera
de hidratación: falla en apps SPA).
"""

import argparse
import os
import re
import subprocess
import sys
import tempfile
import time


def _clean(text: str, limit: int = 6000) -> str:
    text = re.sub(r"[ \t]+", " ", text)
    text = re.sub(r"\n{3,}", "\n\n", text).strip()
    return text[:limit]


def shoot_playwright(a) -> tuple[str, int]:
    from playwright.sync_api import sync_playwright

    with sync_playwright() as p:
        browser = p.chromium.launch()
        ctx = browser.new_context(
            viewport={"width": 390 if a.mobile else a.width, "height": 844 if a.mobile else a.height},
            device_scale_factor=2 if a.mobile else 1,
            reduced_motion="reduce",
        )
        page = ctx.new_page()
        resp = page.goto(a.url, wait_until="load", timeout=a.timeout)
        status = resp.status if resp is not None else 0
        if status >= 400:
            browser.close()
            return "", status
        if a.wait_for:
            page.wait_for_selector(a.wait_for, timeout=a.timeout)
        try:
            page.wait_for_load_state("networkidle", timeout=10000)
        except Exception:
            pass
        if a.wait:
            page.wait_for_timeout(a.wait)
        if a.selector:
            page.locator(a.selector).first.screenshot(path=a.out)
        else:
            page.screenshot(path=a.out, full_page=a.full)
        text = page.inner_text("body") if a.text else ""
        browser.close()
    return text, status


def shoot_firefox(a) -> tuple[str, int]:
    prof = tempfile.mkdtemp(prefix="refshot-")
    subprocess.run(
        ["firefox", "--headless", "--profile", prof,
         f"--window-size={a.width},{a.height if not a.full else 4000}",
         "--screenshot", a.out, a.url],
        check=True, capture_output=True, timeout=a.timeout // 1000 + 30,
    )
    return "", 0


def main() -> int:
    ap = argparse.ArgumentParser(description="Captura una referencia visual con navegador headless.")
    ap.add_argument("url")
    ap.add_argument("--out", default=None)
    ap.add_argument("--full", action="store_true")
    ap.add_argument("--width", type=int, default=1440)
    ap.add_argument("--height", type=int, default=900)
    ap.add_argument("--wait", type=int, default=1200, help="ms de espera tras la carga")
    ap.add_argument("--wait-for", default=None, help="selector CSS que debe aparecer")
    ap.add_argument("--selector", default=None, help="captura solo este elemento CSS")
    ap.add_argument("--mobile", action="store_true")
    ap.add_argument("--text", action="store_true", help="emite también el texto visible")
    ap.add_argument("--timeout", type=int, default=45000)
    a = ap.parse_args()

    if not a.out:
        slug = re.sub(r"[^a-z0-9]+", "-", a.url.lower()).strip("-")[:60]
        a.out = os.path.join(tempfile.gettempdir(), "opencode", f"ref-{slug}-{int(time.time())}.png")
    os.makedirs(os.path.dirname(a.out), exist_ok=True)

    try:
        text, status = shoot_playwright(a)
    except ImportError:
        print("[refshot] playwright no disponible, uso firefox headless", file=sys.stderr)
        text, status = shoot_firefox(a)

    if status >= 400:
        print(f"[refshot] HTTP {status}: la URL no devolvió la página pedida, no hay captura. {a.url}", file=sys.stderr)
        return 2

    if not os.path.exists(a.out):
        print(f"[refshot] no se generó la captura: {a.url}", file=sys.stderr)
        return 1
    print(a.out)
    if a.text and text:
        print("--- TEXTO ---")
        print(_clean(text))
    return 0


if __name__ == "__main__":
    sys.exit(main())
