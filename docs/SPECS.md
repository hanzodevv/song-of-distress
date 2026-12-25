# Song of Distress — Characteristic Specification

- **In-game name:** `Song of Distress`
- **Firmware header (lore):** `Nythera`
- **Slot:** Operating System (OS)
- **Cyberdeck core:** `Militech Canto Mk.6`
- **Status:** implemented features and planned balance changes

## Base Parameters

| Parameter | Value | Note |
| --- | --- | --- |
| Overclock | Yes | Inherited from the core; `+300%` upload speed, Low RAM bonus disabled while active |
| Base RAM | 20 | Excludes implants and perks |
| Script slots | 10 | Excludes the built-in script |
| Built-in script | `Blackwall Gateway` | Blackwall AI |
| Blackwall Gateway cost | `12 RAM` | Fixed for all targets, including bosses and Chimera; level-based cost scaling is ignored |
| RAM scaling from implants | `×2` | Doubles qualifying permanent RAM bonuses from non-OS implants |
| Bonus to implant limit | `×2` of top-tier Berserk / Sandevistan | Planned balance change |

## Passives and Cooldowns

| Mechanism | Trigger Condition | Effect | CD |
| --- | --- | --- | --- |
| Low RAM | Current RAM below `25%` of maximum | Script send speed `+270%` (does not apply during Overclock) | None (threshold-based) |
| Blackwall RAM Return | Enemy killed by `Blackwall Gateway` | Returns `90%` of the RAM spent on the cast | None |
| Double Script | Casting a regular script (not `Blackwall Gateway`) | `25%` chance to send a random installed script (except `Blackwall Gateway`); the proc does not trigger another proc | None |
| Emergency Blackwall | An eligible attacker drops V's HP from at least `25%` to below `25%` | Instant free `Blackwall Gateway` on the attacker | `55 s` |
| `Blackwall Contagion` | Kill via `Blackwall Gateway` | After each Gateway kill, jumps to the nearest eligible enemy within `100 m` of the last victim for `6 RAM` and deducts `6 × jump number` HP (6, 12, 18…) from V. Each completed jump multiplies the next upload’s speed by `1.25`, stacking within the chain and with the low-RAM bonus. The cooldown starts when the chain ends; an active chain blocks new chains. | `55 s` |
| Emergency "Memory Wipe" | V's detection exceeds 50% | Auto-casts "Memory Wipe" on exactly `1` detecting enemy | `35 s` |
| `Dead Man's Switch` | V dies → revived by "Second Heart" | `0.4–0.6 s` delay → Kerenzikov effect (when installed and off cooldown) → free `Blackwall Gateway` wave across `150 m` hitting enemies attacking V | `150 s` |

## Hard Requirements for `Dead Man's Switch`

1. "Second Heart" revives V (the resurrection state).
2. The passive itself is not on cooldown.
3. Kerenzikov is optional: if it is installed and off cooldown, it triggers as an additional effect; otherwise only the `Blackwall Gateway` wave fires.
4. The `150 s` cooldown is consumed at the start of the chain, before the `Blackwall Gateway` wave.
5. Targets are only hostile NPCs fighting V within a `150 m` radius (no civilians or random passersby).

## Edge Cases for the Code

- **Rounding of `90%`:** compute `Floor(spentRam * 0.9)` from a snapshot of the actual spend.
- **Stopping `Blackwall Contagion`:** interrupt the chain on insufficient RAM instead of pushing the resource into a negative value.
- **`Blackwall Contagion` cooldown:** start the `55 s` cooldown only when the chain ends; a failed first jump (no eligible target or insufficient RAM) must not start it.
- **`Blackwall Contagion` HP cost:** on each successful jump, deduct `6 × jump number` HP (6, 12, 18…) from V; a failed jump (no eligible target or insufficient RAM) must not deduct HP or RAM.
- **Fixed Gateway cost:** the initial `Blackwall Gateway` cast costs `12 RAM` on every target, including bosses and Chimera; Contagion jumps keep their separate `6 RAM` cost.
- **Slots for the random script:** read programs installed in Song of Distress. Exclude `Blackwall Gateway` before rolling.
- **Kerenzikov without a dash:** apply the time-slow effect forcibly and trigger the implant's regular cooldown separately.
- **Cooldown timers:** bind them to game time so that save/load does not reset the recharge.
