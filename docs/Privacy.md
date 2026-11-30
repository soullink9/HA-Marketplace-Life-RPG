# Privacy

What leaves your Home Assistant, and what doesn't. Life RPG needs no account, no API key and nothing on the
internet: everything below is a service you set up and point it at yourself.

| Sent to | What is sent | Why | How often |
|---|---|---|---|
| Your ComfyUI (the address you enter; only while Art style is Painted) | Painting prompts, and with an image-edit model the character's base painting | To paint portraits, gear, guardians and characters | When something new needs painting, and when you press Repaint |
| The AI Task entity you pick (Home Assistant's default if empty) | Your adventurer's progress, the day's events, and what you type in chats | To write the goddess's and the merchant's words, side quests, item lore and the weekly chronicle | A few times a day, and on every chat message |
| The conversation agent you pick for the goddess (optional) | The game's facts and what you say to her | To answer as her in your own assistant's voice | On every chat message |

With a local model such as Ollama, all of that stays on your network; with a cloud LLM, it goes to that provider.
The panel, cards and pixel art are served by your own Home Assistant: no fonts, scripts or images load from
anywhere else. Life RPG sends no location anywhere.

## Telemetry

None. No analytics, usage statistics, crash reports, update checks or phone-home, and nothing is ever sent to the
developer. The repository's own tools are checked too:

| Source | Status |
|---|---|
| GitHub CLI (`gh`), used by the GitHub release workflow | Telemetry on by default; switched off with `GH_TELEMETRY=false` and `DO_NOT_TRACK=1` in every workflow |
| `actions/checkout` on pull requests | Sends a report that can't be switched off; the workflows that run on pull requests fetch with plain git instead |
| hassfest, the HACS action, `setup-python`, `upload-artifact` and `download-artifact`, ruff, probatio, Pillow | Checked: they send nothing |
| pip installing from PyPI | PyPI counts downloads from its own server logs (operating system and Python version). That's PyPI's side and can't be switched off |

`tests/test_release.py` fails if any workflow loses either switch.

## Security

- Only you (or an admin) can act for your adventurer or chat as them. Other household members can watch your
  progress, but not your conversations.
- A ComfyUI address with a user name and password in it is stored in the adventurer's settings and never shown:
  messages and diagnostics leave it out.
- Paintings are served at `/life_rpg_art/<hash>.webp` without a login, like `/local`. The names are unguessable
  hashes. Images from ComfyUI are checked to be real pictures of a sensible size before they're saved.
- Saves stay in `.storage/life_rpg.<entry_id>`, paintings in `/config/life_rpg/art/`.
- To report a vulnerability, see [SECURITY.md](../SECURITY.md): privately, never in a public issue.
