# Apex Movement for HOOD

Bounce off a wall and steer your jump toward a landing spot. This community gameplay mod for [HOOD](https://store.steampowered.com/app/5165390/HOOD/) uses your existing movement and jump controls.

![Wall bounce followed by a held strafe on the left and a tap strafe on the right](docs/demo.gif)

![First-person wall bounce and tap strafe in the HOOD city](docs/city.gif)

The first clip shows the movement test platform. The second clip shows a first-person wall bounce and tap strafe at normal speed in the city.

## Try it

- **Wall bounce** - Run toward a tall, flat wall and jump. Release jump, then tap it again as you touch the wall. You get one rebound before landing.
- **Air strafe** - Jump while moving, then hold left or right and turn the camera smoothly in the same direction. Try steering around a corner after a bounce.
- **Tap strafe** - Within 0.4 seconds of jumping or bouncing, tap a new movement direction. Each fresh press turns your momentum up to 60 degrees before normal air steering. For a tight turn, release forward, turn the camera and tap forward again.

Tested on HOOD 0.14.38 with mod API 1. This mod patches the player movement script. Game updates and other movement mods may affect compatibility.

Inspired by [Incubator's Apex Legends wall jump guide](https://www.youtube.com/watch?v=6dLVK3P2sH4). This project is independent of the developers of both games.

Also on the [Steam Workshop](https://steamcommunity.com/sharedfiles/filedetails/?id=3858225802): subscribe there to install it automatically.

## Install

1. Download **Code > Download ZIP** and extract the archive.
2. Open HOOD's **MODS > OPEN MODS FOLDER** to locate your mods directory. On Windows the user mods folder is `%APPDATA%\Godot\app_userdata\HOOD\mods\`.
3. With the game closed, copy the **apex_movement** folder from [mods](mods/apex_movement) into the user mods folder. The resulting path should end in `mods/apex_movement/mod.json`.
4. Launch HOOD, enable **Apex Movement** in **MODS** and review the script approval prompt. Restart if requested.

For co-op, all players need matching versions of this gameplay mod. To remove it, disable it in **MODS**, close HOOD and move the installed `apex_movement` folder out of the mods directory.

## Contribute

See [AGENTS.md](AGENTS.md) for local testing and Workshop guidance. When reporting a problem, include your HOOD version, mod version and the steps to reproduce it. Remove usernames and local paths from any logs or recordings.
