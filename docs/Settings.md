# Settings

Everything after setup is on the integration's **Configure** form: **Settings → Devices & services → Life RPG**,
then **Configure** on an adventurer. Pick a page; saving it reloads that adventurer, and progress (level, gear,
titles, streak) is always kept. Your race can't be changed after setup.

## Quests and goals

| Option | Default | What it does |
|---|---|---|
| **Home Assistant user** | the one picked at setup | Who plays this adventurer in the System panel. |
| **Steps sensor** (Stamina) and **Daily step goal** | none, 8000 | The sensor that counts today's steps, and the goal for full credit. Leave the sensor empty to skip the quest. |
| **Sleep duration sensor** (Vitality) and **Sleep goal** | none, 7.5 h | Last night's sleep, and the goal. |
| **Bedtime quest** (Wisdom) and **Bedtime target** | on, 23:00 | Full credit for falling asleep by the target, fading to zero an hour later. The time comes from the sleep sensor. |
| **Clock** | from your country | Times of day in 12-hour (AM/PM) or 24-hour form. |
| **Floors climbed sensor** (Strength) and **Daily floors goal** | none, 10 | Today's floors, and the goal. |
| **Hydration sensor** (Intelligence), **Water unit** and **Daily water goal** | none, mL, 2000 | Today's water, in millilitres or US fluid ounces (a glass is 250 mL or 8 fl oz). |
| **Log in Home Assistant** | none | Quests you log by hand (panel buttons, button entities, NFC tags, Assist, the `life_rpg.log` action), for numbers your phone can't share. |
| **Allow corrections** | none | Lets you set today's real count for these quests (panel, `life_rpg.correct`, Assist). Off by default so nobody can just type a win. |

[Phones and Sensors](Phones-and-Sensors.md) says which sensors to pick on Android and iPhone.

## Bounties

| Option | Default | What it does |
|---|---|---|
| **Daily side quests** | 5 | How many small healthy tasks appear each morning, 0 to 10 (0 turns them off). |
| **Kids mode** | off | A parent (any Home Assistant admin) posts chores with XP, gold or a chest, and approves them when the child marks them done. |

## Goddess

| Option | Default | What it does |
|---|---|---|
| **Goddess name** | Lune | Her name everywhere: panel, titles, blessings, notifications, paintings, conversations and Assist. |
| **Goddess personality** | the goddess | "Keep the model's own personality" lets your own assistant's model sound like itself, with only the game's role added. |
| **Talk through this conversation agent** | none | Optional. Your own assistant answers as her, in its own voice, with the game's facts passed along. |

## Working hours and emergencies

| Option | Default | What it does |
|---|---|---|
| **Emergency penalties** | on | Off: emergencies never cost anything. |
| **Work days**, **Work starts**, **Work ends** | Mon to Fri, 09:00 to 17:00 | While you're at work, failing or declining an emergency costs nothing. An end before the start is a night shift. |
| **At work when this is on** | none | A schedule, work calendar, binary sensor or input boolean that decides instead of the days and hours. |

## Art and AI

| Option | Default | What it does |
|---|---|---|
| **Art style** | painted | Pixel art needs nothing else. Painted uses your ComfyUI, with pixel art as the stand-in. |
| **Body** | androgynous | How your adventurer is drawn in portraits. |
| **ComfyUI address** | none | Your ComfyUI, for example `http://192.168.1.20:8188`. Home Assistant must be able to reach it. |
| **Model type** and **Checkpoint** | SDXL | Which kind of model and which file. [Paintings and ComfyUI](Paintings-and-ComfyUI.md) explains each. |
| **Paint** | everything | What gets painted (portrait, items, guardians, characters); the rest stays pixel art. |
| **Painting speed** | balanced | Quality, balanced or fast. |
| **My model is a fast variant** | off | For Lightning, Turbo, Hyper or Schnell models: few steps, low guidance. |
| **Image-edit model** | none | Optional, for characters whose face stays the same in every picture. |
| **AI Task entity** | Home Assistant's default | Where the game's words come from. |
| **LLM features** | all | Talking to the goddess, written flavour, and haggling with the merchant. |

[The Goddess and Your LLM](The-Goddess-and-Your-LLM.md) covers the words, and [Privacy](Privacy.md) what each of
these sends where.
