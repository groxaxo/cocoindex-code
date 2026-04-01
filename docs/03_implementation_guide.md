# Implementation Guide

This is the operational rollout version of the recommendation.

## 1. Target directory layout

Create or use a parent workspace containing the related repos you actually work across.

Example:

```text
~/groxaxo-speech-ai/
├── parakeet-tdt-0.6b-v3-fastapi-openai/
├── Qwen3-TTS-Openai-Fastapi/
├── vibevoice-realtimeFASTAPI/
├── opencode-local-setup/
├── Auralis-Enhanced/
└── supertonic-express/
```

Run both `ccc` and `opencode` from that parent directory when you want cross-repo semantic search.

## 2. Install

### Option A — pipx

```bash
pipx install cocoindex-code
```

### Option B — uv

```bash
uv tool install --upgrade cocoindex-code --prerelease explicit --with "cocoindex>=1.0.0a24"
```

## 3. OpenCode MCP configuration

Copy `config/opencode.json` to your workspace root as `opencode.json`.

Or add the MCP interactively:

```bash
opencode mcp add
```

Use:

- MCP server name: `cocoindex-code`
- MCP server type: `local`
- Command: `ccc mcp`

## 4. Initialize and index

From the workspace root:

```bash
ccc index
```

That will auto-initialize if needed.

Useful follow-up commands:

```bash
ccc status
ccc doctor
```

## 5. Project settings tuned for your repos

Use `config/project_settings.yml.example` as the basis for `<project>/.cocoindex_code/settings.yml` if you want tighter filtering.

The included example is tuned for:
- Python
- JavaScript
- TypeScript
- Dockerfile
- YAML
- JSON
- Markdown
- shell scripts

and excludes common noise:
- virtual environments
- build directories
- cache directories
- model weights
- node_modules
- compiled artifacts

## 6. Embedding choice

### Best default
Stay with the documented default local model first.

That means:
- local setup,
- zero API key,
- simplest path,
- lowest friction.

### When to change it
Only switch embedding providers after the baseline works and you know the specific failure mode you want to improve.

Typical reasons to switch:
- better code-specific retrieval,
- centralized Ollama embeddings,
- cloud code embeddings for higher recall.

Examples are included in `config/`.

## 7. OpenCode commands included in this pack

The `.opencode/commands/` directory includes a few useful command templates:

- `semantic-search.md`
- `reindex.md`
- `index-status.md`
- `doctor.md`

Copy that folder into your project root if you want quick slash-style workflows.

## 8. Copilot CLI coexistence

You can keep using Copilot CLI for:
- shell explanations,
- one-off command generation,
- quick summaries,
- fast interactive help.

Use OpenCode + `cocoindex-code` for:
- semantic cross-repo lookup,
- architectural exploration,
- fuzzy code discovery,
- implementation tracing.

That split fits your workflow well.

## 9. Optional Docker path

If you want a reproducible isolated install, use `scripts/install_docker_variant.sh`.

That path is useful when:
- you do not want host Python tooling,
- you want persistent model cache in a container,
- or you want a stable shared team setup.

## 10. Best practice

Start minimal:

1. add MCP
2. run `ccc index`
3. test 10 real queries
4. only then change embeddings or include/exclude rules

Do not optimize the embedding stack before you validate the search quality on your real repos.

