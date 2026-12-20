# AGENTS.md: ns-thermal-catalogue

Project rules on top of the global protocol (`.claude/protocol/GLOBAL.md`, synced from jpons19/research-protocol). Curated catalogue of thermally emitting neutron stars with a
source-by-source literature audit. Layout: [README.md](README.md). Status: [docs/ns_thermal_literature_audit.md](docs/ns_thermal_literature_audit.md)
and [PROVENANCE.md](PROVENANCE.md). Source review follows the `source-audit` skill.

## Records

Bibliography: `docs/ns_thermal_references.bib` and `data/references.csv`. Source checks: `docs/ns_thermal_literature_audit.md`. Validation: `make test`.

## Data rules

- `data/measurements.csv`, `sources.csv`, `references.csv`, `web_*.json` and `raw/` are imported evidence: never overwrite a published row to express a review preference.
- Review decisions live in `data/review_decisions.json` and the audit, with explicit provisional status.
- Review envelopes are selections across interpretations, not statistical confidence regions. P20 and the Ioffe web table often inherit the same fits; do not count them as independent. Characteristic, remnant and display ages keep their distinct meanings.
- `legacy/` is a historical snapshot: not synchronized with current decisions; do not edit.

## Reviewing a source

1. Read the audit section and verify its primary references.
2. Record accepted alternatives, excluded values and reasons in the audit.
3. Update `data/review_decisions.json`; preserve original measurements.
4. Update export, plotting and HTML synchronization as needed.
5. `make rebuild && make test` (`scripts/rebuild.py`, then `scripts/validate_project.py`); inspect figure and HTML before committing.

## Publishing

`docs/` is the GitHub Pages root (`docs/index.html`, `.nojekyll`; Settings → Pages → branch `main`, folder `/docs`). Generated figures are tracked on purpose. `docs/project_readme.md` is a copy of `README.md` made by `rebuild.py`; edit only the README.
