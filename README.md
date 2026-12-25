# Song of Distress

[Русская версия](README_RU.md)

Song of Distress is an iconic cyberdeck mod for **Cyberpunk 2077: Phantom Liberty**. Built on a **Militech Canto Mk.6** core, it runs **Nythera** firmware and installs in the Operating System slot as a separate item.

<img src="icon.png" width="420" alt="The Nythera cyberdeck in a black case with red lighting" />

**Status:** PC prototype for Cyberpunk 2077 **2.31**. In-game testing is ongoing.

## Current build

| Feature | Value |
| --- | --- |
| Cyberdeck tier | 5++ |
| Base RAM | 20 |
| Quickhack slots | 10 free slots plus the built-in `Blackwall Gateway` |
| Overclock | Requires the standard Overclock perk. +300% quickhack upload speed; the Low RAM bonus is disabled while Overclock is active |
| Cyberware RAM | Doubles permanent positive bonuses to maximum RAM from equipped implants |
| Low RAM | +270% quickhack upload speed when an upload starts below 25% of maximum RAM (does not apply during Overclock) |
| Blackwall Gateway | Costs a fixed 12 RAM for every target, including bosses and Chimera. A fatal hit refunds 90% of the RAM spent on that upload, rounded down |
| Double Script | 25% chance after a manually uploaded quickhack to apply a random compatible script installed in the deck to the same target. The extra script is free. No cooldown. |
| Blackwall Contagion | After each Gateway kill, jumps to the nearest eligible enemy within 100 m of the last victim. Each jump costs 6 RAM and deducts 6 × jump number HP (6, 12, 18…) from V. Each completed jump multiplies the next upload’s speed by 1.25, stacking within the chain and with the low-RAM bonus. The 55-second cooldown starts when the chain ends; a new chain cannot start while one is active or cooling down. |
| Emergency Blackwall | An enemy hit that takes V from at least 25% health to below 25% instantly applies Blackwall Gateway to the attacker for free. Cooldown is 55 seconds. |
| Emergency Memory Wipe | When an eligible enemy's detection rises above 50%, instantly applies Tier 4 Memory Wipe to that enemy for free. Cooldown is 35 seconds and starts on a successful cast. |
| Dead Man's Switch | After Second Heart revives V, triggers Kerenzikov if it is installed and off cooldown, then sends a free Blackwall Gateway wave at hostile enemies fighting V within 150 m. The wave always fires. Cooldown is 150 seconds and starts when the chain begins. |
| Presentation | Custom inventory icon and the subtitle label `Nythera «Song of Distress»` |

The RAM bonus applies while the deck is equipped. For example, a Tier 5++ Ex-Disk grants **+12 RAM** instead of **+6**. The deck's own 20 RAM, perks, penalties, and temporary effects follow normal game rules.

Each paid Blackwall Gateway cast or jump uses its own RAM cost for the refund: 12 for the initial cast and 6 per Contagion jump. Overclock health costs are excluded. Contagion stops if there is no eligible target or the next jump costs more RAM than is available, even during Overclock.

Blackwall Gateway is excluded from Double Script. An extra script is not marked as manually uploaded and cannot trigger Double Script again.

## Installation

You need **Cyberpunk 2077 2.31**, **Phantom Liberty**, and versions of [RED4ext](https://github.com/WopsS/RED4ext/releases), [TweakXL](https://github.com/psiberx/cp2077-tweak-xl/releases), [ArchiveXL](https://github.com/psiberx/cp2077-archive-xl/releases), and [redscript](https://github.com/jac3km4/redscript/releases) that support 2.31. Viktor Vektor sells the deck through the normal ripperdoc interface. [Cyber Engine Tweaks (CET)](https://github.com/maximegmd/CyberEngineTweaks/releases) can also grant it through the console.

1. Close the game.
2. Copy the `archive` and `r6` folders into the game directory and merge them with the existing folders.
3. Start the game, load a save, and buy **Song of Distress** from Viktor Vektor. Alternatively, use the CET console:

   ```lua
   Game.AddToInventory("Items.SongOfDistress", 1)
   ```

4. Visit a ripperdoc and install **Song of Distress** in the Operating System slot.

## Source files

- [TweakXL records](r6/tweaks/SongOfDistress) define the deck and its attachment slots.
- [redscript files](r6/scripts/SongOfDistress) handle slots, RAM, and subtitles.
- [WolvenKit assets](assets/wolvenkit) contain the icons, atlas, and localization. The packed archive is in [archive/pc/mod](archive/pc/mod).

WolvenKit is used to edit and build these assets. The packed archive is ready to install.

## Specification

[English](docs/SPECS.md) · [Русский](docs/SPECS_RU.md) · [O‘zbekcha](docs/SPECS_UZ.md)

[Development context](docs/CONTEXT.md) records the latest build and open playtests.

## License

[MIT](LICENSE)
