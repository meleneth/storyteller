# Storyteller

A deterministic, AST-aware toolkit for curating noisy Git development histories into readable architecture, feature and bugfix narratives. AI is optional: humans and agents use the same CLI and machine-readable evidence.

## Rule 1: WE DO NOT OPERATE ON REVISIONS WITH FAILING TESTS

History curation must fail closed. The current source revision (the exact committed tip from which curation starts) must have a nonempty test suite and zero failing tests. Missing, empty, failed or unverifiable test results deny eligibility. Historical intermediate revisions need not pass; their failures may be precisely the noise being curated. No force or skip-test bypass. Read-only eligibility diagnostics may inspect failing revisions. Run explicitly configured tests in isolated checkouts. Preserve original refs and publish candidates on separate branches; the final Git tree must match the original tip exactly. Candidate test validation is a separate proposed safeguard.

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
