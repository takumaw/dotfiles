# dotfiles

Personal dotfiles, managed as symlinks into `$HOME`.

## Layout

- `Agents/` — Instructions for AI coding agents
- `Git/` — Git config and global ignore rules
- `PGP/` — Local PGP files (untracked)
- `Profiles/` — Local environment-specific config repos (untracked)
- `Python/` — Python tooling config
- `SSH/` — Local SSH files (untracked)
- `Terminal/` — Shell and terminal config
- `Text/` — Text processing config

## Install

```sh
git clone https://github.com/takumaw/dotfiles.git ~/Config
cd ~/Config && ./install.sh
```

Run `install.sh` from the repository root under `$HOME`. It links shared
configuration files using relative symlinks, replacing existing symlinks
but refusing to overwrite non-symlink files.

## Local configuration

Create machine-specific configuration separately:

- `Git/.gitconfig.template` — Create `~/.gitconfig` with local identity and signing settings.
- `Agents/AGENTS.md.template` — Create the local agent entry point as needed.

Configure SSH and PGP files separately.

## Profiles

`Profiles/` overlays environment-specific dotfiles, each a separate repository
cloned into `~/Config/Profiles/<name>` and gitignored here.
