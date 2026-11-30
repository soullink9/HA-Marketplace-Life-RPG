# Contributing to Life RPG

Thanks for helping. This page is for anyone changing the code: how to check a change, the rules the code keeps,
how to write commits, and how a release happens.

## Checking a change

You need Python 3.14, the same as Home Assistant 2026.11 (the integration supports nothing older), and Node for
the panel checks. From the repository root:

```sh
python -m pip install --require-hashes --only-binary=:all: -r requirements-ci.txt
python -m pip install --require-hashes --only-binary=:all: -r requirements_test.txt
ruff check && ruff format --check
bash scripts/check.sh tests        # every Python test, with short soaks
node --test tests/frontend/*.test.mjs
python3 scripts/build_package.py
```

`bash scripts/check.sh all` runs lint, tests, panel and package in one go: it is exactly what both forges' workflows
run. With an older system Python, `uv venv -p 3.14 .venv` and `uv pip install --python .venv ...` work too
(`.venv/` is ignored).

| Command | Time | When |
|---|---|---|
| `ruff check` and `ruff format` | seconds | every change |
| `bash scripts/check.sh panel` (`node --check` on every panel script, then `node --test tests/frontend/*.test.mjs`) | seconds | any panel change |
| `python3 tests/test_engine.py` | a minute or two | every change |
| `python3 tests/test_integration.py` | seconds | any change outside `engine/` |
| `python3 tests/test_engine_soak.py 30 1 2 3 4 5 6` | long (minutes per player and seed, on all cores) | any change to how the game plays |
| `python3 tests/test_integration_soak.py 3 sdxl` and `python3 tests/test_integration_soak.py 3 flux_unet` | several minutes each | any change to painting, writing or the coordinator |
| `python3 tests/test_release.py` | seconds | any change to `scripts/`, the workflows or the version |
| `python3 scripts/build_package.py` | seconds | before a release: builds `dist/life_rpg.zip` and checks it installs |

Any change to how the game plays (rules, rewards, content pools, the market) gets the full 30-year run before it
ships: some problems (a list that grows forever, a number that overflows, a pool that runs dry) only show up
after years of play. The run prints `30/30 runs finished cleanly` when all is well.

Home Assistant's `hassfest` and the Marketplace's HACS action come from GitHub and run only there, after a push;
the tests cover what hassfest is known to reject (such as URLs in translations). [tests/README.md](tests/README.md)
lists what each test checks.

## Standards for every change

- **Nothing talks to the internet.** The only outside connections are the ComfyUI address the user enters and
  the AI Task entity or conversation agent they pick in Home Assistant. No fonts, scripts, images, analytics or
  update checks from anywhere else, in the integration or in the panel.
- **No telemetry, ever.** No analytics, usage reporting, crash reporting (Sentry and the like), tracking or
  phone-home, in the integration, the panel, the dependencies, the workflows or the tools they run. Every workflow
  sets `GH_TELEMETRY: "false"` (gh reports usage by default) and `DO_NOT_TRACK: "1"`; `tests/test_release.py`
  checks both. A new tool that collects usage data is turned off or not used.
- **No new dependencies.** `manifest.json` has no `requirements`, and the panel has no build step. Pillow is used
  when present (it ships with Home Assistant) and everything works without it.
- **The engine stays pure.** `custom_components/life_rpg/engine/` never imports Home Assistant. It takes readings
  and a clock, and returns a view and events. That's what lets the simulations play 30 years in minutes.
- **The game decides every number.** The LLM only writes words, and it's told exactly what each reward is (a
  character's line that oversells a prize is thrown away).
- **Saves must keep loading.** A save is the JSON from `new_ledger()` in `engine/rules.py`. When it loads, any
  key the save doesn't have takes its default (`new_ledger() | saved`), so adding a key is safe. Renaming or
  reshaping a key needs a small conversion in `Game.__init__` so existing players keep their progress.
- **Readable over clever.** Write code a newcomer can follow on the first read. Prefer a few plain lines with a named
  variable to a dense one-liner, a nested conditional expression, or a trick that needs a comment to decode.
- **Comment the why.** Every function and class has a docstring. Comments explain why the code does something
  non-obvious (a quirk of the device or service, a Home Assistant rule, a deliberate trade-off), not what each line
  does.
- **Keep names consistent.** Follow the names already used in the integration: the same words for
  the same things, Home Assistant's conventions for entities and config entries, `snake_case` for Python names and
  `camelCase` for JavaScript.
- **Keep the docs in step.** When you change a function, class or behaviour, update its docstring, its comments and the
  pages under `docs/` (and the README) that describe it in the same commit.
- **Keep the tests green.** Every change keeps existing behaviour and passes all of the tests. When you
  fix a bug, add the situation that caused it to the tests so it stays fixed.
- **No new dependencies without approval.** Don't add a third-party library (to `manifest.json`, the
  requirements files or CI) without asking in an issue first. This page says what it already depends on and why.

### Where things live

The [Development](docs/Development.md) page has the full file map.

The [Development](docs/Development.md) page has the full file map. The usual places to make a change:

| To change | Look in |
|---|---|
| Names, flavour text, jobs, titles, badges, hidden quests, choices, side quests | `engine/content.py` |
| XP, levels, ranks, streaks, fines, limits and other tuning numbers | `engine/rules.py` |
| Chests, gear, affixes, enhancing, salvage, bonus caps | `engine/loot.py` |
| Prices, stock, deliveries, haggling | `engine/market.py` (rules) and `engine/shop.py` (the player's actions) |
| How characters look and the painting prompts | `engine/appearance.py` |
| ComfyUI workflows, the painting queue, the art folder | `art.py` |
| What the LLM is asked to write | `lore.py` |
| The panel and cards | `frontend/life-rpg.js`, styles in `frontend/styles.js` |
| The pixel art | `frontend/art.js` (adventurers, items, monsters) and `frontend/cast.js` (everyone else) |

**Adding a player action** (a new button): add the method to the `Game` class (or the mixin it belongs in),
add it to the handler table in `LifeRPGCoordinator.async_action` (`coordinator.py`), add any new argument to the
`life_rpg/action` schema in `websocket.py`, then call it from the panel with `this.action("name", {...})`.
Add an Assist tool in `llm_api.py` if it makes sense by voice.

**Adding an event:** add it to `EVENT_TYPES` in `engine/rules.py`, give it a line in `describe()` in
`frontend/life-rpg.js` (toasts and the log), add it to `translations/en.json` under `entity.event.achievements`, and list it
on the [Entities](docs/Entities.md) page.

**Adding an option:** the form is in `config_flow.py`, its labels in `translations/en.json`, and the option is
read in `coordinator.py`. Options apply without losing progress (the entry reloads).

### Test layout

```
tests/
  stubs.py                stand-ins for Home Assistant and the libraries the integration uses
  test_integration.py     the real integration against the stand-ins and a fake ComfyUI and LLM
  test_<subject>.py       any other checks (test_engine.py, test_release.py)
  test_<subject>_soak.py  a long simulation: it takes a length as an argument, and CI runs a short one
  frontend/*.test.mjs     node --test files for the panel's modules, no npm packages
```

Every `test_*.py` is a plain script, not a pytest suite: run it with `python3` from the repository root, and it
exits non-zero if any check fails. [Development](docs/Development.md#deliberate-choices) says why the tests stand in
for Home Assistant instead of using `pytest-homeassistant-custom-component`. What the tests import is pinned in
`requirements_test.txt`, to the versions Home Assistant ships.

### The Marketplace

`hacs.json` at the root is the Marketplace's file: the name it lists and the oldest Home Assistant release the
integration works with (Home Assistant 2026.11, written `2026.11.0`). The README's and
[Installation](docs/Installation.md)'s **Needs** lines say the same; `tests/test_release.py` fails if they differ.
`hacs.json` doesn't set `zip_release`: the Marketplace installs `custom_components/life_rpg/` from the tagged source.

### Only the latest Home Assistant

Life RPG is built for the current Home Assistant release and nothing older: no code for older versions, and new
Home Assistant behaviour is taken up straight away. When a release needs a newer Home Assistant, raise `hacs.json`
and the **Needs** lines together; the Marketplace then hides that release from older installations.

## Commits

[Conventional Commits](https://www.conventionalcommits.org/): a type, then a short summary in the imperative,
lower case. A release commit ends its subject with `, release <version>`. The body says in a sentence or two what
changed for users and why, then lists the changes; wrap it near 72 to 80 columns.

```
feat: a diagnostics download for bug reports, release 2026.11.29

Settings → Devices & services → Life RPG → Download diagnostics now gives a
file to attach to a bug report, with private values redacted:
- the adventurer's settings, game state and the painter's status
- the ComfyUI address, linked user and chats redacted
```

Types: `feat`, `fix`, `ci`, `docs`, `refactor`, `test`, `chore`. A breaking change (entity IDs, state values,
removed options) adds `!` (`feat!: ...`) and a `BREAKING CHANGE:` paragraph, and opens its changelog entry with a
bold **Breaking:** bullet. The only trailer is `Co-authored-by:`, for a contributor whose work is applied.

## Releasing

Gitea is the main copy of this repository. It push-mirrors to GitHub, the public copy: the Marketplace installs
from GitHub's releases, so every link in the docs and release notes points there.

**Versions are dates**, `YEAR.MONTH.DAY` with no leading zeros (`2026.1.5`, not `2026.01.05`), in US
Eastern time. A second release on the same day adds a fourth number, starting at 2 (`2026.11.29.2`). That's the
format Home Assistant uses, and it sorts correctly for the Marketplace (`2026.11.29` < `2026.11.29.2` <
`2026.11.30`); a suffix such as `-R2` would sort below the plain version. There are no pre-releases. The 1.x
versions before 2026.11.29 keep their old headings in the changelog.

Every change to anything that ships or runs (the integration, tests, scripts, workflows, pins) is a release.
A change to documentation only (README, `docs/`, the root `.md` files) is a plain `docs:` commit on `main`, with no
version or tag; a note under `## Unreleased` → `### Repository` in `CHANGELOG.md` if readers should notice it.

1. Make the change, with its docs and tests, in one commit.
2. Set `version` in `custom_components/life_rpg/manifest.json`. It's the only version number: the panel, the
   device page and the websocket read it from there.
3. Add `## <version>` at the top of [CHANGELOG.md](CHANGELOG.md): user-facing bullets first, developer-only ones
   under `### Repository` (move anything under `## Unreleased` into it).
4. Run every check above (and the 30-year run if the game changed).
5. Commit on `main`, then make an annotated tag: `git tag -a v<version> -m "Life RPG <version>"`.
6. Push both to Gitea: `git push origin main v<version>` (main before or with the tag, never the tag alone).

Gitea's **Release** workflow (`.gitea/workflows/release.yml`) then refuses any tag that isn't a date version
matching `manifest.json` and a changelog section (`scripts/release_notes.py`), runs every check, builds
`life_rpg.zip` and checks it installs as `custom_components/life_rpg/` (`scripts/build_package.py`), and publishes
the release on Gitea with the zip and notes. **Actions → Release → Run workflow** with a version does the same and
creates the tag.

Gitea's push mirror then sends the commits and the tag to GitHub (on every push, and every 8 hours). Every mirror
push starts GitHub's **Release** workflow (`.github/workflows/release.yml`), which publishes each date-version tag
that has no GitHub release yet, oldest first: the same checks, then the same files (the builds are repeatable,
byte for byte), title (`V<version>`) and notes. Don't make releases or tags on GitHub itself.

**When a release doesn't appear on GitHub:** check the mirror synced (**Settings → Repository → Mirror settings →
Synchronize now** on Gitea), then GitHub's Release run. Its **Run workflow** button retries every missing release.
A failed release is fixed with a new release, never by moving the tag.

**Keep every tag on Gitea.** The push mirror makes GitHub's tags match Gitea's, so a tag deleted on Gitea is deleted
on GitHub, and the release on it turns into a draft.

**Pinning.** GitHub actions are pinned to a full commit (the version in a comment), the Gitea image
(`python:3.14-trixie`) by digest, and ruff and the tests' packages by version and hashes. To update one, look up
the new commit, digest or hashes, read what changed (telemetry too), replace every occurrence (`grep -rn` the old
value) and ship it as a release.

**No telemetry, ever.** Every workflow's top-level `env:` sets `GH_TELEMETRY: "false"` and `DO_NOT_TRACK: "1"`, and
`tests/test_release.py` checks it. A new tool, action or dependency is checked for telemetry first;
[Privacy](docs/Privacy.md#telemetry) lists what was checked.

The Gitea workflows use no actions (they would download from GitHub): each job runs in the Python image, fetches
the code from Gitea with git and calls the scripts in `scripts/`. When the runner's jobs can't reach Gitea at its
public address, set an Actions variable `GITEA_INTERNAL_URL` (for example `http://gitea-server:3000`). On Gitea
versions without workflow permissions, set the repository's default Actions token to read-only and give the
release job a `RELEASE_TOKEN` secret that can only create releases.

## Reporting bugs

[Open an issue on GitHub](https://github.com/soullink9/HA-Marketplace-Life-RPG/issues/new/choose) with your Home
Assistant version, the Life RPG version, what you did and what you expected, and the log (**Settings → System →
Logs**, search for `life_rpg`) or the adventurer's diagnostics download. For painting problems, say which model
type and image-edit model you use; for LLM problems, which integration provides your AI Task entity.
Vulnerabilities go through [SECURITY.md](SECURITY.md) instead.

Please follow the [Code of Conduct](CODE_OF_CONDUCT.md).
