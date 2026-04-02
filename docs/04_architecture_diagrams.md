# Architecture Diagrams

## 1. High-Level System Architecture

```mermaid
graph TB
    subgraph User
        CLI["Terminal<br/>Copilot CLI"]
        OC["OpenCode Agent"]
    end

    subgraph "MCP Layer"
        MCP["MCP Server<br/><code>ccc mcp</code>"]
    end

    subgraph "cocoindex-code Engine"
        CCC["ccc CLI<br/>index / search / status / doctor"]
        IDX["Indexer<br/>AST + Tree-sitter chunking"]
        EMB["Embedding Engine"]
        VDB["Vector Store<br/>(local)"]
    end

    subgraph "Embedding Providers"
        ST["sentence-transformers<br/>all-MiniLM-L6-v2<br/>(GPU/CPU)"]
        OLL["Ollama<br/>nomic-embed-text"]
    end

    subgraph "Workspace"
        WS["~/groxaxo-speech-ai/<br/>├ parakeet-fastapi<br/>├ Qwen3-TTS-FastAPI<br/>├ vibevoice-realtime<br/>├ opencode-local-setup<br/>├ Auralis-Enhanced<br/>└ supertonic-express"]
    end

    CLI -->|"quick one-offs"| OC
    OC -->|"MCP calls"| MCP
    MCP -->|"search / index"| CCC
    CCC --> IDX
    IDX -->|"chunks"| EMB
    EMB -->|"vectors"| VDB
    EMB -.->|"option A"| ST
    EMB -.->|"option B"| OLL
    WS -->|"source files"| IDX
    VDB -->|"results"| CCC
    CCC -->|"results"| MCP
    MCP -->|"answers"| OC
```

## 2. File and Config Relationship Map

```mermaid
graph LR
    subgraph "Solution Pack Files"
        README["README.md"]
        SOURCES["SOURCES.md"]

        subgraph "docs/"
            R1["01_review_summary.md"]
            R2["02_perfected_rewrite.md"]
            R3["03_implementation_guide.md"]
        end

        subgraph "config/"
            OCJSON["opencode.json<br/>MCP entry"]
            PS["project_settings.yml<br/>include/exclude"]
            GS1["global_settings<br/>.local-sentence-transformers"]
            GS2["global_settings<br/>.ollama"]
        end

        subgraph "scripts/"
            S1["install_cocoindex_code.sh"]
            S2["install_docker_variant.sh"]
        end

        subgraph ".opencode/commands/"
            C1["semantic-search.md"]
            C2["reindex.md"]
            C3["index-status.md"]
            C4["doctor.md"]
        end

        Q["examples/queries.txt"]
    end

    R3 -->|"references"| OCJSON
    R3 -->|"references"| PS
    R3 -->|"references"| S1
    R3 -->|"references"| S2
    PS -->|"tunes"| IDX2["ccc index"]
    GS1 -->|"configures"| EMB2["embedding"]
    GS2 -->|"configures"| EMB2
    C1 -->|"triggers"| IDX2
    C2 -->|"triggers"| IDX2
    C3 -->|"reads"| IDX2
    C4 -->|"diagnoses"| IDX2
```

## 3. Operational Flow

```mermaid
sequenceDiagram
    participant U as User
    participant S as install script
    participant C as ccc CLI
    participant E as Embedding Engine
    participant V as Vector Store
    participant O as OpenCode
    participant M as MCP (ccc mcp)

    U->>S: Run install script
    S->>C: pipx/uv install cocoindex-code
    S->>C: ccc doctor (sanity check)

    U->>O: Copy opencode.json to workspace
    U->>C: ccc index
    C->>E: AST-parse + chunk files
    E->>V: Store embeddings
    C-->>U: Index built (file/chunk stats)

    U->>O: Start opencode
    O->>M: Spawn MCP server (ccc mcp)

    U->>O: "Find the streaming endpoint"
    O->>M: semantic_search(query)
    M->>V: Vector similarity search
    V-->>M: Ranked code chunks
    M-->>O: Results with file + context
    O-->>U: Answer with code references

    Note over U,O: Copilot CLI used separately for quick one-offs
```

## 4. Installation Paths

```mermaid
flowchart TD
    START([User wants semantic code search]) --> CHOICE{Installation method?}

    CHOICE -->|"Native"| PIPX{pipx installed?}
    PIPX -->|Yes| PIPX_INSTALL["pipx install cocoindex-code"]
    PIPX -->|No| UV{uv installed?}
    UV -->|Yes| UV_INSTALL["uv tool install cocoindex-code"]
    UV -->|No| FAIL["Install pipx or uv first"]

    CHOICE -->|"Docker"| DOCKER["docker run cocoindex-code<br/>with volume mounts"]

    PIPX_INSTALL --> VERIFY["ccc doctor"]
    UV_INSTALL --> VERIFY
    DOCKER --> VERIFY

    VERIFY --> CONFIG["Copy opencode.json<br/>to workspace root"]
    CONFIG --> INDEX["ccc index"]
    INDEX --> READY["OpenCode + semantic search ready"]

    READY --> SEARCH["Ask natural language<br/>questions in OpenCode"]
    READY --> CLI_SEARCH["ccc search 'query'<br/>from terminal"]
```
