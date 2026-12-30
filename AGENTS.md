# Agent instructions

## Development and review

Before implementation, read [CONTRIBUTING.md](CONTRIBUTING.md) and the [development guide](docs/development.md). Use the root shell, formatter, and checks with the committed lock. Keep the generic module free of NixOS options, so its tests keep running under a bare `lib.evalModules`. Leave merge and release approval to a human.

## Agent skills

Shared agent workflow conventions live in [petohorvath/meta](https://github.com/petohorvath/meta/tree/main/docs/agents) (`meta/docs/agents/` at the devnix-labs workspace root): [issue-tracker.md](https://github.com/petohorvath/meta/blob/main/docs/agents/issue-tracker.md), [triage-labels.md](https://github.com/petohorvath/meta/blob/main/docs/agents/triage-labels.md), and [domain.md](https://github.com/petohorvath/meta/blob/main/docs/agents/domain.md). Repository-specific settings:

- **Issue tracker**: GitHub Issues for `petohorvath/nixos-contracts`; PRs as a request surface: no.
- **Triage labels**: the five default triage roles (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`).
- **Domain docs**: single-context layout with root `GLOSSARY.md` and `docs/adr/`.
