# Tests

Run everything from the repository root. Each Python test is a plain script, not a pytest suite: it prints what it
checks and exits non-zero if anything failed. `bash scripts/check.sh all` runs them the way both forges' workflows
do; after installing what they need:

```sh
python -m pip install --require-hashes --only-binary=:all: -r requirements-ci.txt
python -m pip install --require-hashes --only-binary=:all: -r requirements_test.txt
python3 tests/test_engine.py
python3 tests/test_engine_soak.py 3 1 2
python3 tests/test_integration.py
python3 tests/test_integration_soak.py 0.5 sdxl
python3 tests/test_integration_soak.py 0.5 flux_unet
python3 tests/test_release.py
node --test tests/frontend/*.test.mjs
```

| File | What it checks |
|---|---|
| `test_engine.py` | Engine rule checks and a multi-year simulation (plain python, no Home Assistant) |
| `test_engine_soak.py` | 30-year soak test: play the engine for decades with normal and hostile players and check nothing breaks |
| `test_integration.py` | Integration test: the whole Home Assistant side (setup, config and options flows, coordinator, sensors, buttons, services, websocket API, Assist tools, diagnostics redaction, the art studio and the LLM writer) against Home Assistant stand-ins (stubs.py), a fake ComfyUI that checks every workflow against ComfyUI's real node signatures, and a fake AI Task LLM; also that every entity and service has a name and an icon and that no translation holds a URL |
| `test_integration_soak.py` | Multi-year soak of the Home Assistant side: coordinator + art studio (fake ComfyUI) + LLM writer (fake AI Task) |
| `test_release.py` | The release scripts in `scripts/` (the tag check and notes, building and checking the zip, publishing to a fake Gitea server, planning GitHub's releases), that the version and minimum Home Assistant agree everywhere, and the workflows' rules: no telemetry, bash, pinned actions and images, no `actions/checkout` on pull requests |
| `frontend/art.test.mjs` | The pixel art's building blocks: seeded randomness, colour ramps, each race's look |

[CONTRIBUTING.md](../CONTRIBUTING.md#checking-a-change) says which to run for which change, and how long each takes.
The tests stand in for Home Assistant (`stubs.py`), so they can't prove the integration works on a real Home
Assistant: try changes on a real installation too.
