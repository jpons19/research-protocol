# AGENTS.md: collapse

Project rules on top of the global protocol (`.claude/protocol/GLOBAL.md`, synced from jpons19/research-protocol). GR core-collapse code `pycollapse` (Romero et al. 1996 formulation)
with an axion-field extension. Layout and usage: [README.md](README.md). Validation: [docs/validation.md](docs/validation.md).
Status: [studies/STATUS.md](studies/STATUS.md).

## Branches (overrides G5.2)

- `main`: the validated solver without axions (GitHub default branch).
- `axion`: long-lived branch for the axion field, the 1D campaigns (Phase A/B) and the paper. Day-to-day work happens here.
- `axion-kg` (GitHub) and `numba-kernels` (local): archived experiments (first Klein–Gordon runs, Numba kernels, ε sweeps). Do not build on them; the owner decides whether to merge or delete.
Do not create further branches without asking.

## Records

Bibliography: `paper/refs.bib`. Validations: `docs/validation.md` and `studies/results/numerics_study.md`.

## Campaigns

- Run studies from their directories with the repository root on `PYTHONPATH`; install with `pip install -e '.[campaigns,test]'`.
- Record for every job: commit, full arguments, input checksums, EOS, grid, seed, branch mapping, timings and flags.
- NPZ outputs and EOS tables (`eostables/`, LS180 via `scripts/get_eos_table.py`) stay out of git; derived CSVs are committed.
- Never infer dissipation from the kinetic term alone; transient outward energy is not explosion energy.

## Language

README and notes may stay in Spanish (G8 exception); code, comments, new commit messages and `paper/` in English.

## Tests

`make test` (runs `pytest`, ~3 s).
