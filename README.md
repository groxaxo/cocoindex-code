# CocoIndex Code Setup Pack

This repository is a configuration and documentation pack for using
[`cocoindex-code`](https://github.com/cocoindex-io/cocoindex-code) with
OpenCode. It is not a fork of the indexer and does not contain a replacement
code-search engine.

## Included files

- `config/opencode.json`: minimal MCP configuration for OpenCode
- `config/global_settings.local-sentence-transformers.yml.example`: local
  embedding configuration example
- `config/global_settings.ollama.yml.example`: Ollama embedding configuration
- `config/project_settings.yml.example`: include/exclude patterns for common
  Python, FastAPI, Docker, and YAML repositories
- `.opencode/commands/`: indexing, search, and diagnostic command files
- `scripts/install_cocoindex_code.sh`: pipx/uv installer and diagnostics
- `scripts/install_docker_variant.sh`: persistent Docker-based alternative
- `examples/queries.txt`: example natural-language search prompts
- `docs/`: review, architecture, and implementation notes
- `SOURCES.md`: source references used to prepare the pack

## Recommended local setup

The installer uses `pipx` when available, otherwise `uv`:

```bash
./scripts/install_cocoindex_code.sh
```

After installation, copy the MCP configuration into the workspace you want to
index:

```bash
cp config/opencode.json /path/to/your/workspace/opencode.json
cd /path/to/your/workspace
ccc index
ccc status
ccc doctor
opencode
```

The index is created for the workspace where `ccc index` runs. Review the
project settings before indexing a large multi-repository directory.

## Docker alternative

Use the container helper when you want the index database and model cache to be
kept outside the host Python environment:

```bash
./scripts/install_docker_variant.sh /path/to/workspace
```

The helper starts a persistent container, mounts the workspace, runs indexing,
and prints the status. The container MCP command is:

```bash
docker exec -i cocoindex-code ccc mcp
```

Set `CONTAINER_NAME` if the default container name is already in use.

## Scope and caveats

- The pack configures an external tool; it does not vendor `cocoindex-code`.
- Embedding backends and indexing performance depend on the selected local
  model, Ollama setup, and repository size.
- Keep generated indexes, caches, and private source content out of commits.
- Treat the example OpenCode configuration as a starting point and merge it
  with any existing workspace MCP configuration.

Read [`docs/03_implementation_guide.md`](docs/03_implementation_guide.md) for
the longer rollout notes and [`SOURCES.md`](SOURCES.md) for references.
