# UnderWhater Build

A server plugin for **Rust** (the Facepunch survival game) by FreeFlite. Players build **watertight underwater bases** with the normal building system: rooms that are pumped dry, airlocks, moon pools, submarine docks behind big garage doors, air that has to be made, and the dangers that come with it: leaks, floods, bad air and hydrogen.

It all runs on the server. Players use the normal game with no mods: everything they see is something the game already has.

For **Oxide** (OxideMod, formerly uMod) and **Carbon** servers. Version 1.0.1.

## What it does

**Rooms and water**
- Any sealed room below the waves can be pumped dry with Base Pumps, on an outside wall or hosed to a vent outside. A room with a hole in it floods; a sealed room of the base next to it stays dry. Shut the hole and it pumps out again.
- **Airlocks** (a room with an **Airlock Sign** in it, a door to the sea and one inside, and no window) fill and drain as you go through. **Moon pools** (any opening in a floor, with water below) let you swim straight up into a dry base.
- Any other door to the sea asks first: open it twice and that room floods.
- **Sub docks:** a storey under a moon pool can have a door to the sea. Open it and the water comes up to the opening and no further. Shut it, with a switch if you like, and the pumps clear it, so the sub settles on the floor.
- **Double-Wide and Big Garage Doors** (6 m by 3 m, and 6 m by 6 m) for submarines, built from ordinary wall frames. They stack, walls, floors and roofs build on top of them, and a picked-up one keeps its name.
- Everything that faces the sea **leaks** by its material, from twig to high quality metal, and the pumps have to keep up. A **Pump Board** shows whether they do.
- A door into a flooded room asks twice before it lets the water through.

**Air**
- Every sealed space has its own air. **Oxygen Generators** make fresh air; people, flames and engines use it. The size of a space only decides how much stale air there is to push out. Opening a door mixes the air of both sides.
- Bad air slows players, then hurts, then kills. CO2 builds up, and generators make hydrogen, which explodes at the first flame unless it's vented to the sea.
- An engine's exhaust fills its room with CO2 unless it's piped outside, or an oxygen generator with all three upgrades scrubs it.
- **Floating Air Pumps** on the surface send air down a hose. **Air Supply Boards** and the **Underwater Base Monitor** show how it stands.
- Dive tanks and fins go on by themselves under water, and tanks fill next to a running generator.

**Submarines**
- Subs float in moon pools and settle when a dock is pumped out.
- Extra air tanks, and a **Submarine Air Panel** to move air between a base and a sub.

**Raids and the rest**
- C4, rockets and blades work as in Rust; a breach floods only the room it opens. Wires and hoses break with the wall they run through.
- Switches, buttons, timers and pressure pads that work a door only obey players authorized on the tool cupboard.
- Works alongside **Auto Doors**: an underwater garage door stays open.
- **Bases rest while nobody is near** and catch up when someone comes back. Logged-off players drown in a flooded room and suffocate when the air runs out.

## Installing

1. Put `plugins/UnderWhaterBuild.cs` in your server's `oxide/plugins` folder (or `carbon/plugins`).
2. It loads by itself. It writes its settings to `oxide/config/UnderWhaterBuild.json`, its texts to `oxide/lang/en/UnderWhaterBuild.json` and what it keeps to `oxide/data/UnderWhaterBuild/`. On Carbon these are `carbon/configs`, `carbon/lang` and `carbon/data`.

No other plugins are needed. If **Auto Doors** is installed, it works alongside it: an underwater garage door stays open.

## For players

- `/uwb` or `/underwater` opens the guide: how airlocks, moon pools, pumps and air work, with pictures.
- The **UNDERWATER GEAR** button on the crafting screen (or `/uwb.gear`) lists the gear with prices, and crafts it in the game's own queue:

| Gear | Made from | What it's for |
|---|---|---|
| Oxygen Generator | 300 metal fragments, 100 wood, 20 cloth | 9 cubes of fresh air a minute; up to 36 upgraded, and scrubs an engine's exhaust when fully upgraded |
| Floating Air Pump | 500 metal fragments, 50 cloth | Floats above the base, burns low grade, sends air down a hose |
| Base Pump | 150 metal fragments | Pumps out 9 cubes of water a minute; up to 36 upgraded |
| Base Fuel Generator | 2 gears, 5 high quality metal, 100 metal fragments | 40 power, with an exhaust outlet |
| Base Vent | 75 metal fragments | Through a wall: vents hydrogen or exhaust, or lets air in |
| Vent Combiner, Vent Splitter | 50 metal fragments each | Join or split air hoses |
| Submarine Air Panel | 50 wood, 75 metal fragments | Moves air between a base and a sub |
| Pump Board, Air Supply Board | 50 wood, 75 metal fragments each | Show the pumps and the air |
| Airlock Sign | 50 wood, 25 metal fragments | Makes the room it's in an airlock |
| Underwater Base Monitor | 200 wood, 200 metal fragments, 10 high quality metal | Air, hydrogen, CO2 and water for its room |
| Double-Wide Garage Door | 2 garage doors | Goes in two empty wall frames side by side |
| Big Garage Door | 4 garage doors | Goes in four empty wall frames, two over two |

- Pumps, generators and floating air pumps are upgraded by opening them.
- `/uwb.fins` switches the automatic fins off or on, if the server allows it.

## Settings

In `oxide/config/UnderWhaterBuild.json`, in sections:

| Section | What's in it | Normal |
|---|---|---|
| Underwater Gear | what each piece costs, by item short name, and how many seconds crafting it takes | as in the table above |
| Players with one of these permissions craft and upgrade instantly | permissions of other plugins | `instantcraft.use` |
| Upgrades | how long each level takes, and what each level of every upgrade costs, for pumps, oxygen generators and floating air pumps | 3, 5 and 10 seconds |
| Water and air | cubes a minute a pump, oxygen generator or floating air pump moves, basic and then with each capacity upgrade | 9, 12, 18 |
| | leaks: cubes of water a minute through every piece that faces the sea | twig 2, wood 1, stone 0.5, sheet metal 0.25, high quality metal 0 |
| | air that goes stale by itself, a minute for every cube of base | 0.1 |
| | players who are logged off suffocate when the air in their base has run out | on |
| Bases | bases rest while no player is within this many metres (0: never) | 150 |
| | wires and hoses break with the wall or floor they run through; floating air pumps and submarines with extra tanks can be destroyed | on |
| Doors | switches, buttons, timers and pressure pads that work a door only obey players authorized on the tool cupboard; the two Auto Doors settings | on |
| Diving | fins and a dive tank go on and come off by themselves, shoes make way for fins, players may switch it off for themselves, how close to a base | on, 30 m |
| Guide | mention the guide at someone's first pump; the chat commands that open it | on; `uwb`, `underwater` |
| Permissions | everyone may craft and upgrade Underwater Gear | on |
| Design of our windows | a template in `data/UnderWhaterBuild/Designs.json` | Deep sea |

Anything missing from the file gets its normal value. A number out of range is brought back into it. A price that names an item the game doesn't have goes back to normal, so nothing ever costs nothing by mistake. If the file has a mistake in it, the console says where, everything has its normal value, and the file is left as it is until it's fixed. The item descriptions follow the cubes a minute.

## Permissions

| Permission | For |
|---|---|
| `underwhaterbuild.admin` | the `uwb.` commands for admins. Admins can use them anyway |
| `underwhaterbuild.craft` | crafting and upgrading Underwater Gear, only needed when the setting "Everyone may craft and upgrade Underwater Gear" is off |

Who owns a base is up to the game: whoever is authorized on its tool cupboard. Only they can upgrade, move and pick up its gear, set its Submarine Air Panel, and change how its doors shut. Everyone in a base breathes and stays dry, with a permission or without.

## Languages

Every text players and admins see is in `oxide/lang/en/UnderWhaterBuild.json`. To translate them, copy that file into another language's folder (`oxide/lang/de/`, `oxide/lang/fr/`...) and change the texts; `{0}`, `{1}` and so on are filled in, and may move about but not go. Each player gets the language their game is set to. The names of the gear stay the same in every language: they're how the plugin knows its items.

The guide's pages are in `oxide/data/UnderWhaterBuild/Guide-en.json`. A `Guide-de.json` next to it, and so on, translates them; `uwb.guide reload` reads them again. The designs of the windows are in `Designs.json` next to it, and can be changed or added to.

## For admins

For admins and players with `underwhaterbuild.admin`. What they answer is in the lang file too.

**Looking into bases** (console)

| Command | What it shows |
|---|---|
| `uwb.rooms` | Every pumped room: water, pumps, leaks, airlock, way in |
| `uwb.air` | Every base's air, CO2 and hydrogen, and what makes and uses it |
| `uwb.roomverify` | Whether every room comes out the same worked out from scratch. Once every 30 seconds at most |
| `uwb.sea` | What sea each player in a base is shown |
| `uwb.wide` | The wide garage doors. `uwb.wide refresh` sends them to everyone again, once every 30 seconds at most |
| `uwb.tanks` | Submarines: their air and their extra tanks |
| `uwb.float` | Floating air pumps |
| `uwb.subpanel` | Submarine Air Panels |
| `uwb.airboards` | Air Supply Boards |
| `uwb.through` | Base Vents and their hoses |
| `uwb.exhaust` | Fuel generators in a base, and their exhaust |
| `uwb.dive` | The automatic diving gear, player by player |

**Changing things** (console)

| Command | What it does |
|---|---|
| `uwb.guide reload` | Reads the guide's text again after you've changed it |
| `uwb.design [name]` | Lists the designs of the windows, or switches to another |
| `uwb.pumpat <x> <y> <z>` | Starts looking after the base at that spot, as a pump would |
| `uwb.roomcheck <x> <y> <z>` | Tests the dry zones of a room nobody pumps yet |
| `uwb.pressdoor <door id> [outside]` | Presses a door as a player would; `outside` for one in the sea |
| `uwb.gas <x> <y> <z> <air> <hydrogen> <co2>` | Sets the air of the base at that spot, each from 0 to 1 |
| `uwb.ignite <x> <y> <z>` | Sets off the hydrogen of the base at that spot, if it has some and a flame |
| `uwb.airfill` | Fresh air around every player |
| `uwb.float spawn <x> <z> <angle>` | Puts a floating air pump on the water there |
| `uwb.icons` | Lists the gear's pictures. `uwb.icons belt <slot> <name>` tries one on an item in your belt; `uwb.icons give <slot> <item> <name>` gives one |

**In chat, where you stand**

- `/uwb.room check`: the room you're in: its size, whether it's sealed, its water and pumps. `/uwb.room pump` starts or stops looking after this base, `flood` floods it, and `school <0-30>` sets its fish.
- How the water looks from inside: `look <0-5>`, `bright <0-10>` and `haze <0-10>` for you; `murk <0-10>` (while water moves) and `zone <0-40>` (how far round a base the sea darkens) for everyone.
- Switches for trying things: `airlock` (doors wait for the water, or not), `autoclose <seconds>` (airlock sea doors), `wetbuild` (placing things in a flooded base), `pumprate <n>`, `freepump`, `tide` and `pools` for everyone; `waves` and `seat` for you.
- `/uwb.air`: the air where you stand. `minutes <n>` (how long a cube of air lasts a person), `blast` (hydrogen explosions on or off), `hydrogen <percent>`, `fill`, `flip` (which side the boards show), `paint` and `nudge red|yellow <right> <toward you> [wider]` (the oxygen generator's barrels).
- `/uwb.tanks nudge <forward> <up> <out>` moves the hose fittings on the sub you look at, and `/uwb.exhaust end` or `/uwb.exhaust nudge <right> <up> <toward you>` the fuel generator's exhaust connector, in centimetres.

The switches last until the plugin is reloaded; what `nudge` moves is kept.

`uwb.gear`, `uwb.upgrade`, `uwb.tankpanel`, `uwb.floatpanel` and `uwb.guide open`, `close`, `page` and `chapter` work the plugin's own windows: nobody needs to type them.

## Cost to a server

Measured with 20 large bases (108 cubes, 12 pumps, 4 oxygen generators each): 1.9% of the server's main thread with all of them occupied, 0.3% with none. An occupied underwater base costs about what a land base of the same size does.

## What's been tested

It's been tested by one player at a time, on Oxide and on Carbon. How it does with many players on one server is up to the servers that run it: please report what you find on GitHub.

## Licence

MIT, by FreeFlite. See `LICENSE`.
