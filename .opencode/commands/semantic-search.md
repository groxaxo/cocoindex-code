---
description: Search the codebase semantically
agent: build
---

Use semantic code search to answer the user's request.

Requirements:
- Prefer semantic search over grep when the request is conceptual or fuzzy.
- Refresh the index if needed.
- Show the most relevant files, code regions, and why they match.
- Focus on architecture, handlers, loaders, endpoints, configs, and model-routing paths.
