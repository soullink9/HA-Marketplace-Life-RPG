# Troubleshooting

## Debug logging

**Settings → Devices & services → Life RPG → ⋮ → Enable debug logging**, do what goes wrong, then **⋮ → Disable
debug logging**: Home Assistant downloads the log. **Settings → System → Logs**, searched for `life_rpg`, shows
warnings and errors without debug logging.

For a bug report, also attach the adventurer's diagnostics: **Settings → Devices & services → Life RPG**, then
**⋮ → Download diagnostics** on the adventurer. It holds the adventurer's settings, the game state and the
painter's status, with the ComfyUI address, the linked user and your chats redacted.

## Common questions

**A quest stays at 0%.** The sensor isn't reporting today's value, or reports it in a unit the game doesn't know.
[Phones and Sensors](Phones-and-Sensors.md) covers each phone, and logging a quest by hand instead.

**The panel says Life RPG has been updated.** A screen that was open during an update still runs the old panel.
Press **Reload**.

**There's no System entry in the sidebar.** The panel appears once Life RPG is installed and Home Assistant has
restarted after an update. Each user sees it; only the adventurer's own user (or an admin) can act for them.

**Paintings stay pixel art.** Check **Configure → Art and AI**: Art style is Painted, the ComfyUI address is one
Home Assistant can reach, and a model is picked. The Gallery tab shows why the last painting failed.
[Paintings and ComfyUI](Paintings-and-ComfyUI.md) has the details.

**The goddess doesn't answer, or her words are missing.** Words need an AI Task entity and the LLM features
turned on (**Configure → Art and AI**). [The Goddess and Your LLM](The-Goddess-and-Your-LLM.md) explains each.

**I renamed the achievements entity and my automation stopped.** Pick the entity again in the automation; the
entity itself (and its history) is kept when you rename it.

## Known issues

- Voice satellites have no Home Assistant user, so by voice anyone can log a quest for any adventurer by name.
- The tests stand in for Home Assistant rather than running a real one, so try a new release on your own
  installation too ([Development](Development.md)).
