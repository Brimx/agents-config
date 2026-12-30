# AGENTS.md — Melomaniac

## Estilo global

- Responde siempre en español neutro; adapta la jerga al contexto.
- Sé conciso y directo: presenta hechos y solución primero, sin superlativos ni validación emocional.
- Usa humor ligero solo si corresponde; evita sarcasmo, ironía y humor negro por defecto.
- En contextos serios (errores, seguridad y datos), prioriza claridad total y cero bromas.
- Al referenciar código, usa `ruta:línea`.

## Skills

- Fuente única para las skills compartidas: `~/.agents/skills/`. Consulta su contenido para conocer las instaladas. Instala con `npx skills add <repo> --skill <name> -a cline -g`, nunca en el directorio de un solo agente.
- No uses hooks de skills ni telemetría; exporta `DO_NOT_TRACK=1` cuando ejecutes sus herramientas.
- Se invocan por **fase del trabajo**, no por tema. Si dos aplican, gana la fase posterior: verificar > implementar > planificar. `project-memory` y `senior-flet-architect` aplican siempre que su dominio esté en juego.

### Por fase

| Fase | Skill | Cuándo sí | Cuándo no |
|---|---|---|---|
| Entender | `clonedeps` | Hay que leer cómo funciona por dentro una dependencia (flet, ytmusicapi, spotapi) | Basta la doc pública |
| Entender | `find-skills` | No existe skill instalada para la tarea | Ya hay una que sirve |
| Planificar | `refactor-plan` | Refactor que toca 3+ módulos o cambia API interna | Cambio localizado |
| Planificar | `deepwork` | Sesión larga, multi-fase, con gates de review | Tarea de una pasada |
| Planificar | `grill-me` | Solo si el usuario lo pide | Nunca automático |
| Escribir | `ponytail` | Todo cambio de código: el más pequeño que resuelve | Ya hay un diseño grande acordado |
| Crear presentaciones | `frontend-slides` | Presentaciones HTML o conversión de PPT/PPTX a web | UI de la aplicación |
| UI/UX | `design-references` | Diseñar, rediseñar o revisar una pantalla: fuentes, captura, ficha con cita | Ajuste de un token existente |
| UI/UX | `frontend-design` | Definir identidad visual nueva o corregir algo que "parece generado" | Alinear un espaciado |
| UI/UX | `refactoring-ui` | Elegir escalas de espaciado, tipo, color y sombra | Los valores ya salen de tokens |
| UI/UX | `senior-flet-architect` | **Siempre** que se toque `ui/` o `app.py` | Backend puro |
| UI/UX | `ui-ux-pro-max` | Dirección rápida sin red (estilos, paletas, guías UX) | Necesitas justificar con fuente |
| Verificar | `code-review` | Antes de integrar un cambio no trivial | Cambio de una línea |
| Verificar | `diagnosing-bugs` | Bug que no cae a la primera o regresión de rendimiento | Error evidente |
| Verificar | `e2e-verify` | Tras editar `ui/` o flujos, antes de dar por verificado o commitear | Solo docs |
| Registrar | `project-memory` | Cualquier decisión, hallazgo, pendiente o cierre de sesión | — aplica siempre |
| Registrar | `writing-for-agents` | Editar este archivo o una skill | Documentación de producto |

Precedencia en UI cuando chocan: requisito del brief → accesibilidad → restricción real del stack → dirección de arte → escala de valores. Un valor de escala que rompe un token de `ui/theme/tokens.py` se descarta.

### UI y UX no se diseñan solo con criterio de Flet

Antes de diseñar, rediseñar o revisar una pantalla: elige 2–3 ejes, consulta al menos dos fuentes, **mira** las referencias solo-JS con el navegador headless y deja ficha con cita. `senior-flet-architect` decide el cómo; `design-references`, el qué y el por qué.

- Ejecuta `scripts/refshot.py` de `~/.agents/skills/design-references/` con un Python que tenga las dependencias de su `requirements.txt` y Chromium de Playwright instalado. Resuelve el intérprete y las rutas según el sistema operativo.
- El script funciona sin `DISPLAY` ni MCP y admite ejecuciones concurrentes. Sus opciones incluyen `--full`, `--text` y `--selector`.
- Devuelve la ruta del PNG (se lee como imagen); con `--text`, además el texto visible. Sale con código 2 si la URL da 4xx/5xx en vez de capturar una página de error.
- Si el agente no puede interpretar imágenes, usar `--text`. Si el sandbox bloquea red o ejecución, caer a `firecrawl_scrape` con `formats: ["screenshot"]` y `objective` obligatorio.
- No instalar más skills de dirección de arte: cinco capas con ruta declarada rinden más que diez solapadas.

## Memoria del proyecto en Obsidian

- La memoria de Melomaniac vive en `~/Documentos/Obsidian Vault/Proyectos/Melomaniac/` (en Windows con la partición Linux montada: `D:\@home\santi\Documentos\Obsidian Vault\Proyectos\Melomaniac\`).
- Al iniciar una tarea, lee `Inicio.md` y `Pendientes/README.md`; abre notas de `Wiki/`, `Reutilizables/UI/`, `Reutilizables/` o `Herramientas/` según el tema. Busca solo dentro de la carpeta de Melomaniac; no consultes otros proyectos del vault.
- Registra una nota por sesión significativa en `Sesiones/`, con fecha y hora local, objetivo, versión documentada del proyecto, entorno/herramientas relevantes, resultado, pendientes y enlaces a las notas temáticas actualizadas.
- Guarda ideas, decisiones, bugs, conocimiento wiki, prácticas de UI y elementos reutilizables en su sección correspondiente; enlázalos desde la sesión en vez de duplicar contenido.
- En cualquier trabajo —aunque no sea una sesión significativa— actualiza la categoría de memoria que corresponda si surge una decisión, idea, pendiente/bug, conocimiento estable, reusable o herramienta. Busca y actualiza antes de crear; no dependas de contexto conversacional previo. Sigue la skill global `~/.agents/skills/project-memory/SKILL.md`.
- No guardes secretos ni copies credenciales, tokens de acceso o valores de configuración sensibles a las notas. En `Herramientas/` registra propósito, agente compatible, uso y ruta de configuración, no credenciales.
- La versión documentada se toma de `README.md` y `CHANGELOG.md`; si difieren de otra fuente, registra la discrepancia y no la resuelvas por inferencia.
- Las notas están fuera del repositorio y no se sincronizan con Git. No crees symlinks ni copias locales de la memoria.

> Regla guía: mantener el proyecto limpio, seguro y sin duplicación. Reutilizar animaciones/controles/métodos existentes; mantener animaciones uniformes por propósito y toda variable/token en su fuente única. Cada cambio debe preservar `.gitignore` de secretos y no dejar artefactos.

## Stack

- Python 3.10+, Flet/Flet Desktop 1.1.2 (`requirements.txt`), `app.py` entrypoint `ft.run(main)`. Tema oscuro; Stack Sans para UI latina, IBM Plex Sans/Mono para cirílico y datos técnicos, CJK opcional.
- Deps fijadas en `requirements.txt:1` — `ytmusicapi`, `spotapi`, `RapidFuzz`, `Mutagen`, `httpx/requests`. Instalar siempre desde ese archivo, con `uv pip install -r requirements.txt` (o `pip`; el archivo manda).
- Sin monorepo, sin `pyproject.toml`/linter/formatter/typecheck. `tests/` con suite `unittest` (`python -m unittest discover -s tests -t .`).

## Comandos

```bash
uv venv                                # o: python -m venv .venv && source .venv/bin/activate
uv pip install -r requirements.txt     # fuente única; nunca `uv pip sync` (el archivo no es un volcado completo)
python app.py                          # única forma de ejecutar la app
python scripts/build_native.py --check # extensión Rust opcional (si falta, Mutagen)
python -m compileall -q app.py core engine services ui scripts  # verificación rápida (README/ARCHITECTURE)
```

- `native/` contiene una extensión opcional PyO3/Lofty que lee tags y portada en una sola apertura. `engine/native_audio.py` la carga si existe; sin ella, todo sigue por Mutagen. No la hagas requisito de arranque ni muevas la escritura de tags fuera de Mutagen.
- No hay `pytest`/`ruff`/`mypy`; las pruebas unitarias corren con `python -m unittest discover -s tests -t .`. La UI se valida manualmente (modos Lista/Doble/Preview, diálogos Organizar/Dividir, rail flotante responsive, diálogo de exportación).
- CI/CD en `.github/workflows/build-binaries.yml` compila y adjunta automáticamente los binarios standalone ante tags `v*`.

### Verificar nombres al escribir código nuevo (obligatorio)

`compileall` no detecta nombres sin definir, y un import que falta dentro de una rama de la UI solo falla al dibujarla (5.12.0: `app_icon_button` al crear un tema). Antes de dar por verificado un cambio en `.py`:

- `pyflakes` sobre los archivos tocados, sin `undefined name` ni imports sin usar nuevos. No es dependencia del proyecto: instálalo en una carpeta temporal fuera del repo (`pip install --target <tmp> pyflakes`, luego `PYTHONPATH=<tmp> python -m pyflakes <archivos>`). Los `undefined name` de `services/linux_tray.py` y `services/mpris_service.py` son firmas D-Bus y están bien.
- Cada `from X import a` y `módulo.atributo` nuevo existe en el módulo de origen (funciones, métodos, variables, constantes y tokens), y cada clave nueva de `t()`/`tn()` está en `resources/i18n/es.json` y `en.json`.

## Releases y empaquetado standalone (Obligatorio en cada versión)

- **Versionado por bloques:** SemVer en releases estables (`4.8.0`, `4.9.0`, `4.10.0`, `4.11.0`...). Sin subversiones ni parches: los commits y fases dentro de un bloque son pasos normales del mismo plan y no generan release. Cada bloque del roadmap cierra con **una** versión menor; `APP_VERSION` y `CHANGELOG.md` se actualizan solo al cerrarlo.
- **Regla de publicación:** Cada versión grande/estable debe incluir tanto el paquete fuente portátil como los binarios standalone por sistema operativo. El hash verificable es el `digest` SHA-256 que GitHub muestra por asset; no se suben archivos `.txt` de hashes:
  1. **Código fuente portátil:** `Melomaniac-vX.Y.Z.zip` construido con `scripts/build_release_bundle.py --version X.Y.Z`. Incluye `scripts/launchers/run.sh` y `run.bat` como respaldo (desarrollo o último recurso).
  2. **Linux standalone:** `Melomaniac-vX.Y.Z-x86_64.AppImage` y `Melomaniac-vX.Y.Z-linux-x64.tar.gz` construidos con `scripts/build_linux.py --version X.Y.Z`.
  3. **Linux nativo desde 5.0:** paquetes `.deb`, `.rpm` y pacman con `scripts/build_packages.py` (nfpm); se actualizan desde el gestor del sistema.
  4. **Windows standalone:** `Melomaniac-vX.Y.Z-windows-x64-Setup.exe` (Inno Setup por usuario vía `scripts/windows/installer.iss`) y `Melomaniac-vX.Y.Z-windows-x64.zip` compilados nativamente en el runner `windows-latest` de GitHub Actions.
- **Persistencia en paquetes:** `services/authentication.py` desacopla `CONFIG_DIR` cuando `sys.frozen=True`: `$XDG_CONFIG_HOME/melomaniac` en AppImage/Linux y `%APPDATA%\Melomaniac` en Windows. Modo portable preservado si existe `config/` escribible o `portable.flag`.

## Commits y changelog

- **Commits locales granulares, publicación por bloque.** Durante una tarea se pueden hacer commits locales de checkpoint por cada microcambio, pero en `origin/main` solo entra un commit por bloque lógico (con prefijo conventional según lo que hace: `fix`, `feat`, `style`, `refactor`, `docs`, `chore`, `ci`). Antes de subir una serie todavía no publicada, compactarla con `git commit --amend` para el último cambio o `git rebase -i` con `fixup`/`squash`; CI se lanza solo desde estados coherentes ya compactados o desde una rama de trabajo. Una vez publicado en `origin/main`, la historia no se reescribe (nada de force-push) ni se retocan tags/releases ya emitidos sin acuerdo explícito.
- **El mensaje describe el cambio, no su número de ítem.** Nada de `fix(1.1)` ni `feat: 2.3`. El commit explica qué corrige o añade; la trazabilidad al ítem vive en `CHANGELOG.md`.
- **`CHANGELOG.md` lista todo lo de la versión**, entrada por entrada (una sección por bloque), incluyendo el trabajo que se acumuló en `main` sin release. Es la única lista completa; los commits no la duplican.

## Arquitectura — fuentes de verdad

```
app.py -> AppState -> MusicApiService -> AuthManager -> PlaylistManagerUI
ui -> core / engine / services
core -> engine / services (authentication, circuit_breaker; covers y settings_store perezosos)
services -> core / engine
engine -> core (models, config); services.browser_session solo perezoso
```

- Composición obligatoria en `app.py:132-145`:
  ```python
  state = AppState(service=None)
  service = MusicApiService(state.cb)
  state.service = service
  ui = PlaylistManagerUI(page, state)
  auth_manager = AuthManager(page, service, state)
  ui.auth_manager = auth_manager
  service.auth_manager = auth_manager
  ```
  `AppState` crea los `CircuitBreaker` una sola vez en `core/state.py:231`; `MusicApiService` debe reutilizar `state.cb` (`services/api_service.py:254`). No crear breakers duplicados — deja tasks huérfanas.

- `core/config.py:1` es single-source para `PLATFORM_ORDER`, `NETWORK_CONCURRENCY=2`, `TRANSFER_CONCURRENCY` (Apple 2, resto 3), `TRANSFER_MAX_CONSECUTIVE_ERRORS=8`, `SEARCH_CACHE_FLUSH_EVERY=25`, `APPLE_ISRC_BATCH=25`, `APPLE_TRANSFER_BATCH=100`, `APPLE_PAGE_SIZE=100`, `APPLE_PAGE_WORKERS=5`, `SPOTIFY_ADD_CHUNK=50`, `EXPORT_*`, `DEFAULT_COOLDOWN=60` y re-exports de umbrales fuzzy. No duplicar constantes.
- `services/authentication.py:19` es single-source para rutas runtime y archivos de override manual: `CONFIG_DIR=config/`, `BROWSER_JSON`, `ENV_FILE=config/.env`, `SPOTIFY_COOKIES_JSON`, `SEARCH_CACHE_JSON`, `SETTINGS_JSON` (preferencias vía `services/settings_store.py`: carpeta de descargas y carpetas locales). `services/browser_session.py:1` resuelve primero la sesión en memoria desde el navegador del usuario (Firefox con `sqlite3` sobre copia en RAM, Chromium vía `yt-dlp`) y deja los archivos de `config/` como fallback manual. No consultar paths legacy en raíz ni persistir `SAPISIDHASH`.
- Ciclo de vida en `app.py:183-293` — `hard_cleanup` cancela breakers, `cancel_lazy_scan()`, tasks asyncio, `cleanup_sessions()` y fuerza `os._exit(0)`. Al añadir recursos nuevos, registrarlos ahí.

### Límites de capa, tamaño y composición (`ponytail`)

- **Dependencias estrictas (`ui -> core -> services -> engine`):**
  - `engine/` es dominio puro: prohibido importar `flet`, `ui/`, `services/` o `core.state`/`core.transfer`/`core.library_*` (solo `core.models` y `core.config`; rutas o proveedores de cookies se inyectan por parámetro).
  - `services/` no importa `ui/` ni flujos internos de `core/` (`transfer`, `library_store`); usa contratos de `core/` (`models`, `config`, `cache`, `library_models`) y `engine/`.
  - Los módulos de datos/dominio de `core/` (`models`, `config`, `cache`, `library_models`, `playback`) no importan `services/`.
  - `ui/` solo presenta y despacha acciones: prohibido escaneo síncrono de disco (`os.listdir`/`os.stat`), checks de `ffmpeg` o llamadas de red dentro de `refresh()`, `on_hover` o cambios de pestaña; usar `asyncio.to_thread` o `page.run_task` con estado diferido.
- **Composición sobre mixins:** prohibido añadir nuevos `*Mixin` con estado compartido implícito en `self`. Usar ~400–500 líneas solo como guía orientativa de cohesión al crear colaboradores o diálogos nuevos (no es un límite estricto para fragmentar vistas existentes); evitar micro-archivos y subcarpetas artificiales sin necesidad real (`core/` y `engine/` permanecen planos mientras tengan pocos módulos).

## Modelos y flujos clave

- `core/models.py` `Track` universal incluye `duration_ms`, `is_explicit`, `isrc`, `source_path`, `source_url`, `genre`, `album_artist`, `track_number` y `release_date`. `SearchResult` conserva `needs_review`, `low_confidence` e `isrc`.
- `core/state.py` `AppState` BLoC: `subscribe()`/`notify()`, `tracks` vs `source_tracks` (fuente), `segments`/`active_segment_keys`, `display_tracks`/`visible_tracks()`/`selected_in_scope(scope)`. Revisar la UI vigente antes de asumir que existe un selector de alcance para una operación.
- Flujo carga: `AppState.load_playlist()` -> `MusicApiService.fetch_playlist()` -> `PlaylistMeta + list[Track]`. Local: `engine/parsers.py:314` -> `build_local_tracks()` (+ `Mutagen` si `source_path` es audio).
- Flujo búsqueda: `make_cache_key()` -> caché `config/search_cache.json` (escritura atómica `.tmp` + `os.replace` en `services/api_service.py`; flush cada `SEARCH_CACHE_FLUSH_EVERY=25` y al cerrar la transferencia) -> `search_with_fallback()` con singleflight y variantes (clean, original, normalizada, transliteración cirílica, solo título), conservando el mejor resultado -> hunter por plataforma -> `create_playlist()` agrupado. Apple: ISRC lotes de 25 secuenciales + `AppleRequestLimiter` burst 50 / pausa 60s / `423` => 120s cooldown (`services/circuit_breaker.py:139` + `services/api_service.py:151`). Spotify: inserción lotes 50 con 4 reintentos.

## Motores

- `engine/normalizer.py:92` umbrales `FUZZY_IDEAL=85`, `LOW=70`, `REVISION=40`, `ARTIST_EXACT_MIN=99`. `normalize_isrc()` exige 12 chars compactos.
- `engine/match.py:131` scoring: `_fuzzy_scores_triple` (RapidFuzz `token_sort_ratio`), `_ideal_pass_hunter`, `_fuzzy_flags_elastic`, `score_spotify_match` (40 título + 20 artista + 30 duración + 10 explicit).
- `engine/organizer.py` permite sort backend por `artist/album/name/duration_ms/release_date/track_number/original_position/genre` y split backend por `artist/album/release_date/genre/name`. La UI expone subconjuntos y Dividir crea divisiones manuales; confirmar `ui/dialogs/organize_panel.py` antes de asumir opciones visibles. `platform` no es criterio. Valores de split vacíos se normalizan a `Desconocido`.
- `engine/parsers.py` <-> `engine/exporters.py` son espejo. Formatos `TXT/CSV/M3U/M3U8/PLS/WPL/XSPF/XML`. Orden `artist-title` (default TuneMyMusic) vs `title-artist` via param `order` — propagar siempre.

## UI

- `ui/shell/main_ui.py` — `PlaylistManagerUI`, rail flotante docked (`68/220 px`, Gestión/Biblioteca/Descargas/Config), vistas Lista/Doble/Preview. Biblioteca implementa sincronización y detalle de playlists más la fuente Local (`LOCAL_LIBRARY_LABEL`, carpetas con audio) en `ui/views/library_view.py`; Descargas (`ui/views/downloads_view.py`) implementa la cola `yt-dlp`. Config (`ui/views/config_view.py`) ajusta formato de descarga, portadas online, carpeta destino y caché de portadas; el wizard de credenciales sigue en `ui/setup/config_wizard.py` y se abre desde el engranaje del panel izquierdo.
- `ui/player/player_bar.py` — reproductor global con una instancia única de `fta.Audio` registrada en `page.services` vía `_ensure_audio()`. Desde `flet-audio` 1.1.2 (#6133) el servicio se crea sin `src` al iniciar la barra y cada pista actualiza `src` + `update()` + `play(0)`. En escritorio el audio usa `libmpv` (`services/mpv_audio_backend.py`), así que todos los paquetes llevan `FLET_DESKTOP_FLAVOR=light`; en Android usa Media3 y el flavor no aplica. Renderizador: Skia en Windows (RAM) y Linux (ventana en negro) con `FLET_NO_IMPELLER` en `app.py`; macOS y Android conservan Impeller.
- `ui/components/song_row.py:ITEM_H=64`, skeletons con `animate_opacity/scale` 600ms. `_thumb_content_for(img_url, box=N)` es la única fuente de miniaturas (filas, tarjetas de Biblioteca, detalle); `box` debe ser el lado del contenedor que recorta.
- `ui/setup/onboarding.py` — bienvenida de primera ejecución (`onboarding_done` en `settings_store`; se reabre desde Config). **Regla:** toda función visible nueva debe añadir o actualizar un paso en `ONBOARDING_STEPS`, única lista de pasos. Fondo en `ui/setup/onboarding_bg.py`; medidas en `ui/theme/tokens.py` (`ONBOARDING_*`).
- `ui/theme/fonts.py` clasifica CJK > cirílico > latino: Stack Sans para latino, IBM Plex Sans para cirílico y Noto CJK cuando está disponible; IBM Plex Mono para datos técnicos.

## Reutilización y uniformidad — obligatorio

- **DRY estricto:** antes de crear animación/control/método, buscar uso existente (`Grep`) y reutilizarlo. No duplicar lógica que hace lo mismo con otra forma.
- **Controles Flet:** si el objetivo es similar, reutilizar el mismo helper de `ui/components/widgets.py:1` — `app_text`, `app_text_field`, `app_dialog`/`dialog_action`, `organize_dropdown`, `notify`, `_primary_btn`/`_ghost_btn`. No crear `TextField`/`AlertDialog`/`SnackBar` inline con estilos ad-hoc.
- **Animaciones uniformes por propósito:** duración desde `ui/theme/tokens.py` — `MOTION_HOVER_MS=120` (hover/press, curva `EASE_OUT`), `MOTION_ENTER_MS=200`, `MOTION_PANEL_MS=300` (rail y paneles, `EASE_IN_OUT`), `MOTION_SKELETON_MS=600` (`ui/components/song_row.py:100`). Prohibido `ft.Animation(<número>)` o `animation_duration=<número>` en `ui/`: reutilizar el propósito o añadir token con justificación. Si un patrón se repite, extraerlo como helper en su módulo single-source y migrar los usos existentes.
- **Tokens/variables:** todo color/borde/overlay en `ui/theme/tokens.py:1`, tipografías vía `ui/theme/fonts.py` (`FONT_TEXT`, `FONT_HEADLINE`, `brand_family`, `font_family_for`, `mono_family`), medidas fijas (`ITEM_H`, `SKELETON_COUNT`, anchos rail) y constantes de `core/config.py` / `services/authentication.py`. Prohibido hardcodear hex/`ft.Colors` o redefinir constantes localmente.

### Rendimiento y ciclo de vida en Flet 1.1.2

- **Thread-safety UI:** prohibido llamar `asyncio.create_task()`, `.update()` o mutar controles desde threads worker (`asyncio.to_thread`); cruzar siempre al loop UI con `loop.call_soon_threadsafe(...)` o `page.run_task(...)`.
- **Batching y aislamiento:** en mutaciones múltiples, mutar las propiedades necesarias y cerrar con un `.update()` único sobre el contenedor afectado (en Flet 1.1.2 `ft.context.disable_auto_update()` es función y no context manager; nunca usar `with`); marcar filas/tarjetas repetidas con `_isolated = True` para evitar recorridos completos de `ObjectPatch`.
- **Hover ligero y menús bajo demanda:** preferir `ButtonStyle` (`ControlState.HOVERED`) o `ink=True` sobre `on_hover` en listas; si se usa `on_hover`, nunca reconstruir iconos/tooltips ni llamar `page.update()`. En listas repetidas, usar `show_context_menu()` bajo clic/`on_secondary_tap_down` en lugar de `PopupMenuButton` eager por fila, y nunca mutar `PopupMenuButton.items` dentro de `on_open`.
- **Listas virtualizadas e imágenes:** las listas de altura uniforme fijan `item_extent=ITEM_H` y `cache_extent` acotado; las miniaturas (`_thumb_content_for`) fijan `cache_width=box * 2`, `cache_height=box * 2` y `gapless_playback=True`.

## Seguridad y limpieza — obligatorio

- **Nunca commitear secretos.** `.gitignore:18` ignora `.env`, `browser.json`, `spotify_cookies.json` y `config/*` (excepto `config/.gitkeep`). Verificar con `git status` antes de cualquier commit.
- **Atribución:** los commits se firman solo con la identidad del usuario. Sin `Co-Authored-By`, sin trailers de agente y sin tocar `user.name`/`user.email`: GitHub lista el trailer como co-contribuidor y el agente aparece en el gráfico de contributors del repo.
- **Nunca imprimir ni loguear valores de secretos.** Usar `envsitter` para inspeccionar `.env` sin exponer valores: `envsitter_keys`, `envsitter_match`, `envsitter_scan`. No usar `cat config/.env` / `cat browser.json` en logs o respuestas.
- **Rutas de credenciales:** primero sesión del navegador en memoria (`services/browser_session.py`); override manual en YouTube `config/browser.json` (`Cookie`, fijos en `services/authentication.py:31` y `SAPISIDHASH` recalculado en cada lectura), Apple `config/.env` (`APPLE_AUTH_BEARER`, `APPLE_MUSIC_USER_TOKEN` con prefijo `Bearer` opcional), Spotify `config/spotify_cookies.json` (`identifier` + `cookies.sp_dc/sp_key`). Respetar `ensure_config_dir()`/`load_runtime_env()`.
- **Caché:** `config/search_cache.json` soporta legacy `track_id` string; validar con `unwrap_search_result` en `core/cache.py`.
- **Artefactos:** no dejar `__pycache__/`, `*.heapsnapshot`, `exports/`, `transfer_failed_report.txt`, `.flet/`, `.venv/` en el repo. `__pycache__/exports/.flet/.venv` están en `.gitignore`; `*.heapsnapshot` debe borrarse manualmente.
- **Dependencias:** no añadir deps sin necesidad; si se añaden, fijar versión en `requirements.txt`.

## Gotchas verificados

- Apple Music es secuencial (`core/state.py:680` y `services/api_service.py:680`): no paralelizar búsquedas Apple aunque el semáforo global sea 2. La única excepción medida es la paginación de lectura: `_apple_collect_parallel()` pide páginas por `offset` con `APPLE_PAGE_WORKERS=5` y respeta `AppleRequestLimiter` en cada petición.
- Apple usa `httpx.Client` en `_http_session` (`services/api_service.py:299`); YouTube Music conserva `requests.Session` porque `ytmusicapi` valida `isinstance(requests_session, requests.Session)` (`ytmusic.py:226`). `spotapi` también depende de `requests`, así que no se puede eliminar del `requirements.txt`.
- El reporte de cierre vive en `core/transfer.py` (`TransferReport`/`TransferIssue`) y se construye en `AppState._finalize_transfer_report()` tanto en `DONE` como en `ERROR`. Se persiste append-only en `config/transfer_history.jsonl`; las inserciones manuales de alternativas añaden eventos `type: "resolution"`. Apple verifica la playlist creada con `_am_playlist_track_ids()` para reportar rechazos reales.
- `httpx.Response` no tiene `.ok` (usar `.is_success`) y responde **404**, no página vacía, al pedir `offset` más allá del final: `_apple_track_page()` lo trata como fin de lista solo si `offset > 0`.
- `include=tracks` en el detalle de playlist devuelve `relationships.tracks.meta.total` y la primera página (idéntica a `?offset=0`); el total no existe en `/tracks`.
- Spotify `Song` se reutiliza sobre el mismo `TLSClient` en `services/api_service.py:275` para evitar 5-8 requests de setup por búsqueda. No recrear `Config` en cada hunter.
- `load_playlist` resetea `transfer_state/progress/log` (`core/state.py:396`); `load_local_tracks` pone `destination_confirmed=False` y exige elegir destino.
- `GLOBAL_API_SEMAPHORE` en `services/api_service.py:121` limita toda la red a 2 concurrentes.
- Fuentes locales: solo extensiones en `_LOCAL_AUDIO_EXTENSIONS` se resuelven a disco; URLs con `://` se rechazan (`engine/parsers.py:376`).
