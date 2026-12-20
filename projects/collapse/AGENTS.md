# AGENTS.md: collapse

Project rules on top of the global protocol (`.claude/protocol/GLOBAL.md`, synced from jpons19/research-protocol). GR core-collapse code `pycollapse` (Romero et al. 1996 formulation)
with an axion-field extension. Layout and usage: [README.md](README.md). Validation: [docs/validation.md](docs/validation.md).
Status: `studies/STATUS.md` *(to create: index of Phase A/B with links; today the state is spread over Phase-A.md, Phase-B.md, campaign-plan.md)*.

## Branches (overrides G5.2)

- `main`: the validated solver without axions.
- `axion`: long-lived branch for the axion field and the 1D campaigns (Phase A/B). Campaign work happens here.
- `numba-kernels`: performance experiment; merge or delete once decided.
Do not create further branches without asking.

## Campaigns

- Run studies from their directories with the repository root on `PYTHONPATH`; install with `pip install -e '.[campaigns,test]'`.
- Record for every job: commit, full arguments, input checksums, EOS, grid, seed, branch mapping, timings and flags.
- NPZ outputs and EOS tables (`eostables/`, LS180 via `scripts/get_eos_table.py`) stay out of git; derived CSVs are committed.
- Never infer dissipation from the kinetic term alone; transient outward energy is not explosion energy.

## Language

README and notes may stay in Spanish (G8 exception); code, comments, commit messages and `paper/` in English.

## Tests

`make test` (to add: wraps `pytest`, ~3 s).
