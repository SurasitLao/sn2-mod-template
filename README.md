# sn2-mod-template

A starter template for **Subnautica 2** UE4SS Lua mods. It ships a working
skeleton with the pieces most mods need:

- **SN2ModSettings integration** — self-registers an in-game settings menu
  (Settings → Mods tab) at startup; no per-mod boilerplate in the framework.
- **Localization** (`lang.lua`) — detects the game language and serves the
  matching string table, falling back to English.
- **Config + saved-value merge** — `config.lua` defaults, overridden live by the
  in-game menu.
- **`deploy.sh`** — copies the mod into the game folder + Vortex staging.

## Layout

```
sn2-mod-template/
  README.md
  LICENSE
  .gitignore
  deploy.sh                <- set MOD_NAME at the top
  ExampleMod/              <- rename to your mod name (deployable folder)
    enabled.txt
    Scripts/
      main.lua             <- MOD_NAME + registration + tick() loop
      config.lua           <- defaults
      lang.lua             <- localized strings
```

## Start a new mod from this template

On GitHub: **Use this template** (or `gh repo create my-mod --template inviter-causes/sn2-mod-template --public`).

Then:
1. Rename the `ExampleMod/` folder to your mod name.
2. Set `MOD_NAME` in `deploy.sh` and `ExampleMod/Scripts/main.lua` to that name.
3. Edit the strings in `lang.lua`, add your settings in `writeRegistration()`,
   and write your logic in `tick()`.
4. Run `./deploy.sh` (Git Bash), then restart the game.

## Adding a language

In `lang.lua`, add a table keyed by ISO code mirroring `strings.en`
(e.g. `strings.de = { ... }`). Missing keys fall back to English. The menu
re-localizes when the player changes the game language and clicks Apply.

> Tip: the SN2 Thai community mod hijacks the game's French (`fr`) locale slot.
> For a personal Thai build, add `strings.th` and `strings.fr = strings.th`
> (keep that alias out of a public build so real French users still get French).

## Requirements & credits

Requires [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS) for Subnautica 2, and
[SN2ModSettings](https://www.nexusmods.com/subnautica2/mods/20) (by JustChaldea)
for the in-game menu. Localization pattern referenced from
[QuickStack](https://www.nexusmods.com/subnautica2/mods/128).
