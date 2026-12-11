# markdown-tools.nvim Agent Guidelines

## Scope and compatibility

- Support Neovim 0.13 and newer.
- Preserve the setup options, Lua return values, and buffer-local commands
  documented in `README.md` and `doc/markdown-tools.txt`.
- Keep all mappings opt-in and all plugin commands and mappings buffer-local.
- Tree-sitter parsers, Pandoc, and Typst are optional runtime dependencies.
- Keep the scanner fallback deterministic, protected-range aware, and
  idempotent.
- Preserve asynchronous PDF generation, structured argv, in-memory input,
  output hooks, and per-output concurrency protection.

## Repository structure

- Runtime modules live under `lua/markdown-tools/`; their specs live under
  `test/`.
- Plugin startup remains in `plugin/markdown-tools.lua`.
- Isolated setup lives in `test/setup.lua`. The real PDF smoke spec and its
  fixture live under `tests/` so they run only through `make test-pdf-e2e`.
- Vim help lives in `doc/markdown-tools.txt`; keep `doc/tags` synchronized.
- Tests must isolate XDG state, logs, and generated files under ignored
  `.test-home/` and `.test-work/`.

## Development commands

- `make check` is the canonical non-mutating lint, test, and help check.
- `make test NVIM_VERSION=v0.13.0` runs the pinned Neovim test harness.
- `make test TEST_FILE=test/config_spec.lua` runs a single spec.
- `make test-pdf-e2e` runs the real Pandoc + Typst smoke test.
- `make format` formats Lua sources.

Do not commit, push, tag, or publish unless the user explicitly asks.
