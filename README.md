# Slate Viewer — Sample AI Output Files & macOS Workflow Helpers

Sample local files and lightweight macOS helpers (Terminal, Raycast, Alfred) for testing and using **[Slate Viewer for Mac](https://slateviewer.com)** — a native macOS (26.0+) local viewer for AI-generated Markdown, JSONL/NDJSON, JSON, CSV/TSV, YAML, and TXT/LOG files.

> **Local-first by design:** All files in this repository are synthetic, desensitized examples meant to benchmark and test local reading workflows without launching an IDE or uploading sensitive logs to remote web tools.

## What's Inside

| File | Format | Typical AI / Dev Workflow | Related Guide |
| --- | --- | --- | --- |
| [`samples/ai-architecture-report.md`](./samples/ai-architecture-report.md) | Markdown + Mermaid + GFM Table | Claude / ChatGPT / Codex architecture specs & design reviews | [Native Mac Markdown Reader](https://slateviewer.com/formats/markdown-reader-mac/) |
| [`samples/claude-code-session.jsonl`](./samples/claude-code-session.jsonl) | JSONL / NDJSON | Local coding-agent session logs & evaluation traces | [Native macOS JSONL & NDJSON Viewer](https://slateviewer.com/formats/jsonl-ndjson-viewer-mac/) |
| [`samples/structured-response.json`](./samples/structured-response.json) | Nested JSON | Tool-call payloads, schema outputs, API responses | [Local JSON Viewer for Mac](https://slateviewer.com/formats/json-viewer-mac/) |
| [`samples/api-evaluation-metrics.csv`](./samples/api-evaluation-metrics.csv) | Wide CSV | Benchmark matrices, prompt evaluation exports | [Lightweight CSV & TSV Viewer for Mac](https://slateviewer.com/formats/csv-tsv-viewer-mac/) |
| [`samples/agent-workflow.yaml`](./samples/agent-workflow.yaml) | YAML | CI pipelines, Docker/Kubernetes & agent config manifests | [Read Claude Code & Codex Outputs on Mac](https://slateviewer.com/guides/read-claude-code-codex-output-mac/) |
| [`scripts/open-in-slate.sh`](./scripts/open-in-slate.sh) | Shell / CLI Helper | Open local files or latest AI artifacts straight from Terminal | [Slate Viewer Docs & Guides](https://slateviewer.com/guides/) |

## Quick Terminal & macOS Workflow Helpers

### 1. Open any local file from Terminal
Add a short alias to your `~/.zshrc`:

```zsh
alias slate='open -a "Slate"'
```

Then open any generated artifact directly from the command line:

```zsh
slate samples/ai-architecture-report.md
slate samples/claude-code-session.jsonl
slate samples/api-evaluation-metrics.csv
```

### 2. Open the most recently modified Markdown or JSONL file in a directory
Use [`scripts/open-in-slate.sh`](./scripts/open-in-slate.sh):

```zsh
chmod +x scripts/open-in-slate.sh
./scripts/open-in-slate.sh ./samples
```

### 3. Preview Markdown directly in Finder
Slate Viewer includes a native **Finder Quick Look extension for Markdown** (`.md`) files. Select any `.md` file in Finder and press the **Spacebar** for a quick local preview without opening a full editor.

## About Slate Viewer
- **Official Website & Live Interactive Preview:** https://slateviewer.com
- **Mac App Store:** https://apps.apple.com/app/apple-store/id6789441727?pt=129029742&ct=github_samples&mt=8
- **Platform:** Native macOS 26.0+ (Apple Silicon)
- **Scope:** Local file reading & inspection for AI and developer outputs — intentionally not an IDE, not a knowledge-base vault, and not a cloud account hub.

## License
Sample files and helper scripts in this repository are released under the MIT License.
