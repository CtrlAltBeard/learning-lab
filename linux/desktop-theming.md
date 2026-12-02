# Desktop theming & ricing

Conky themes, Termux customization, and making the desktop feel like
mine. Some of these became shippable projects — see the
[projects index](../projects/README.md).

## Conky

- Conky configs are Lua: variables render system stats to the desktop
  (`${cpu cpu0}`, `${mem}`, custom graphs).
- Split config from theme: same layout, different color/font palettes.
  One config file, N themes.
- Shipped: [minimalis-conky-custom](https://github.com/CtrlAltBeard/minimalis-conky-custom),
  a personalized fork of the Minimalis Conky theme. Before publishing
  any Conky theme: strip every machine-specific path and device name.
  Generic templates only.

## Terminal customization

- Termux color scheme guide published:
  [Termux-Color-Customization-Tutorial](https://github.com/CtrlAltBeard/Termux-Color-Customization-Tutorial)
  — deep purple background, pink username, cyan directories. Written
  beginner-friendly because explaining it proved I'd understood it.
- Custom prompt + colors are the gateway drug to shell configuration.
  Highly recommended.

## Workflow rules

1. Ricing is a great way to learn config formats, scripting, and
   restraint — in that order of usefulness.
2. Anything generic enough to share goes in its own repo with a
   screenshot, install steps, and a license.
3. Anything with personal paths in it does **not** leave the machine
   until sanitized.
4. Abandoned experiments are allowed to stay abandoned. Archive
   privately, delete publicly, move on.
