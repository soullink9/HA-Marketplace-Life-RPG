# Disclosure

This project was primarily created for personal use and for my family. While I may provide updates, they are not guaranteed. However, if you've stumbled upon this and find it interesting, feel free to download and use it. I had a great time building this and hope you enjoy it.

Note: Built with the assistance of Claude.ai. I’m putting it here now so you don't have to hunt for it below.

<p align="center">
  <img src="docs/images/logo.png" alt="soullink9 logo" width="200">
</p>

# Life RPG

A game for Home Assistant. Your phone's health sensors become daily quests, and the rest is an RPG built to be
played for years, by everyone in the household.

[![Open your Home Assistant instance and open this repository in the Marketplace.](https://my.home-assistant.io/badges/marketplace_repository.svg)](https://my.home-assistant.io/redirect/marketplace_repository/?owner=soullink9&repository=HA-Marketplace-Life-RPG&category=integration)

[![Open your Home Assistant instance and start setting up Life RPG.](https://my.home-assistant.io/badges/config_flow_start.svg)](https://my.home-assistant.io/redirect/config_flow_start/?domain=life_rpg)

- **Levels that never cap:** XP and levels forever, with letter ranks on top (E → S, then S+1, S+2…).
- **Eight jobs**, each with its own level, passives and skills, and skill proficiency that grows every day you practise.
- **A racial gift** that evolves down the path you train most.
- **A labyrinth:** one floor a week, forever, each guarded by a generated monster.
- **Daily choices** from a travelling cast of merchants, spirits and rivals.
- **Emergency, penalty and hidden quests**, and a bounty board (with a kids mode for chores).
- **Loot:** chests, six gear slots, six rarities, named uniques, enhancement.
- **Titles, endless badges**, and devotion to a goddess whose only believer is you.
- **Gold and a market:** Marrow Fennick's cart restocks three times a day, and he loves a good haggle.
- **Painted art** from your own ComfyUI, with the pixel art as the stand-in.
- **Your LLM in the game:** talk to the goddess, haggle in your own words, get written mornings, side quests, item lore and a weekly chronicle, and play by voice through Assist.
- **Setup and settings are done entirely in the UI**, with no YAML, API keys or extra packages.

Everything lives in a full-screen **System** panel in the sidebar, and each adventurer is a device with its own
sensors, buttons and achievements event. Each logged-in Home Assistant user sees their own adventurer and can watch
the rest of the household's, and matching dashboard cards are included. It's a hobby project and a game: the
health numbers are for fun, not medical advice.

## Install

**Needs:** Home Assistant 2026.11 or newer. Optional: [ComfyUI](https://github.com/comfyanonymous/ComfyUI) for paintings, and an LLM integration with an AI Task entity (Ollama, for example) for the goddess's and the merchant's words.

1. **Download.** Install **Life RPG** from the Marketplace (**Settings → Marketplace**; the first badge above adds it), or copy the [`custom_components/life_rpg`](custom_components/life_rpg) folder into `/config/custom_components/` and restart Home Assistant.
2. **Add an adventurer.** Go to **Settings → Devices & services → Add integration → Life RPG**. Each entry is one adventurer: pick a name, the Home Assistant user who plays, a race, and the sensors and goals for each quest.
3. **Configure.** Each adventurer's **Configure** form holds the quests, bounties, the goddess, working hours and the art and AI settings: [Settings](docs/Settings.md) lists them all. Then open **System** in the sidebar and play.

On Android, the quests read the companion app's Health Connect sensors (daily steps, sleep duration, daily floors, daily hydration). Any quest can also be logged by hand. The [Installation](docs/Installation.md) and [Phones and Sensors](docs/Phones-and-Sensors.md) pages have the details, including iPhone.

## Documentation

The other pages here cover everything else:

| Page | What's in it |
|---|---|
| [Installation](docs/Installation.md) | What it needs, installing from the Marketplace or by hand, adding an adventurer, updating and removing. |
| [Settings](docs/Settings.md) | Every option on the Configure form, with its default. |
| [Entities](docs/Entities.md) | Every sensor, button and event, with entity ID examples. |
| [Dashboards and Automations](docs/Dashboards-and-Automations.md) | The System panel's tabs, the dashboard card, and ready-made automations to paste in. |
| [How the Game Works](docs/How-the-Game-Works.md) | Quests, streaks, emergencies, choices, the bounty board, jobs, skills, the labyrinth, races, gear, titles, badges, devotion and pacing: where every number comes from. |
| [Phones and Sensors](docs/Phones-and-Sensors.md) | Android and iPhone sensors, logging by hand, and sensors that count wrong. |
| [Market and Haggling](docs/Market-and-Haggling.md) | Gold, deliveries, consumables, cosmetics and haggling. |
| [Paintings and ComfyUI](docs/Paintings-and-ComfyUI.md) | Pixel art or paintings, models, image-edit models, the Gallery and painting speed. |
| [The Goddess and Your LLM](docs/The-Goddess-and-Your-LLM.md) | The goddess, words from your own LLM, and playing by voice. |
| [Troubleshooting](docs/Troubleshooting.md) | Debug logging, diagnostics, common questions and known issues. |
| [Privacy](docs/Privacy.md) | Everything that leaves your Home Assistant, telemetry (none) and security. |
| [Development](docs/Development.md) | The file map, testing, the release files and deliberate choices. |

## Privacy and Security

No account, no API key and no tracking. Life RPG contacts nothing on the internet by itself: the only outside
connections are to the ComfyUI address you enter (painting prompts go there) and the AI Task entity or
conversation agent you pick (your progress and chats go there); with a local LLM such as Ollama, everything stays
on your network. A ComfyUI address with a password in it stays in the adventurer's settings and never appears in
messages or diagnostics, and only you (or an admin) can act or chat as your adventurer. There is no telemetry of
any kind, and the repository's workflows switch off the GitHub CLI's (on by default). See
[Privacy](docs/Privacy.md) and [SECURITY.md](SECURITY.md).

## Contributing

Bug reports and pull requests are welcome: [open an issue](https://github.com/soullink9/HA-Marketplace-Life-RPG/issues/new/choose).
[Development](docs/Development.md) has the file map and tests, and [CONTRIBUTING.md](CONTRIBUTING.md) how to check a
change and how releases work.

## Credits

Life RPG uses no outside data sources or services of its own: paintings come from your own ComfyUI and words from
your own Home Assistant AI Task entity. It is not affiliated with or endorsed by Home Assistant, the Open Home
Foundation, Nabu Casa or ComfyUI.

Everything else was written for this project, with help from Claude, Anthropic's AI model.

## License

[MIT License](custom_components/life_rpg/LICENSE). You may use, copy, change and share this integration freely, as
long as you keep the copyright notice.
