# Cognix Workflows

A collection of reusable shell-command workflows for [Cognix](https://cognix.khulnasoft.com),
plus the tooling that packages them for Rust and TypeScript consumers.

Workflows are defined as YAML files under [`specs/`](specs/), organized by
tool or topic (e.g. `git/`, `docker/`, `npm/`). See
[FORMAT.md](FORMAT.md) for the file format specification.

## Repository layout

```
specs/            YAML workflow definitions (source of truth)
workflow-types/   cognix-workflows-types: Workflow/Argument/Shell types
workflows/        cognix-workflows: embeds specs and exposes workflows()
build_ts/         TypeScript/webpack bundle exposing the same specs to JS
script/           bootstrap and presubmit helper scripts
FORMAT.md         Workflow YAML format documentation
Makefile          Common build/test/lint targets
```

## Rust usage

The `cognix-workflows` crate exposes:

```rust
use cognix_workflows::workflows;

let all = workflows(); // Vec<cognix_workflows_types::Workflow>
```

At build time, `workflows/build.rs` validates every spec under `specs/` and
generates `src/specs.rs`, which embeds each YAML file via `include_str!`.
Workflows are parsed from YAML lazily on first call.

## TypeScript usage

`build_ts/` bundles the same specs into `dist/cognix-workflows.js` using
webpack and `yaml-loader`:

```sh
cd build_ts
npm install
npm run build
```

## Development

```sh
make build   # build TS bundle + Rust workspace
make test    # cargo test
make lint    # cargo fmt + clippy + tests (mirrors script/presubmit)
make clean   # remove build artifacts
```

Or run the presubmit checks directly:

```sh
./script/presubmit
```

## License

Apache-2.0 — see [LICENSE](LICENSE). (`build_ts/package.json` declares MIT for
the TypeScript bundle.)
