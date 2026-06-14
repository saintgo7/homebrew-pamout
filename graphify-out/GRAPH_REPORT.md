# Graph Report - .  (2026-06-14)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 11 nodes · 9 edges · 3 communities (2 shown, 1 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 1 edges (avg confidence: 0.9)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `8a141440`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- [[_COMMUNITY_Installation and Setup|Installation and Setup]]
- [[_COMMUNITY_Homebrew Package Management|Homebrew Package Management]]
- [[_COMMUNITY_Large Language Models|Large Language Models]]

## God Nodes (most connected - your core abstractions)
1. `PamoutCode` - 3 edges
2. `pamout-code` - 3 edges
3. `Pamout LLM gateway` - 3 edges
4. `homebrew-pamout` - 2 edges
5. `GLM-5.1` - 1 edges
6. `Gemma 4 31B` - 1 edges
7. `Formula/pamout-code.rb` - 1 edges
8. `openai/codex` - 1 edges

## Surprising Connections (you probably didn't know these)
- `pamout-code` --references--> `Pamout LLM gateway`  [EXTRACTED]
  README.md → README.md  _Bridges community 1 → community 2_

## Import Cycles
- None detected.

## Communities (3 total, 1 thin omitted)

### Community 1 - "Homebrew Package Management"
Cohesion: 0.50
Nodes (4): Formula/pamout-code.rb, homebrew-pamout, openai/codex, pamout-code

### Community 2 - "Large Language Models"
Cohesion: 0.67
Nodes (3): Gemma 4 31B, GLM-5.1, Pamout LLM gateway

## Knowledge Gaps
- **4 isolated node(s):** `GLM-5.1`, `Gemma 4 31B`, `Formula/pamout-code.rb`, `openai/codex`
  These have ≤1 connection - possible missing edges or undocumented components.
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `pamout-code` connect `Homebrew Package Management` to `Large Language Models`?**
  _High betweenness centrality (0.244) - this node is a cross-community bridge._
- **Why does `Pamout LLM gateway` connect `Large Language Models` to `Homebrew Package Management`?**
  _High betweenness centrality (0.200) - this node is a cross-community bridge._
- **What connects `GLM-5.1`, `Gemma 4 31B`, `Formula/pamout-code.rb` to the rest of the system?**
  _4 weakly-connected nodes found - possible documentation gaps or missing edges._