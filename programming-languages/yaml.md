# YAML 📐

Not a programming language, a configuration one — but I write it weekly and it bites like one. My copy lives in Docker Compose files for the homelab and in service config files.

## Progress so far

* **Docker Compose**: a homelab stack of several services (monitoring, recipe manager, price-watch, local LLM, web UI) defined in one `docker-compose.yml` — ports, volumes, environment, restart policy, container networking.
* **Service config files**: config-as-YAML for an agent service, including dotted config keys and env-var indirection for secrets.
* **Separation of secrets**: `.env` files carry the keys; compose references them via `${VAR}`; `.env` never enters git.

## Code & command reference

### Syntax

* `key: value` — one entry per line; nesting by two-space indentation. Tabs are forbidden.
* Lists: `- item` lines under a key.
* Strings need quotes when they contain `: `, start with special characters, or look like numbers/booleans: `text: "127.0.0.1:3000"`.
* Booleans: `true` / `false` (and beware: `yes`, `no`, `on`, `off` also parse as booleans in many parsers — quote them if they're meant as strings).
* Comments: `#`.
* Environment variable substitution: `${VAR}` (Compose reads `.env` in the same directory).
* Anchors and aliases — `&name` / `*name` / `<<:` — exist for reuse; use sparingly, they read as clever, not clear.
* Duplicate keys: most parsers take the *last* one and warn about nothing.

### Docker Compose skeleton

```yaml
services:
  app:
    image: example/app:latest
    ports:
      - "127.0.0.1:3000:3000"   # host:container; loopback prefix = no LAN exposure
    volumes:
      - ./app/data:/opt/data     # bind mount from the project dir
    environment:
      - API_KEY=${APP_API_KEY}   # value lives in .env, not in git
    restart: unless-stopped
```

### Commands

* `docker compose config` — validate and render the file (variable substitution included) before `up`.
* `docker compose up -d` — start; `docker compose logs -f app` — follow one service; `docker compose pull` — refresh images.

## Lessons that stuck

* Duplicate keys silently override each other: hand-editing a long config risks leaving two `model:` lines where one dies quietly. If the service has its own config CLI (`config set KEY VALUE` + `config check`), prefer it.
* Loopback-prefix every port mapping (`127.0.0.1:`) unless the service must be reachable — Docker bypasses the host firewall for published ports.
* `.env` files exist so secrets can differ from machines and stay out of git; committing them defeats the design.
* Validate before you launch: `docker compose config` costs seconds; a broken stack at 1 AM costs more.
