# Entities

Every entity and event the integration creates. Each adventurer is one device (**Settings → Devices & services →
Life RPG**), and its entity IDs start with the adventurer's name: the examples below are for an adventurer named
"User". Values come from the game; [How the Game Works](How-the-Game-Works.md) explains how each is worked out.

## Sensors

`sensor.user_level`, `_level_progress`, `_xp`, `_xp_today`, `_streak`, `_rank`, `_job`, `_title`, `_race`, `_labyrinth` (guardian HP left, %), `_daily_choice`, `_gold` (with your bag and the merchant's mood as attributes), `_chests`, `_emergency_quest`, `_devotion`, one attribute sensor per quest (`_stamina` … with its skill as attributes) and one quest sensor per quest (`_stamina_quest` …). `sensor.user_devotion` carries the goddess's `morning_message` once it's written each day, handy for a daily briefing.

## Buttons

`button.user_log_a_glass_of_water` and `button.user_log_a_flight_of_stairs` add a glass of water (250 mL or 8 fl oz) or a flight of stairs
to today's quest. They exist only for quests you log in Home Assistant ([Settings](Settings.md)).

## Events

`event.user_achievements` fires every event:
- `level_up`, `rank_up`, `attribute_up`, `skill_up`
- `quest_complete`, `day_cleared`, `perfect_day`, `streak_milestone`, `personal_record`, `reading_held`
- `job_change`, `job_level`, `race_evolved`
- `title_earned`, `badge_earned`, `hidden_quest`
- `emergency_quest`, `emergency_cleared`, `emergency_failed`, `emergency_declined` (with `fine`, `excused` and, for failures, `why`: work, late or off)
- `penalty_quest`, `penalty_cleared`, `streak_broken`, `shield_earned`, `shield_used`
- `guardian_appeared`, `guardian_defeated`, `guardian_returned` (a guardian that survived its week holds the floor: with `attempt` and the `fine` paid)
- `choice_offered`, `choice_won`, `choice_lost`
- `bounty_claimed`, `bounty_done`
- `chest_dropped`, `devotion_up`, `bargain_struck`, `market_restocked`, `goddess_gift`

Events that pay gold carry a `gold` attribute.
