# NixOS study guide

Learning NixOS to understand declarative, reproducible system
configuration. Status: in progress.

## Core mental shift

| Classic distro | NixOS |
|---|---|
| Change system, hope you remember how | System *is* a config file |
| Packages mutate `/` | Packages live isolated in the Nix store |
| Rollback = reinstall + pray | Rollback = pick previous generation at boot |
| Config drift over time | Config reviewed in git |

## Key concepts

- **`configuration.nix`** — the single source of truth for the system.
  If it's not declared, it's not part of the system definition.
- **Generations** — every rebuild creates a bootable rollback point.
- **Nix store** — content-addressed, immutable packages; no DLL hell.
- **Flakes** — newer, git-integrated way to pin inputs (nixpkgs version
  etc.) for full reproducibility. The direction things are moving.

## Learning roadmap

- [x] Read the NixOS manual intro + install a VM to break safely
- [ ] Rebuild basics: `nixos-rebuild switch/test/boot` differences
- [ ] Declare users, services, and networking
- [ ] Home Manager: separate user config from system config
- [ ] Flakes: pin inputs, structure a flake-based config
- [ ] Migrate one real machine or VM config end to end

## Notes-to-self

- A NixOS VM is the safest classroom in Linux. Snapshot before every
  `switch`, laugh at the wreckage after.
- The learning curve is front-loaded: painful for a week, then you get
  a system you can rebuild from a git repo on any machine.
- Depth: this pairs well with the security mindset — reproducible
  systems are auditable systems.
