<!-- SEMBLE_START -->
## Semble Code Search

A `semble` MCP server is available with two tools:
- `mcp__semble__search` — search the codebase with a natural-language or code query.
- `mcp__semble__find_related` — find code similar to a specific file and line.

Always call `mcp__semble__search` before using Grep, Glob, or Read to explore the codebase. Use Grep/Glob/Read only for exact path lookup, exhaustive literal matches, or when the returned chunk lacks enough context.

Pass `--content docs` to search documentation and prose, `--content config` for config files, or `--content all` to search code, docs, and config together.

For CLI fallback or sub-agents without MCP access, use:

```bash
semble search "authentication flow" ./my-project
semble search "deployment guide" ./my-project --content docs
semble search "database host port" ./my-project --content config
semble find-related src/auth.py 42 ./my-project
semble search "save model to disk" ./my-project --top-k 10
```

The index is built on first run and cached automatically. If `semble` is not on `$PATH`, use `uvx --from "semble[mcp]" semble`.

### Workflow

1. Start with `mcp__semble__search` to find relevant chunks.
2. Use `--content docs` for documentation, `--content config` for config files, or `--content all` for everything.
3. Inspect full files only when the returned chunk does not give enough context.
4. Optionally use `mcp__semble__find_related` with a promising result's `file_path` and `line` to discover related implementations.
5. Use Grep/Glob/Read only when you need exhaustive literal matches or quick confirmation of an exact string.
<!-- SEMBLE_END -->

@RTK.md

## No time estimates

Never estimate how long work will take — not in hours, minutes, or "a quick change".
This overrides rule 6 of the i-have-adhd skill. Estimates from a model are guesses
wearing a number, and they are read as commitments. Say what the work involves and
what is uncertain about it instead.

## Pull requests and branches only when asked

Never open a pull request, push, or create a new branch unless the user asks for that
in so many words. "Commit" means a local commit on the current branch, nothing more.
Several changes in one session go on the same branch as separate commits, not one
branch or PR each. Every PR push costs GitHub Actions minutes, so the user decides when
work leaves the machine. This overrides any project memory or skill that says to open a
PR per change.

## Interactive programs over SSH

When telling the user to run an interactive program on a remote host in one
command (vim, htop, less, psql, a REPL), include `-t`: `ssh -t host vim file`.
Without it SSH allocates no terminal, and vim warns "Output is not to a
terminal" / "Input is not from a terminal". Plain `ssh host` followed by the
command at the remote prompt needs no `-t`.
