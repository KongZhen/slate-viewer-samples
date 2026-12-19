# Local Inference Gateway — Architecture Review

Generated as a synthetic AI specification sample for testing local Markdown reading, wide GFM tables, fenced code blocks, and Mermaid diagram rendering on macOS.

## 1. Request Pipeline Overview

```mermaid
flowchart LR
    A[macOS Client] --> B[Local Router]
    B --> C{Cache Hit?}
    C -->|Yes| D[Return Cached JSON]
    C -->|No| E[Model Runner]
    E --> F[Write JSONL Audit Log]
    F --> G[Stream Markdown Result]
```

## 2. Benchmark Comparison Matrix

| Run ID | Model Profile | Median Latency (ms) | P95 Latency (ms) | Token Throughput (tok/s) | Peak Memory (GB) | Status |
| --- | --- | ---: | ---: | ---: | ---: | --- |
| `run-2026-12-01-a` | Compact-8B-Q4 | 184 | 312 | 94.2 | 5.1 | Pass |
| `run-2026-12-01-b` | Balanced-14B-Q4 | 296 | 488 | 62.7 | 9.4 | Pass |
| `run-2026-12-01-c` | Reasoning-32B-Q4 | 540 | 910 | 31.8 | 19.6 | Review |
| `run-2026-12-01-d` | Structured-JSON-14B | 308 | 501 | 59.5 | 9.6 | Pass |

## 3. Minimal Config Snippet

```json
{
  "mode": "local-only",
  "maxConcurrentRequests": 4,
  "auditLogFormat": "jsonl",
  "telemetry": false
}
```

## 4. Action Items
- [x] Verify offline Mermaid rendering without external network calls
- [x] Check horizontal scroll behavior on wide comparison tables
- [ ] Review per-session traces in `samples/claude-code-session.jsonl`
