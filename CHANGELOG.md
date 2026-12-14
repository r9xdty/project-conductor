# Changelog

All notable changes to this project are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and versions follow [Semantic Versioning](https://semver.org/).

## [0.3.0] - Unreleased

### Added
- `doctor` command: checks Node.js, whether links can be created, the vault, each detected agent's folders, agents that read two linked folders (Copilot, Cursor), and broken links.
- `measure` command (`--markdown` for a README table): characters and approximate tokens of skill/agent descriptions for everything installed versus what is visible in the project now.
- `instructions local` mode: the phase block goes only into instruction files git does not track, and those files and `.conductor/` are added to `.git/info/exclude`, so nothing conductor writes reaches a commit. `instructions shared` returns to the old behavior.
- Warning in `status`, `review` and `phase` when non-core skills or agents are still in global folders (installed after the last ingest), because those load in every session.
- `scripts/demo.sh` (self-contained demo in a temporary HOME) and `docs/demo.tape` for recording it with vhs.
- GitHub Actions: tests on Linux, macOS and Windows with Node 18 and 22.
- Issue templates for bug reports and agent compatibility reports.

### Fixed
- `status`, `review`, `phase`, `set-phase`, `dump`, `candidates`, `doctor` and `measure` rebuild the index first. Before, skills installed after the last `ingest` or `index` did not appear in `review` until `index` was run by hand.
- Activating a phase whose skills and agents are all unknown now fails with the missing names and leaves the current phase untouched. Before, it silently became the active phase with no skills.

## [0.2.0] - 2026-10-07

### Added
- First public version: vault and `ingest`/`restore`, phase plans with active set and candidate pool, `set-phase`, `phase`, `review`, `dump`, `candidates`, `off`, `status`.
- Adapters for Claude Code, Codex CLI, Gemini CLI, Kimi Code CLI, Cursor, GitHub Copilot, OpenCode, Windsurf, Goose, Cline, Roo Code, Amp, Qwen Code and Kiro.
- Claude Code plugin with `/project-conductor:init`, `:phase` and `:status`.

[0.3.0]: https://github.com/r9xdty/project-conductor/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/r9xdty/project-conductor/releases/tag/v0.2.0
