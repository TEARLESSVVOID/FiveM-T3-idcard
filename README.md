<div align="center">

# T3 ID Card

**A realistic, standalone California-style ID & driver license card resource for FiveM.**

No framework. No dependencies. Drop it in, start it, and hand out IDs.

[![FiveM](https://img.shields.io/badge/FiveM-Resource-FF6B00?style=for-the-badge&labelColor=1B1D21)](https://fivem.net)
[![Lua](https://img.shields.io/badge/Lua-Scripting-2C2D72?style=for-the-badge&labelColor=1B1D21)](https://www.lua.org)
[![Version](https://img.shields.io/badge/Version-2.0.0-4FB477?style=for-the-badge&labelColor=1B1D21)](#)
[![License](https://img.shields.io/badge/License-MIT-9B7BF0?style=for-the-badge&labelColor=1B1D21)](LICENSE)

</div>

---

## Overview

T3 ID Card is a self-contained identity card resource with a realistic California driver license / identification card layout. Each player keeps a personal identity stored in resource KVP, edits it through a guided flow, and can present their card to nearby players with a single command. The card renders in the bottom-right corner of the viewer's screen with a live transparent mugshot captured from the presenter's ped.

## Highlights

- **Two card variants** — `DRIVER LICENSE` and `IDENTIFICATION CARD`, switchable per player or forced per command.
- **Realistic layout** — California 2010-style card background, class/end/rstr fields, height, weight, hair, eyes, issue/expiry dates and a 16-character document discriminator (`DD`).
- **Automatic mugshot** — the viewer's client captures a transparent headshot from the presenter's ped; a silhouette is used as fallback if capture fails.
- **Curated address picker** — 52 San Diego-area neighborhoods with 442 real streets and ZIP codes, searchable by street, area or ZIP. No manual typing needed.
- **Guided editor** — `/setidcard` walks through every field with on-screen keyboard input and a visual address picker.
- **Nearby sharing** — cards are only sent to players within range and in the same routing bucket. The card stays in the bottom-right corner with no mouse focus and no auto-close; press **Delete** to dismiss it.
- **Persistent identities** — stored per license identifier in resource KVP, with validation on every field.
- **Optional ox_inventory support** — use an `id_card` or `driver_license` item from your inventory to present the matching card; the item is not consumed.
- **Zero dependencies** — no ESX, QBCore, ox_lib or database required. ox_inventory is optional.

## Commands

| Command | Description |
| --- | --- |
| `/idcard show` | Show your card using your saved card type |
| `/idcard set` | Open the guided editor (same as `/setidcard`) |
| `/idcard set <first> <last> <MM/DD/YYYY>` | Quick-set name and date of birth |
| `/idcard type dl\|id` | Switch between `DRIVER LICENSE` and `IDENTIFICATION CARD` |
| `/idcard reset` | Reset your identity to the defaults |
| `/idcard help` | Show usage help |
| `/setidcard` | Open the guided editor |
| `/setidcard <first> <last> <MM/DD/YYYY>` | Quick-set name and date of birth |
| `/giveid` | Present your `IDENTIFICATION CARD` to nearby players |
| `/givelicense` | Present your `DRIVER LICENSE` to nearby players |

All commands are registered with chat suggestions.

## Installation

1. Drop the `T3-idcard` folder into your server's `resources` directory.
2. Add the following line to your `server.cfg`:

```cfg
ensure T3-idcard
```

3. Restart your server — that's it.

## OX Inventory Support

T3 ID Card works standalone with commands, and can additionally be used as ox_inventory items. Using the item in the inventory presents your card to nearby players (and closes the inventory); the item is never consumed.

1. Copy the two item definitions from `ox_items.lua` into the `return { ... }` table in `ox_inventory/data/items.lua` (do not add a second `return`).
2. Copy `ox_images/id_card.png` and `ox_images/driver_license.png` into `ox_inventory/web/images/`.
3. Restart `ox_inventory` and `T3-idcard`.

| Item | Presents | Card type |
| --- | --- | --- |
| `id_card` | `IDENTIFICATION CARD` | `id` |
| `driver_license` | `DRIVER LICENSE` | `dl` |

The item names can be changed in `config.lua` under `oxItems` (keep them in sync with `ox_inventory/data/items.lua`). Both items call the `T3-idcard.use` client export, which triggers the same presentation flow as `/giveid` and `/givelicense`.

## Editor Flow

Running `/setidcard` (or `/idcard set`) opens a step-by-step flow:

1. Full name (first + last)
2. Date of birth (`MM/DD/YYYY`)
3. Sex (`M` / `F`)
4. Height and weight
5. Hair and eye color
6. **Home address** — visual picker with area list, live search and confirmation
7. ID number (1 letter + 7 digits, e.g. `I1234568`)
8. Expiration date (defaults to today + 5 years)

## Configuration

All options live in `config.lua`:

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `command` | `string` | `idcard` | Main command name |
| `setCommand` | `string` | `setidcard` | Editor command name |
| `giveIdCommand` | `string` | `giveid` | Present ID card command name |
| `giveLicenseCommand` | `string` | `givelicense` | Present driver license command name |
| `showNearbyDistance` | `number` | `5.0` | Max distance (meters) for nearby viewers |
| `showToSelf` | `boolean` | `true` | Also show the card to the presenter |
| `closeControl` | `number` | `178` | Control index that closes the card (`178` = Delete key); the card stays visible until pressed |
| `cooldown` | `number` | `1000` | Cooldown between presentations in ms |
| `expYears` | `number` | `5` | Default validity period in years |
| `defaultCardType` | `string` | `dl` | Default card type (`dl` or `id`) |
| `oxItems` | `table` | `{ id = 'id_card', dl = 'driver_license' }` | ox_inventory item names for the ID card and driver license |
| `defaults` | `table` | — | Fallback identity values before the player edits them |

## Address Library

`addresses.lua` contains `T3Addresses`, a curated list of real San Diego, CA area addresses grouped by neighborhood and ZIP code, covering Downtown, Gaslamp Quarter, Little Italy, Bankers Hill, Hillcrest, North Park, South Park, Barrio Logan, City Heights, Normal Heights, Mission Valley, Pacific Beach, Ocean Beach, Point Loma, La Jolla, Clairemont, Mira Mesa, Rancho Peñasquitos, Carmel Valley, Scripps Ranch, Rancho Bernardo, 4S Ranch, Linda Vista, Encanto, San Ysidro, Otay Mesa, Coronado, Chula Vista, La Mesa, El Cajon, Santee, Poway, Del Mar, Solana Beach, Encinitas, Carlsbad, Oceanside and Escondido.

`T3AddressIndex` and `T3AddressGroups` are generated automatically at load time and shared between client and server. The server re-validates the selected `addressId` before saving.

## Project Structure

```text
T3-idcard/
├── fxmanifest.lua          # Resource manifest
├── config.lua              # Commands, distances, timings, ox items & defaults
├── addresses.lua           # San Diego, CA address library
├── ox_items.lua            # ox_inventory item definitions (copy into ox_inventory)
├── ox_images/              # ox_inventory item icons
│   ├── id_card.png
│   └── driver_license.png
├── client/
│   └── main.lua            # Commands, editor flow, NUI bridge & mugshot capture
├── server/
│   └── main.lua            # Identity storage, validation & nearby presentation
└── ui/
    ├── index.html          # NUI entry point
    ├── script.js           # Card renderer & address picker
    ├── style.css           # Card layout & picker styles
    └── img/
        └── id_background.jpeg  # California card background
```

## License

Released under the [MIT License](LICENSE). Use it freely in personal and commercial projects.
