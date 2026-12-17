# Contributing to the MDRS Language Server

## Setup

You need [Bun](https://bun.sh). `bun.lock` is the only lockfile.

```sh
bun install    # dependencies, commitlint and the git hooks
```

## Build and test

```sh
bun run check      # Biome lint and format check, then the type check
bun run test       # unit and integration tests
bun run coverage   # tests with coverage
bun run build      # compile to dist/
```

`run.toml` wraps the same commands for [`run`](https://github.com/farhnkrnapratma/easyutils): `run verify` runs the check and the coverage.

## Repository layout

```
src/server.ts      LSP connection and request handlers
src/analyzer.ts    parsing and diagnostics
src/completion.ts, hover.ts, navigation.ts, structure.ts, highlight.ts   editor features
src/expr/          the expression language
src/cli.ts         the mdrs-language-server command
test/              Bun tests
```

## Submitting changes

- Branch from `develop` as `feature/<name>` or `bugfix/<name>`. The repository uses [git-flow-next](https://git-flow.sh/), and `main` only receives releases and hotfixes.
- Write commit messages in the [Conventional Commits](https://www.conventionalcommits.org) format and sign them off with `git commit -s`. The `commit-msg` hook checks both.
- Keep `bun run check && bun run coverage` passing.

## Reporting security issues

Do not open a public issue for a vulnerability. See [SECURITY.md](SECURITY.md).
