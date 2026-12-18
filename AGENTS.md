# Contributing to Apex Movement

Keep the installable mod in `mods/apex_movement/`. Everything in that folder may reach players. Keep documentation, demo recordings and development tools outside it.

## Making a change

- Check the installed HOOD version and the mod API in `mod.json`. Keep the ID stable so an update replaces the same mod. Movement affects gameplay, so retain `"kind": "gameplay"`.
- Verify movement and input behavior against your local copy of HOOD. For loader and patch behavior, consult `autoload/mod_loader.gd` and `core/mod_patcher.gd` in the game's scripts. Prefer the supported mod API. Recheck any patch targets after game updates.
- Keep game files, extracted source, saves, logs, local paths, personal details and MCP configurations out of Git. Never change the game installation or its package. Use the user mods folder described in the README.

## Testing

Run a solo world with saving disabled. If you have HoodBridge configured locally, call `start_game`, then `wait_for_world`. Verify the loaded mod and logs, test movement with the normal controls, capture the result and finish with `stop_game`. Players do not need HoodBridge.

- Compare an ordinary jump with a timed wall bounce. Check a head-on approach and a diagonal one. Holding jump alone should not trigger repeated boosts.
- Try steering left and right in the air, then release movement. Check that landing restores normal ground movement.
- Compare holding a direction with tapping it just after takeoff and again after the 0.4 second window. Only the early tap should give a sharp turn.
- Confirm that menus and vehicles do not trigger movement. Disable the mod, restart and compare the same route.
- Record the game version, controls used and observed results in the PR. Review the entire recording for private information before sharing.

## Workshop

Follow the [HOOD modding policy](https://steamcommunity.com/sharedfiles/filedetails/?id=3852268974). Credit other authors and get their permission before using their work. Keep the mod free and clearly identify it as a community project.

Before publishing, verify the version, description and content tags. HOOD adds gameplay and script tags automatically. If included, place an original `preview.png` or `preview.jpg` under 1 MB in the mod folder. Review the upload contents and get explicit maintainer approval before using **Publish to Workshop** or updating an existing listing.
