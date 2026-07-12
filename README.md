# RogueSpam (3.3.5)

**RogueSpam ported to WotLK 3.3.5a** — filters out the error-frame spam produced by
mashing abilities in combat: *"Not enough energy"*, *"Ability is not ready yet."*,
*"You must be behind your target."* and friends. Important errors still show;
only the mash-noise is silenced.

This is a from-scratch rewrite for the 3.3.5 client of **Allara's RogueSpam**,
the classic vanilla (1.12) addon. It reproduces the original's behavior and
approach — filtering against the client's own GlobalStrings so it works on any
locale, with a user-extensible phrase list — on the WotLK API.

Written for and tested on [Ascension WoW](https://ascension.gg) (Conquest of
Azeroth), which is why the default filters also cover rage / focus / runic power
errors for its custom classes. It works on any 3.3.5a client — delete the
`add()` lines you don't want in `RogueSpam.lua` to narrow the defaults.

## Install

Copy the `RogueSpam` folder into your client's `Interface/AddOns/` directory
and restart the client.

## Commands

| Command | Effect |
|---|---|
| `/rs` (or `/roguespam`) | Toggle filtering on/off |
| `/rs add <phrase>` | Filter any error containing `<phrase>` (case-insensitive substring) |
| `/rs remove <phrase>` | Stop filtering that phrase (`del` also works) |
| `/rs list` | Show your custom phrases |

Custom phrases are matched case-insensitively as substrings, so
`/rs add not yet recharged` catches the whole error line — handy for private
servers with custom ability errors where you don't know the exact wording.
Settings persist per account in `RogueSpamDB`.

## Default filters

- **Cooldowns** — ability / spell / item not ready, another action in progress
- **Resources** — not enough energy / rage / focus / runic power, requires combo points
- **Positioning** — out of range, too far away, wrong facing, in front of / behind target

## Acknowledgements

- **Allara** — author of the original RogueSpam for vanilla WoW (1.12), the
  concept, the GlobalStrings filtering technique, and the `/rs` command this
  port inherits.
- [WoWruRU-ClassicAddons/RogueSpam](https://github.com/WoWruRU-ClassicAddons/RogueSpam) —
  surviving mirror of the original source, consulted for attribution and the
  original filter list.
- [Legacy-WoW](https://legacy-wow.com/vanilla-addons/roguespam/) — still hosting
  the original 1.12 download.

## License

MIT for this rewrite (see `LICENSE`). The original RogueSpam remains the work
of Allara.
