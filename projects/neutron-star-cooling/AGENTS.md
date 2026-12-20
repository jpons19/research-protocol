# AGENTS.md: neutron-star-cooling

Project rules on top of the global protocol (`.claude/protocol/GLOBAL.md`, synced from jpons19/research-protocol). Non-magnetic NS cooling solver, five CompOSE EOS, reproducible examples
and a review article draft. Layout: [README.md](README.md). Status: [CHANGELOG.md](CHANGELOG.md) (code and data snapshots); article state in [docs/article/EDITORIAL_NOTES.md](docs/article/EDITORIAL_NOTES.md).

## Records

Bibliography: `docs/article/references.bib` (verification status in `docs/article/EDITORIAL_NOTES.md`). Validations: `docs/VALIDATION.md` and `docs/REPRODUCIBILITY.md`.

## Reference choices

Target 1.4 M☉, B = 0, Gudmundsson envelope, pairing models 7/12/8, initial uniform T<sub>∞</sub> = 10¹⁰ K, mesh C, max relative cell temperature change 1.25 %. See each `reference/settings.json`.

## Tests

- Run the affected area's tests and its quick run; if output tables change, check their consumers.
- Benchmarks (`-m benchmark`) when EOS, TOV or reference data change; the slow convergence test when mesh or spatial discretization changes.
- A push or merge with no code changes needs only a tree comparison.
- References are refreshed per the `numerical-experiment` skill (run into `results/`, compare at rtol 1e-10, then replace).

## Physics

- Keep separate labels for FM79, Yakovlev–Levenfish 1995, Yakovlev et al. 2001, Bottaro et al. 2024 and Shternin et al. 2018. Do not equate Dirac and Landau masses. Do not interpret the PBF default as a recommendation.
- Observational comparisons use a frozen, dated table (see ns-thermal-catalogue); magnetars/high-B objects are excluded from the B = 0 sample.

## Third-party data

CompOSE EOS tables live in `code/eos/` with their provider README and notices, bytes unmodified (G2.5). Reader masks (BSk25/26 rows) apply only in code.

## Branches

`main` only. `axion-envelope` (GitHub) is archived: superseded by the separate repository `axion-envelope-ns`; do not build on it.

## Commands

`make test` (fast suite), `make quick` (1000-yr run), `make plots`, `make paper`. Environment: Python 3.12 `.venv` with `code/requirements.txt`.
