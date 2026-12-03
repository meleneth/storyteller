# Storyteller

A deterministic, AST-aware toolkit for curating noisy Git development histories into readable architecture, feature and bugfix narratives. AI is optional: humans and agents use the same CLI and machine-readable evidence.

## Rule 1: WE DO NOT OPERATE ON REVISIONS WITH FAILING TESTS

History curation must fail closed. Every source revision in scope and every synthesized revision must have a passing configured test suite, tied to its exact commit and test configuration. Missing, skipped, failed or unverifiable results are not passing results. No force or skip-test bypass. Read-only diagnostics needed to establish eligibility may inspect failing revisions; no curation or rewriting is allowed. Tests must run in isolated checkouts, with explicit operator-approved commands. Preserve original refs; publish only a verified candidate on a separate branch. The final Git tree must match the original tip exactly.

## Analysis

Index Git commits, parent edges, paths, blobs, and structural entities using language-specific parser adapters. Cache parsing by blob identity and parser configuration. Record author and committer timestamps separately; Git does not store filesystem mtimes. Derive per-file and per-entity change timelines from actual changes, retaining topology even when clocks disagree.

Compute file/symbol heatmaps, temporal co-change, overlap, revision lifetimes, supersession and construction episodes. Distinguish facts from inferred identity, coupling and candidate groups. Repeated overwrites within a construction burst are evidence of development noise, not proof of safe removal. Retain unparsed material and report parser errors rather than dropping changes.

## CLI roadmap

- index RANGE: build a structural history index
- heatmap RANGE: file/entity change intensity
- episodes RANGE: temporal construction bursts
- overlap COMMIT COMMIT: shared changed entities
- trace SYMBOL: entity history
- survival RANGE: surviving and superseded changes
- plan RANGE: propose explicit, reviewable curation operations
- apply PLAN: construct a gated candidate history
- verify SOURCE CANDIDATE: check trees, provenance and test evidence

All commands should have stable JSON output, useful human output, explicit errors and deterministic ordering. No AI dependency. No general-case semantic correctness claim.

## Development

Install Ruby and Bundler, then run:

```sh
bundle install
bundle exec rspec
bundle exec rake
bundle exec ruby exe/storyteller --help
```

The initial scaffold intentionally contains failing acceptance contracts for unimplemented commands. Do not mark them pending or weaken them to make the suite green. Storyteller cannot curate its own initial history under Rule 1. No automatic GitHub builds.
