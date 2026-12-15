# Config

Personal machine setup for macOS and Linux. `./setup.sh` installs the
dependencies and links the files with stow:

- `dotfiles/` into `~`.
- `scripts/` into `~/.local/bin`.
- Private config lives in git submodules (`config-sherpany/`,
  `config-personal/`), each with its own `setup.sh`, `dotfiles/` and `scripts/`.

Stow links every file in a package, so put only files that belong in the
target folder there.

## Scripts

Each file in `scripts/` is a command. No file extension. Tests go in `tests/`.

- Bash for short glue (`ts`). Python with uv for anything with logic (`ghr`, `td`).
- Python layout, as in `ghr`: uv header, constants, `main()` with only the
  high-level steps, then the details in groups, then `__main__` that maps
  errors to exit codes.
- Settings: `~/.local/share/<name>/settings.toml` (`DATA_DIR`, `SETTINGS_PATH`).
  Cache: `~/.cache/<name>` (`CACHE_DIR`).
- If settings or a required command are missing, say so clearly. Messages to
  stderr, data to stdout.
