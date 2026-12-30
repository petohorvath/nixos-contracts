# Agent instructions

## Development and review

Before implementation, read [CONTRIBUTING.md](CONTRIBUTING.md) and the [development guide](docs/development.md). Use the root shell, formatter, and checks with the committed lock. Keep the generic module free of NixOS options, so its tests keep running under a bare `lib.evalModules`. Leave merge and release approval to a human.

## Agent skills

Shared agent workflow conventions live in `../meta/docs/agents/` in the devnix-labs workspace (`issue-tracker.md`, `triage-labels.md`, `domain.md`). Repository-specific settings:

- **Issue tracker**: GitHub Issues for `petohorvath/nixos-contracts`; PRs as a request surface: no.
- **Triage labels**: the five default triage roles (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`).
- **Domain docs**: single-context layout with root `GLOSSARY.md` and `docs/adr/`.
