# Song of Distress development context

The mod targets Cyberpunk 2077 2.31 on PC with Phantom Liberty. Its item record is `Items.SongOfDistress`. The current build is a prototype awaiting gameplay checks before publication on Nexus Mods. See the [English specification](SPECS.md), [Russian specification](SPECS_RU.md), and [Uzbek specification](SPECS_UZ.md) for gameplay values.

## Current build

- The deck provides 20 base RAM before bonuses. Overclock adds +300% upload speed; the Low RAM bonus (+270% below 25% RAM) is disabled while Overclock is active.
- Double Script has a 25% chance and no cooldown. The extra script is not marked as manually uploaded, and Codeware logging reports rolls and the selected script when Codeware is installed.
- Emergency Blackwall instantly applies a free `Blackwall Gateway` to an eligible attacker when V drops below 25% HP; cooldown is 55 seconds. Emergency Memory Wipe cooldown is 35 seconds.
- The initial `Blackwall Gateway` cast costs a fixed 12 RAM on every target, including bosses and Chimera; level-based cost scaling is ignored. Blackwall Contagion searches for the nearest eligible enemy within 100 m of the last victim. A jump costs 6 RAM and deducts 6 × jump number HP (6, 12, 18…) from V; a fatal jump refunds 5 RAM. The chain continues after each confirmed kill while an eligible target and enough RAM are available. Each confirmed jump kill multiplies the next jump’s upload speed by 1.25. The multiplier stacks within the chain and with the +270% upload bonus below 25% of maximum RAM when not in Overclock. The 55-second cooldown starts when the chain ends; an active chain blocks new chains, and a failed first jump does not start the cooldown or deduct HP. Codeware logs report Gateway completions, confirmed kills, and jump outcomes when Codeware is installed.
- Dead Man’s Switch triggers after Second Heart revives V. It applies Kerenzikov when it is installed and off cooldown, then always sends a free `Blackwall Gateway` wave against hostile enemies fighting V within 150 m. The 150-second cooldown starts when the chain begins. Dead Man’s Switch still requires in-game verification.
- `f180806` fixes the packed resource paths and restores the 1080p icon texture. The archive includes both `en-us` and `ru-ru` descriptions, the atlas, and both icon textures under `song_of_distress/`. ArchiveXL resolves the localized item description through `SongOfDistress_Description`. Rebuild the archive in WolvenKit after localization changes.

## Files to start with

- [Deck records](../r6/tweaks/SongOfDistress/Deck.yaml) define the item and its base RAM. Other records in that folder define slots and cooldowns.
- [WolvenKit sources](../assets/wolvenkit) contain the description text, textures, and atlas. Pack from the directory above `song_of_distress` so the archive preserves the resource paths in the [ArchiveXL configuration](../archive/pc/mod/SongOfDistress.archive.xl).

## Validation and release

- Viktor Vektor sells the deck via his normal cyberware stock using the inherited vendor pricing. The vendor script also populates already visited shops. Verify appearance, price, and purchase in game.
- The user confirmed the original 2× RAM bonus from qualifying implants in game.
- The OS absorption experiment was withdrawn after repeated save-load crashes. The previously failing autosave loaded with the absorption hooks and active deck override disabled.
- Gameplay checks still open include the updated tooltip and icon. Dead Man’s Switch still needs a recorded in-game check of the Second Heart → optional Kerenzikov → Gateway sequence, the 150 m radius, and the 150 s cooldown.
- The separate bonus to cyberware capacity listed in the specifications is a planned balance change. The current build has no custom capacity bonus for Song of Distress.
