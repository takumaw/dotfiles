# dotfiles

Personal dotfiles, managed as symlinks into `$HOME`.

See the [environment setup guides](https://github.com/takumaw/dotfiles/wiki)
for operating system and application configuration.

## Layout

- `Agents/` — Instructions for AI coding agents
- `Git/` — Git config and global ignore rules
- `Profiles/` — Local environment-specific config repos (untracked)
- `Python/` — Python tooling config
- `SSH/` — Local SSH config (untracked)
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
- `SSH/` — Create local SSH configuration; store keys outside the repository.

## Profiles

`Profiles/` overlays environment-specific dotfiles, each a separate repository
cloned into `~/Config/Profiles/<name>` and gitignored here.
