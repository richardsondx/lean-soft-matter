# lean-soft-matter

[![Lean](https://github.com/richardsondx/lean-soft-matter/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-soft-matter/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Soft matter physics in Lean. The library builds the recorded problem-level layer of soft matter: the packing fraction is recorded as n * v / V, the isostatic contact number is recorded as 2 * d, the ideal chain mean square end-to-end size is recorded as N * b^2, the shear modulus near jamming is recorded as k * (phi - phiJ), and the mean square displacement is recorded as 6 * D * t. It proves packing fraction positivity and doubling, isostatic count positivity and the zero excess at the isostatic point, ideal chain size positivity and doubling, the shear modulus zero, positivity, and growth laws, and diffusion positivity and doubling. It states the jamming and random close packing class, the glass transition class, and the entangled polymer class as recorded schema forms with named parameters. No jamming, glass, or entanglement result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: packing and jamming algebra, ideal chain algebra, and diffusion algebra, with the collective layer as recorded schema forms. Physlib holds zero files on soft matter. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on jamming, soft matter, colloids, polymers, the glass transition, granular flow, and random close packing. The granular hits in Mathlib are the phrase granular typeclasses in algebra files, a different sense of the word. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: jamming 0 files in Physlib, 0 in Mathlib. Soft matter 0 and 0. Colloid 0 and 0. Polymer 0 and 0. Glass transition 0 and 0. Granular 0 and 4, and the four Mathlib hits are the phrase granular typeclasses in algebra order files and a heartbeat utility. Random close packing 0 and 0. No Physlib or Mathlib file holds a packing, a jammed solid, or a polymer chain.

## What Lean has checked

Eleven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `packingFraction_pos` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the packing fraction is positive at positive data. The positivity of n, of v, and of V are hypotheses of the theorem.
- `packingFraction_double_n` in [lean/SoftMatter.lean](lean/SoftMatter.lean): doubling the particle count doubles the packing fraction. The total volume is nonzero, a hypothesis of the theorem.
- `isostaticZ_pos` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the isostatic contact number is positive in positive dimension. The positivity of d is a hypothesis of the theorem.
- `excessZ_eq_zero_at_isostatic` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the excess contact count vanishes at the isostatic point. The isostatic fact z = 2 * d is a hypothesis of the theorem.
- `meanSqEndToEnd_pos` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the ideal chain mean square end-to-end size is positive at positive data. The positivity of N and of b are hypotheses of the theorem.
- `meanSqEndToEnd_double_N` in [lean/SoftMatter.lean](lean/SoftMatter.lean): doubling the segment count doubles the ideal chain mean square end-to-end size.
- `shearModulus_eq_zero_at_jamming` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the shear modulus vanishes at the jamming fraction.
- `shearModulus_pos_above` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the shear modulus is positive above jamming. The positivity of k and the order fact phiJ < phi are hypotheses of the theorem.
- `shearModulus_mono` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the shear modulus grows with the packing fraction. The positivity of k and the order fact phi1 < phi2 are hypotheses of the theorem.
- `msd_pos` in [lean/SoftMatter.lean](lean/SoftMatter.lean): the mean square displacement is positive at positive data. The positivity of D and of t are hypotheses of the theorem.
- `msd_double_t` in [lean/SoftMatter.lean](lean/SoftMatter.lean): doubling the time doubles the mean square displacement.

Three statements sit in the same file, stated and not proved:

- `JammingStatement`: a recorded schema form of the jamming and random close packing class, Commons PC-000531 area. `JammingPoint` is a parameter that marks a packing fraction as a jamming point of a hard particle packing. The schema says a jamming fraction strictly between 0 and 1 exists in the recorded class.
- `GlassTransitionStatement`: a recorded schema form of the glass transition class, Commons PC-000550 area. `GlassTransition` is a parameter that marks a temperature value as a glass transition point. The schema says a positive transition temperature exists in the recorded class.
- `PolymerDynamicsStatement`: a recorded schema form of the entangled polymer dynamics class, Commons PC-000541 and PC-000564 area. `EntangledRelaxation` is a parameter that marks a time value as a relaxation time of an entangled melt. The schema says a positive relaxation time exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded packing class: packing fraction positivity and doubling.
- The jamming contact algebra: isostatic count positivity, and the zero excess at the isostatic point.
- The ideal chain class: mean square end-to-end size positivity and doubling.
- The shear modulus law near jamming: zero at jamming, positivity above, and growth in phi.
- The diffusion class: mean square displacement positivity and doubling.
- Recorded schema forms, in Lean, of the jamming class, the glass transition class, and the entangled polymer class.

## What this project does not claim

- It does not define random close packing and it does not predict a packing fraction value.
- It does not settle the Gardner transition or the ideal glass transition. Both are GAP items.
- It does not build a packing, a glass, or a melt as a physical system.
- It does not build a flow rule for granular media.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build SoftMatter
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/SoftMatter.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on jamming, soft matter, colloids, polymers, the glass transition, granular flow, and random close packing. Mathlib holds no soft matter physics, and its granular hits are a typeclass phrase. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-y4.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-soft-matter,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-soft-matter: Soft matter physics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-soft-matter}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
