# AGENTS.md: PINNs

Project rules on top of the global protocol (`.claude/protocol/GLOBAL.md`, synced from jpons19/research-protocol). Layout: [README.md](README.md). Status: [docs/ROADMAP.md](docs/ROADMAP.md);
results in [docs/EXPERIMENTS.md](docs/EXPERIMENTS.md). Runs follow the `numerical-experiment` skill.
*Agreed with the project owner on 19 December 2026.*

## Scope

Exploration and proof of concept: test PINNs on simple PDEs and record accuracy, cost and network structure. Not yet a paper project; prefer small, clear experiments over general frameworks.

## Code

1. **One implementation.** Problems, references, models, losses and training live in `pinns/`. Scripts and notebooks import from it and do not copy solver logic.
2. **iMac:** PyTorch 2.2.2 on Python 3.12 (`requirements-intel-mac.txt`). Device chosen by a parameter; no CUDA- or MPS-only paths.
3. Report the relative L² error on a fixed evaluation grid separate from the training points, and the training loss separately.
4. When reproducing a method from a paper, state what was implemented exactly and what was adapted.

## Results

- Cited results are regenerated only on purpose; the change goes in the commit and in `docs/EXPERIMENTS.md`.
- No model checkpoints or large arrays in git unless agreed.

## Overrides

None.
