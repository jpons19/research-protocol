# AGENTS.md: conformal-gravity

Project rules on top of the global protocol (`.claude/protocol/GLOBAL.md`, synced from jpons19/research-protocol). Research project on Mannheim's conformal gravity and neutron stars.
Status (single progress document): [docs/project_summary.html](docs/project_summary.html) — read it before starting.

## Physics rules agreed with the owner

- At every step, compare each new function, equation or solution with its GR counterpart.
- Check the trace identity and the Bianchi identity (`src/r6_generic_S_system.py`) along every solution.
- State physical conclusions through gauge-invariant quantities (1+γ, null geodesics, proper masses). Remember the residual conformal map of Mannheim gauge (Phase A step 2).
- Use an EOS that becomes traceless as S → 0 (e.g. free neutron gas with m<sub>n</sub> = hS). The K = 100, Γ = 2 polytrope is NOT conformally consistent here.

## Code and files

- Derivations are runnable scripts in `src/` that print their checks (residuals 0 or round-off). Shared geometry in `src/cg_geometry.py`. Figures in `figures/`, data in `data/`.
- `docs/equations_*.md` are reference appendices with explicit equations, not progress notes.
- At the end of each step update in `docs/project_summary.html`: status box, result section (A1, A2, …), caveats, conclusions, workplan tags (section 6) and session log. Step notes go into its log, not separate files.

## Records

References and reading levels: section 8 of `docs/project_summary.html`; validations and step notes: its session log (section 7). No separate `docs/REFERENCES.md` or `docs/VERIFICATION_LOG.md`.

## Conventions

Signature (−,+,+,+). Bach<sub>ab</sub> = ∇<sup>c</sup>∇<sup>d</sup>C<sub>acbd</sub> + ½R<sup>cd</sup>C<sub>acbd</sub>; δ(∫√−g C²)/δg<sub>ab</sub> = −4√−g Bach<sup>ab</sup>; Mannheim's W = −2 Bach.
S = S<sub>0</sub> gauge: G + ℓ² Bach + Λ = 8πG<sub>eff</sub> T with 8πG<sub>eff</sub> = −6/S<sub>0</sub>², ℓ² = 48α<sub>g</sub>/S<sub>0</sub>², m<sub>2</sub>² = −2/ℓ². Mannheim gauge: ds² = −B dt² + dr²/B + r² dΩ² (needed where S = 0).

## Overrides

None. (The next task lives in the status document's decision box, not here.)
