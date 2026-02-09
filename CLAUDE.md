# CLAUDE.md - Project Instructions for Claude Code

## Project Overview
AskUI Vision Agent - Python automation framework for AI-powered desktop, mobile, and HMI device control.

## Setup
```bash
pdm install --dev
```

## Commands
- **Format:** `pdm run format` (ruff format)
- **Lint:** `pdm run lint` (ruff check) / `pdm run lint:fix` (auto-fix)
- **Type check:** `pdm run typecheck:all` (mypy)
- **Unit tests:** `pdm run test:unit`
- **All QA:** `pdm run qa:fix` (typecheck + format + lint fix)

## Before Committing
Always run: `pdm run qa:fix` then `pdm run test:unit`

## Code Style
- Python 3.10+ (no 3.14+)
- Private variables/methods: prefix with `_`
- All public functions must have type hints
- Double quotes for strings
- Line length: 88 characters
- Use `ruff` conventions (not black)
- Docstrings on all public functions

## Architecture
- Source code: `src/askui/`
- Tests: `tests/unit/`, `tests/integration/`, `tests/e2e/`
- Core agents: `agent.py`, `agent_base.py`, `android_agent.py`, `web_agent.py`
- AI model integrations: `models/` (anthropic, askui, huggingface, openrouter, ui_tars_ep, vertex)
- Tools: `tools/` (computer, android, playwright, mcp, store)

## Git
- Use conventional commits (feat:, fix:, refactor:, test:, docs:, chore:)
- Never use `git add .` or `git add -A`
