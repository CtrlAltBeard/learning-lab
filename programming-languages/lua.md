# Lua 🌙

Small language, one real job so far: the Conky system monitor. Since Conky 1.10 the config is a Lua table, so desktop theming means reading and writing Lua.

## Progress so far

* **Conky desktop config**: my own theme built on a minimal Conky base — the config table (position, fonts, colors, update interval) plus the text block with the `${...}` monitor variables.
* **Published**: the sanitized fork of the theme lives in its own repo (see [`../projects/`](../projects/)) — machine details stripped before it went public.

## Code & command reference

* Comments: `-- like this`. Block: `--[[ ... ]]`.
* A config is a table: `conky.config = { alignment = 'top_right', update_interval = 2, own_window = true, }` — keys with `=`, entries separated by commas.
* Strings in quotes; numbers and booleans (`true` / `false`) bare. Keys can also be `["key-name"]` when they contain characters a bare name can't.
* Reading values back: `conky.config.alignment` (dot) or `conky.config["alignment"]` (bracket form).
* Functions: `function name(arg) ... end` — `end`, not braces.
* `nil` — Lua's "nothing"; assigning `nil` removes a key.
* Variables are global by default; `local` opts into scope. In configs everything is top-level anyway.
* The monitor text block is one long bracketed string:

```lua
conky.text = [[
${color grey}CPU:${color} ${cpu cpu0}%  ${goto 120}${color grey}RAM:${color} $mem / $memmax
]]
```

* `${cpu cpu0}`, `${memperc}`, `${fs_used /}`, `${execi 60 command}` — Conky variables inside the text, refreshed per `update_interval`; `${execi N ...}` runs a shell command every N seconds.

## Lessons that stuck

* Config files are code: one syntax error and the whole desktop widget silently fails to start. Keep a known-good copy before editing.
* Sanitize before publishing: a theme fork carries machine details by default (paths, hostnames) until you strip them.
* A language you can read confidently beats a language you've only heard of. Lua reads in an afternoon; the discipline is the same as any other language.
