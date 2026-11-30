# Development

For anyone changing the code. [CONTRIBUTING.md](../CONTRIBUTING.md) has the rules the code keeps and how to release.

## Testing
Everything runs with plain Python 3.14 (what Home Assistant 2026.11 runs on); nothing needs a real Home Assistant, ComfyUI or LLM.

| Command | What it checks |
|---|---|
| `python3 tests/test_engine.py` | The game's rules, then a three-year simulation of a casual, a steady and a dedicated player (the Pacing table comes from it). |
| `python3 tests/test_engine_soak.py` | A 30-year soak with casual, steady, grinder, shopper and chaotic players (breaks of up to two months, missing and junk sensor data, random and invalid actions, a restart every year). It checks for crashes, broken invariants, save size and update speed. `python3 tests/test_engine_soak.py 3 1 2` is a quicker 3-year run. |
| `python3 tests/test_integration.py` | The whole Home Assistant side (setup, options, sensors, buttons, actions, the panel's websocket API, Assist tools, the painter and the LLM writer) against stand-ins for Home Assistant, a fake ComfyUI that checks every workflow against ComfyUI's real node signatures, and a fake LLM. Needs `requirements_test.txt` installed. |
| `python3 tests/test_integration_soak.py 3 sdxl` | Three years of the Home Assistant side in fast time, with the fake ComfyUI (`sdxl` or `flux_unet`) and LLM: painting and writing budgets, queues, the art folder. |
| `python3 tests/test_release.py` | The release scripts in `scripts/` (the tag check and notes, building and checking the zip, publishing to a fake Gitea server, planning GitHub's releases), that the versions agree, and the workflows' rules (no telemetry, bash, pinned actions and images). |
| `node --test tests/frontend/*.test.mjs` | The pixel art's building blocks (seeded randomness, colour ramps, each race's look), with Node's own test runner and no packages. |

`bash scripts/check.sh all` runs all of these (shorter soaks) plus `ruff`, the panel check and building the zip, exactly as Gitea's runner does on every push; GitHub runs the same plus Home Assistant's `hassfest` and the Marketplace's checks. See [CONTRIBUTING.md](../CONTRIBUTING.md) for where to make changes and how to release.

## Files

| Path | What it holds |
|---|---|
| `custom_components/life_rpg/` | The integration. `__init__.py` sets it up and registers the panel; `config_flow.py` the setup and Configure pages; `coordinator.py` reads the sensors and runs one adventurer's game; `sensor.py`, `event.py`, `button.py` the entities (icons in `icons.json`); `diagnostics.py` the redacted diagnostics download; `services.py` the actions; `websocket.py` the panel's API; `llm_api.py` the Assist tools; `lore.py` the LLM's words; `art.py` the ComfyUI painter. |
| `custom_components/life_rpg/engine/` | The whole game in plain Python, with no Home Assistant imports. `game.py` holds the `Game` class (the day loop, scoring, progression, the labyrinth, choices and emergencies), with its other parts in `shop.py` (the market), `board.py` (the bounty board), `inputs.py` (sensors, corrections and hand logging) and `characters.py` (portrait choices, chats and gifts). `rules.py` has the tuning constants and formulas, `content.py` every name, table and line of text, `loot.py` chests and gear, `market.py` gold, stock and haggling, and `appearance.py` looks and painting prompts. |
| `custom_components/life_rpg/frontend/` | The System panel and cards (`life-rpg.js`), their styles (`styles.js`), the pixel-art engine (`art.js`) and the cast (`cast.js`). Plain ES modules, no build step. |
| `custom_components/life_rpg/translations/`, `services.yaml`, `brand/`, `LICENSE` | UI text, action descriptions, the integration's icon and logo, and the licence that ships in the release zip. |
| `examples/` | A dashboard view and five phone-notification automations to paste into the automation editor (Home Assistant 2026.11+). |
| `tests/` | `test_engine*.py`: the engine (no Home Assistant needed); `test_integration*.py`: the Home Assistant side, with the stand-ins in `stubs.py`; `test_release.py`: the release scripts. `README.md` lists what each checks. |
| `scripts/` | The release helpers both release workflows use (see [Tests and releases: the files](#tests-and-releases-the-files)). |
| `pyproject.toml`, `requirements-ci.txt`, `requirements_test.txt`, `.gitea/`, `.github/` (repository root) | Lint settings; ruff and the tests' packages, pinned with hashes; Gitea's test and release workflows (the main copy, no GitHub needed); GitHub's checks (hassfest, the Marketplace's), its copy of each release and the bug report form. |

## Tests and releases: the files

Gitea is the main copy of this repository; it push-mirrors to GitHub, the public copy people install from.

| File | What it does |
|---|---|
| `.gitea/workflows/test.yml` | Runs every check on each push to Gitea (`scripts/check.sh`, in a digest-pinned `python:3.14-trixie` image with Debian's Node), with no actions downloaded from GitHub |
| `.gitea/workflows/release.yml` | Publishes a release on Gitea (Run workflow button, or a pushed version tag); its tag then reaches GitHub through the push mirror |
| `.github/workflows/release.yml` | After any push from Gitea's mirror (or from its Run workflow button), publishes every version tag GitHub has no release for yet, with the same files, title and notes as Gitea's: the copy the Marketplace installs from |
| `.github/workflows/ci.yml` | GitHub's checks on every push: lint, the tests and Home Assistant's `hassfest` (which comes from GitHub, so it runs only there) |
| `.github/workflows/validate.yml` | The Marketplace's own checks (the HACS action), which its catalog requires; GitHub only, for the same reason |
| `scripts/check.sh` | Every check, by step (`install`, `lint`, `tests`, `panel`, `package`, `all`): what both forges' workflows run, and what you run locally |
| `scripts/release_gitea.sh`, `scripts/release_github.sh` | The publishing step of each release workflow: check the tag, build the zip, publish |
| `scripts/release_notes.py` | Shared by both release workflows: checks the tag is a date version matching `manifest.json`, gives the release's title, writes the notes (install steps with the zip's address on GitHub, then the changelog section) |
| `scripts/build_package.py` | Builds `dist/life_rpg.zip`, the same bytes every time, and checks it with `check_package.py` |
| `scripts/check_package.py` | Checks the zip the way it gets installed: one `life_rpg/` folder, a manifest for that domain at the repository's version, the licence, the brand icon at 256 and 512 pixels, exactly the integration's files |
| `scripts/publish_gitea_release.py` | Creates or updates the Gitea release and uploads its files, through Gitea's API (standard library only) |
| `scripts/plan_github_releases.py` | Used by the GitHub release workflow: lists the date-version tags GitHub has no published release for yet, oldest first by number, and which one becomes "Latest" (standard library only) |
| `tests/test_release.py` | Tests the Python scripts, publishing against a fake Gitea server, and the workflow rules |

## Deliberate choices

Home Assistant's integration quality scale is the checklist for reviews. Where Life RPG differs, on purpose:

- **Tests use stand-ins for Home Assistant** (`tests/stubs.py`), not `pytest-homeassistant-custom-component`. The
  game is played over decades in the soak tests, which needs a fast, fake clock; and that package still brings
  Home Assistant 2026.10, older than the 2026.11 this integration needs. Try changes on a real installation too.
- **No reauthentication or reconfigure flow:** there are no credentials or hosts at setup; the ComfyUI address and
  everything else change on the Configure form.
- **The unique ID is the adventurer's name** (slugified), checked for duplicates. Changing it now would orphan every
  adventurer's entities, so it stays.
- **Game messages aren't translated** (English only): they come from the game engine, which has no Home Assistant
  imports, and are shown in the panel.
- **No private-address blocking for ComfyUI:** ComfyUI lives on your own network, so a private address is the
  normal case. Only admins can set it.
- **Example automations instead of blueprints:** each one pastes straight into the automation editor, with
  nothing in the config folder.
