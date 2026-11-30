"""Diagnostics download for one adventurer (Settings → Devices & services → Life RPG → ⋮ → Download diagnostics).

It holds what a bug report needs: the adventurer's options, the game view the panel draws from, and the art
studio's state. Anything private is redacted first: the ComfyUI address (it can carry a user name and password),
the linked Home Assistant user, and conversations with the goddess and the merchant.
"""

from typing import Any

from homeassistant.components.diagnostics import async_redact_data
from homeassistant.core import HomeAssistant

from . import LifeRPGConfigEntry
from .art import STUDIO
from .const import CONF_COMFY_URL, CONF_USER

# Keys redacted wherever they appear: credentials and addresses, the user account, and private chats
TO_REDACT = {CONF_COMFY_URL, CONF_USER, "url", "lune_chat", "chat"}


async def async_get_config_entry_diagnostics(hass: HomeAssistant, entry: LifeRPGConfigEntry) -> dict[str, Any]:
    """The adventurer's options, game view and painter state, with private values redacted."""
    coordinator = entry.runtime_data
    studio = hass.data.get(STUDIO)
    return async_redact_data(
        {
            "entry": {"title": entry.title, "data": dict(entry.data), "options": dict(entry.options)},
            "view": coordinator.data,
            "studio": dict(studio.status) if studio else None,
        },
        TO_REDACT,
    )
