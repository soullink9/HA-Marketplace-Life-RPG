# Installation

Life RPG is a custom integration for Home Assistant. This page covers installing it, adding an adventurer, updating and removing it.

**Needs:** Home Assistant 2026.11 or newer. It reaches no hosts on its own. Optional: [ComfyUI](https://github.com/comfyanonymous/ComfyUI) for paintings, and an LLM integration with an AI Task entity (Ollama, for example) for the goddess's and the merchant's words.

## From the Marketplace

In Home Assistant 2026.11 and newer, open **Settings → Marketplace**, search for **Life RPG** and install it. The
first install needs no restart: go straight on to **Set up**. Updates then show up under **Settings → Updates**,
and Home Assistant offers the restart an update needs as a repair.

If it isn't listed yet, add it from its link instead: this repository's address,
`https://github.com/soullink9/HA-Marketplace-Life-RPG`. Adding from a link needs Home Assistant to be connected to GitHub.

To install by hand instead, follow the steps below.

## Download

Copy the [`custom_components/life_rpg`](../custom_components/life_rpg) folder from this repository into `/config/custom_components/` (so you end up with `/config/custom_components/life_rpg/manifest.json`), then restart Home Assistant.

## Set up

1. On each Android phone, enable the Health Connect sensors in **Companion app → Settings → Manage sensors → Health Connect**: daily steps, sleep duration, daily floors and daily hydration.
2. Use the button under these steps, or go to **Settings → Devices & services → Add integration → Life RPG**. Each entry is one adventurer. Pick:
   - **Name:** becomes the entity prefix (`User` gives `sensor.user_level`).
   - **Home Assistant user:** who plays as this adventurer in the System panel.
   - **Race:** chosen for life.
   - **Body:** how your adventurer is drawn (androgynous, feminine or masculine).
   - **Goddess name** (optional): she's called Lune unless you name her.
   - **Sensors and goals.** Leave a sensor empty to skip that quest, or tick it under **Log in Home Assistant**.
3. Open **System** in the sidebar.

[![Open your Home Assistant instance and start setting up Life RPG.](https://my.home-assistant.io/badges/config_flow_start.svg)](https://my.home-assistant.io/redirect/config_flow_start/?domain=life_rpg)

## Settings

Everything else is on the integration's **Configure** form, and progress is always kept when you change it. The
[Settings](Settings.md) page lists every option.

## Updating

**After an update** (copy the new `life_rpg` folder over the old one), restart Home Assistant. Browsers and the Home Assistant app pick up the new panel by themselves; if a screen was left open, it says so and offers a **Reload** button.

## Removing

**Settings → Devices & services → Life RPG**, then **⋮ → Delete** on each adventurer. That deletes the adventurer's
save. Remove the integration in **Settings → Marketplace** (or delete `/config/custom_components/life_rpg/`),
restart Home Assistant, and delete `/config/life_rpg/` if you want the paintings gone too.

Next: [Phones and Sensors](Phones-and-Sensors.md) if a quest stays empty, then [How the Game Works](How-the-Game-Works.md).