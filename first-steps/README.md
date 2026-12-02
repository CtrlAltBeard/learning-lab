# first-steps

My very first scripts — the ones I wrote when I started learning to code,
mostly by following online tutorials and experimenting together with an AI
assistant. They are small, silly, sometimes buggy on purpose, and kept here
exactly as they were: this folder is the "day one" snapshot of my coding
journey.

Everything in here has been anonymized before publishing: no passwords, no
API keys, no home-directory paths, no usernames, no real locations. Where a
script needed a personal detail to work (coordinates, a folder path, a
username), it now uses a placeholder you can replace with your own.

## The scripts

### Bash — first contact with the terminal

| Script | What it does | What it taught me |
|---|---|---|
| `hello.py`-style greetings: `himom.sh` | Prints a little "Hi mom" conversation with sleeps | Variables, `echo`, `sleep`, running a script |
| `bestdayever.sh` | Greets you by name with compliments and tells you where you are | Arguments (`$1`, `$2`), `whoami`, `pwd`, `date` |
| `coffee.sh` | Loops until you answer "coffee" | `until` loops and `read` |
| `dangerous.sh` | An infinite loop asking "Are you scared?" (Ctrl+C to escape) | `while true` loops — and why you need a way out |
| `pushups.sh` | Counts your pushups, one Enter per rep | `while` loops and counters (`(( x ++ ))`) |
| `getrichquick.sh` | "Calculates" the age at which you'll become a billionaire | `read`, arithmetic with `$RANDOM`, fun with output |
| `for_loop_ping_domains.sh` | Pings a list of domains and reports up/down | `for` loops, `if`, exit codes, `/dev/null` |
| `internet_down.sh` | Keeps checking a host until it answers | `while true`, `ping`, `break` |
| `battery_health.sh` | Reads battery capacity with `upower` and sends a desktop notification | Piping, `grep`/`awk`, `notify-send`, `[ ]` tests |
| `system_stats.sh` | Shows CPU/RAM/disk/uptime in a notification | `top`, `free`, `df`, `uptime` |
| `cinnamon-backup.sh` | Tars up Cinnamon desktop settings into a timestamped backup | `tar`, wildcard paths, `$(date ...)` in filenames |
| `power_off_screen.sh` | Turns the screen off after a short wait | `xset dpms` |
| `good_morning.sh` | Sends a random motivational quote as a notification | Arrays, random indexing, `notify-send` |
| `eldenring.sh` | A tiny text-adventure: pick a class, guess numbers to beat beasts | `case` statements, `$RANDOM`, comparisons, `exit 1` |
| `weather_app.sh` | Fetches weather from Open-Meteo and shows it as a notification with a GIF icon | `curl`, `jq`, APIs, `case` mapping, desktop notifications |
| `weather_update.sh` | Same idea using wttr.in, with today + tomorrow in the message | More API/JSON practice, string matching with `*"rain"*` |
| `convert_mkv.sh` | Batch-converts all MKV files in a folder to MP4 (H.264/AAC) with ffmpeg | `find` piped into a `while read` loop, checking exit codes |
| `convert_videos.sh` | Converts a folder of mixed video formats (swf/mp4/avi/mpeg/mkv/mov) to MP4 | Brace-expansion globs, `basename` + `sed` for filenames |
| `clamav_scan.sh` | Recursive ClamAV scan with a critical desktop alert if malware is found | `clamscan` logs, `grep` for "FOUND", log cleanup with `find -mtime` |

### Python — first contact with a programming language

| Script | What it does | What it taught me |
|---|---|---|
| `hello.py` | Prints "Hello world!" a few different ways | `print()`, strings, multiline strings |
| `coffeeshop.py` | A robot barista that asks your name | `input()`, string concatenation |
| `currency_converter.py` | Converts currencies in the terminal using the free Frankfurter API | `requests`, JSON responses, `while` loops, validation |
| `multi_tool.py` | A tkinter GUI with calculator, unit converter and currency converter tabs | GUIs with `tkinter`, functions, error handling with `try/except` |
| `extract-images.py` | Recursively finds image files in a folder and moves them to one destination | `pathlib`, `rglob`, CLI arguments, renaming on collision |

## Running them

```bash
chmod +x *.sh          # if the executable bit was lost
./coffee.sh            # bash scripts
python3 hello.py       # python scripts
```

Notes:

- The weather scripts expect a `weather_gifs/` folder next to the script
  with GIF icons named `sunny.gif`, `cloudy.gif`, `foggy.gif`, `rainy.gif`,
  `snowy.gif`, `stormy.gif`, `default.gif`. The GIFs are personal files and
  are not included in this repo — drop in any images you like.
- The weather scripts need your own `LAT`/`LON` at the top of the file.
- `eldenring.sh` has a hidden cheat code, as all good first games do.
- Several scripts use desktop notifications (`notify-send`), so they are
  meant for a Linux desktop session.

## Why keep these?

Because "hello world" scripts are not embarrassing — they are proof of
starting. Every project in this repo grew out of something in this folder.

## Related repos

Some scripts from the same early period grew into their own standalone
repositories (with their own READMEs and licenses), so they are not
duplicated here:

- **media-organizer** — the photo/video organizing pipeline
  (`auto_organize_all.sh` / `auto_organize_sync.sh`), already sanitized.
- **music-library-organizer** — `group_by_artist.sh`, `organize_by_album.sh`,
  `convert_wma_to_mp3.sh`.
