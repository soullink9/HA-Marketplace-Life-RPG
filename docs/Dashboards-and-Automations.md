# Dashboards and Automations

What's on each tab of the System panel, the dashboard card, and the ready-made automations. Everything uses
Home Assistant's own cards and automation editor: nothing to add as a dashboard resource, and nothing goes in the
config folder.

## The System panel

It has ten tabs (the tab bar wraps onto two rows on a phone):
- **Status:** your adventurer in their gear, level, rank, HP and MP, job, race, attributes, skills, active bonuses and where they come from, today's episode title and the goddess's line.
- **Quests:** the daily choice, the daily quests, emergency and penalty windows with timers, and the bounty board.
- **Labyrinth:** this week's guardian, floor trait, depth, creature tally and bestiary.
- **Inventory:** paper doll with six slots, chests, items, enhance, sell and salvage.
- **Market:** Marrow Fennick, the current stock, haggling, your bag of consumables and your wardrobe.
- **Class:** all eight jobs with their levels, passives and skills, plus skill proficiency.
- **Records:** badges, and the titles and hidden quests you've earned.
- **Goddess:** her portrait, devotion and blessings, a chat with her, and your racial gift tree.
- **Log:** 30-day chart, the weekly chronicle and the System log.
- **Gallery** (while paintings are on): every painting with its Repaint, and the choices for you, the goddess and Marrow.

If several adventurers exist, switch between them at the top; you can only act for your own (admins can act for anyone).

## Dashboard cards

Add a card of `type: custom:life-rpg-card` with `view: compact | status | quests | labyrinth` and an optional `adventurer: Name`. Tapping a card opens the panel. [`examples/dashboard.yaml`](../examples/dashboard.yaml) has a ready view.

## Automations

Phone notifications: the [`examples/automations/`](../examples/automations) folder has one automation per file, each pasted straight into the automation editor (nothing goes in the config folder, no packages or `!secret`), for Home Assistant 2026.11 and newer:
- [System notifications](../examples/automations/life_rpg_notifications.yaml): emergencies and their fines, penalty quests, choices, level and rank ups, guardians (including one that survived its week and returns, with the try number and the gold the loss cost), jobs, skills, hidden quests, evolutions, titles and more.
- [Secure your streak](../examples/automations/life_rpg_streak_nudge.yaml): at 8 pm, if today isn't cleared, what's still doable (or how many quests the penalty quest needs).
- [Guardian within reach](../examples/automations/life_rpg_guardian_push.yaml): Sunday at 5 pm, if the guardian has 25% HP or less, the reward for felling it and what losing the week would cost.
- [Goddess good morning](../examples/automations/life_rpg_goddess_morning.yaml): her good-morning message as soon as she writes it (needs written flavour on).
- [Chore waiting for approval](../examples/automations/life_rpg_chore_approval.yaml): kids mode, tells a parent when a child marks a chore done.

To add one: **Settings → Automations & scenes → Create automation → Create new automation → ⋮ → Edit in YAML**, select everything, paste the file's contents over it, change `notify.mobile_app_your_phone` and the `user_` prefix (or switch to the visual editor and pick them), and save. You can rename the achievements entity in its settings and the automation follows if you pick it again; renaming no longer removes and re-adds it. Paintings clean up after themselves (gear, portraits and goddesses unseen for a week of play), so no automation is needed to tidy `/config/life_rpg/art`.

[Entities](Entities.md) lists every sensor and event these use.
