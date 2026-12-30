---
name: e2e-verify
description: Verification gate for Python/Flet changes — catches missing imports, undefined names, missing i18n keys, and broken UI callbacks before closing a task. Use after editing UI or backend modules, before committing, or when asked to run E2E or regression checks.
---

# E2E Verification Gate

Run all five gates in order before declaring any Python/Flet change verified. A change is **red** until every gate passes.

## 1. Static symbol and import gate

`compileall` misses undefined names inside conditional UI branches. Run `pyflakes` over every touched `.py` file (install to a temp dir outside the repo if absent, never add to `requirements.txt`):

```powershell
# Windows (PowerShell)
.\.venv\Scripts\python.exe -m compileall -q <touched_files>
$env:PYTHONPATH = "$env:TEMP\pyflakes_tmp"; .\.venv\Scripts\python.exe -m pyflakes <touched_files>
```

```bash
# Linux / macOS
python -m compileall -q <touched_files>
PYTHONPATH=/tmp/pyflakes_tmp python -m pyflakes <touched_files>
```

- **Completion criterion:** zero `undefined name`, zero broken `from X import Y`, zero new unused imports. (Ignore D-Bus signature warnings in `services/linux_tray.py` and `services/mpris_service.py`.)

## 2. i18n parity gate

Every literal key passed to `t("...")` or `tn("...", "...", ...)` in touched files must exist in both `resources/i18n/es.json` and `resources/i18n/en.json`, with matching `{placeholder}` names.

- **Completion criterion:** zero missing keys or mismatched placeholders in both catalogs.

## 3. Headless E2E behavior & Flutter layout gate

For every new or modified UI control, view, section, gesture, menu, dialog, or flow, add or update a test in `tests/test_e2e_*.py` (or `tests/test_expand_false_wrap.py`) that:

1. Instantiates the **real** control/view/dialog with a fake `page` (`width`, `height`, `overlay=[]`, `services=[]`, `update=MagicMock()`) in **both desktop (`1280x800`) and compact (`390x844`)** sizes.
2. Walks the instantiated Flet control tree with `find_flutter_layout_traps()` (`tests/test_expand_false_wrap.py`) to catch silent Flutter release `ErrorWidget` (grey/white blank screen) traps that AST-only checks miss (variables, attributes, dynamic `.controls`):
   - Zero children with `expand is not None` inside `Row(wrap=True)` or `Column(wrap=True)`.
   - Zero children with `expand is not None` inside `Column(scroll=...)` or `Row(scroll=...)`.
   - Zero children with `expand is not None` inside an unbounded vertical `Column` under `AlertDialog(scrollable=True)`.
   - Zero literal `expand=False` anywhere (use `None` or omit).
   - Zero non-uniform `ft.Border` (e.g. `ft.Border.only(...)` or unequal side widths/colors) on any control with `border_radius > 0` (Flutter `BoxDecoration` renders a `#B5B5B5` `ErrorWidget`).
3. Invokes **every** new callback/handler directly (`on_click`, `on_long_press`, `on_secondary_tap_down`, `on_horizontal_drag_end`, `on_scroll`, `on_change`).
4. Covers edge states: **empty** (0 items / `current is None`), **populated**, **disabled**, **compact vs desktop**, and **reduced motion** where applicable.
5. Asserts real side effects (menu actions returned, settings persisted in `tempfile.TemporaryDirectory`, badge/visibility toggled, haptic invoked).

- **Completion criterion:** every new branch executes at least once in a headless test without raising `NameError`, `AttributeError`, or `TypeError`, and `find_flutter_layout_traps()` returns `[]` for both desktop and compact trees.

## 4. Concurrency, disabled states, and lifecycle invariants

Before closing any UI, async, or service change, verify all five invariants in the touched code and cover each new case with a regression test:

1. **Main-loop marshaling & mounted updates:** callbacks fired from worker threads (`threading.Thread`, `asyncio.to_thread`, OS monitors) marshal UI/state mutations and task scheduling onto the event loop via `loop.call_soon_threadsafe(...)` or `page.run_task(...)`; inside `async def`, use `safe_update(ctrl)` (or guard `if ctrl.page is not None:`) after any `await` so unmounted controls never raise `AssertionError`/`RuntimeError`.
2. **No sleeping under locks:** release `threading.Lock` before `time.sleep(...)` or blocking I/O so sibling threads and cancellation paths never stall.
3. **Dynamic disabled state:** custom `ft.Container`-based interactive controls (`app_icon_button`, `AppSwitch`, `SegmentedToggle`, `_ghost_btn`) update visual `opacity`/colors and guard `on_click` both at construction and when `.disabled` is mutated later.
4. **Recoverable async actions:** every dialog or button that disables controls before awaiting I/O wraps the await in `try / except` (or `finally`) so failures reset the busy flag, re-enable controls, and notify the user.
5. **Animation lifecycle & reduced motion:** controls that own a background animation loop or timer stop it in `will_unmount()`, and `AnimatedSwitcher`/transition helpers set duration to `0` when `settings_store.get_reduce_motion()` is `True`.

- **Completion criterion:** zero lock-held sleeps, zero off-loop UI/task calls, zero permanently frozen dialogs on error, and every touched animation/control passes its lifecycle and disabled-state test.

## 5. Test suite gate

Run the new E2E tests, the Flutter layout gate, and related unit tests:

```powershell
.\.venv\Scripts\python.exe -m unittest tests.test_expand_false_wrap tests.test_e2e_ux_and_integrity <related_test_modules> -v
```

- **Completion criterion:** 100 % pass, zero skipped regressions, clean `git status` (no temp files or secrets inside the repo).
