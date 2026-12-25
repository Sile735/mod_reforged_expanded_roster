# Expanded Roster

A **Battle Brothers** mod (made for **[Reforged](https://github.com/Battle-Modders/mod-reforged)**) that lets your company grow beyond 20 brothers.

<img width="2004" height="1536" alt="image" src="https://github.com/user-attachments/assets/454e7551-21c4-4a96-8cd6-8a3d0bea7724" />

---

## Features

- **Roster size: 30 brothers** (vanilla: 20)
- **Second row of reserve slots** on the character screen: 18 battle formation slots + **18 reserve slots** (vanilla: 9 reserves)
- The **number of brothers in battle is unchanged** – the extra brothers wait in reserve
- Redrawn character screen background with room for the extra row
- Does **not** change the limits of origins that have their own, such as Lone Wolf, Peasant Militia or Men at Arms

### Vanilla Roster option

In **Mod Options → Expanded Roster** you can tick **Vanilla Roster** to play with the base game limits again:

- **20 brothers** at most, with **no more than 9 in reserve**
- Both reserve rows stay open, so you can still sort your 9 reserves across all 18 slots
- Origins with their own limit keep it
- The option can only be turned on while your company already fits these limits – otherwise the checkbox is grayed out and its tooltip tells you why
- Turning it off is always possible

---

## Requirements

- Modern Hooks
- Modding Standards and Utilities (MSU)
- Made for Reforged (loads after it if present)

**Not compatible with:** Smart Loot (`mod_smartLoot`)

## Installation

Download the zip from the latest [release](../../releases) and put it (unextracted) into the game's `data` folder.
The mod is **safe to add to or remove from an existing savegame**.

---

## Changelog

**0.3.1**
- Origins with their own roster limit (Lone Wolf, Peasant Militia, Men at Arms ...) keep it: before, it became 30 (or 20 with Vanilla Roster) as soon as a follower was hired or an ambition or oath changed. Saves that went over the origin's limit keep everyone, but cannot hire until they are back under it

**0.3.0**
- New mod option **Vanilla Roster**: 20 brothers with at most 9 in reserve, both reserve rows still usable for sorting
- The option is grayed out while your company has too many brothers or too many in reserve
- A save that breaks the limits turns the option off when loaded

**0.2.0**
- New, cleaner character screen background (thanks to the community member who redrew it) and matching position of the stats panel
- Fixed: the roster size was also written onto the class itself every time a campaign was reset
- In-game update notifications via MSU
- Code cleanup and comments

**0.1.0**
- Roster size 30, second reserve row, expanded character screen
