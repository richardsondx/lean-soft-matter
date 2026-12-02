import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-soft-matter, Tier 1 pilot

This library builds the recorded problem-level layer of
soft matter physics in Lean: packing fraction algebra,
the recorded isostatic contact count of jamming, ideal
chain polymer size algebra, the recorded shear modulus
law near jamming, and the recorded diffusion law. It
states the jamming and random close packing class, the
glass transition class, and the entangled polymer class
as recorded schema forms in the same file.

The proved layer is elementary real algebra in a
recorded finite class. The packing fraction is recorded
as n * v / V, and this file proves its positivity and
its doubling in n. The isostatic contact number in
dimension d is recorded as 2 * d, and this file proves
its positivity and that the recorded excess contact
count z - 2 * d vanishes at the isostatic point. The
ideal chain mean square end-to-end size is recorded as
N * b^2, and this file proves its positivity and its
doubling in N. The shear modulus near jamming is
recorded as k * (phi - phiJ), and this file proves it
vanishes at phi = phiJ, is positive above jamming, and
grows with phi. The mean square displacement is
recorded as 6 * D * t, and this file proves its
positivity and its doubling in t.

The stated layer is the collective layer. The jamming
and random close packing class (Commons PC-000531 and
PC-000532 area), the glass transition class (Commons
PC-000550 area), and the entangled polymer dynamics
class (Commons PC-000541 and PC-000564 area) are stated
as recorded schema forms with named parameters. Each
one is labelled a recorded schema form in its
docstring. No jamming, glass, or entanglement result
of that layer is proved here. That layer is the GAP
step.

Physlib holds zero files on jamming, soft matter,
colloids, polymers, the glass transition, granular
flow, and random close packing. The granular hits in
Mathlib are the phrase granular typeclasses in algebra
files, a different sense of the word. Mathlib holds no
soft matter physics. The audit is in the expansion run
workspace, file evidence/audit-y4.txt.

The OpenRSI problem classes this library records: the
soft matter Commons field, 23 problems, with
PC-000531 (random close packing of hard spheres),
PC-000532 (the Gardner transition), PC-000533 (ductile
and brittle yielding), PC-000536 (granular rheology
near arrest), PC-000541 (shear banding in entangled
polymers), PC-000550 (the ideal glass transition), and
PC-000564 (entangled comb melt relaxation) as the
named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the collective classes. It does not prove them.
GAP.md names each gap.
-/

namespace SoftMatter

/-- The recorded packing fraction: n * v / V, with
particle count n, particle volume v, and total volume
V. -/
noncomputable def packingFraction (n v V : ℝ) : ℝ :=
  n * v / V

/-- The recorded isostatic contact number in dimension
d: 2 * d. -/
def isostaticZ (d : ℝ) : ℝ := 2 * d

/-- The recorded excess contact count: z - 2 * d, with
contact number z and dimension d. -/
def excessZ (z d : ℝ) : ℝ := z - 2 * d

/-- The recorded ideal chain mean square end-to-end
size: N * b^2, with segment count N and segment length
b. -/
def meanSqEndToEnd (N b : ℝ) : ℝ := N * b ^ 2

/-- The recorded shear modulus near jamming:
k * (phi - phiJ), with modulus coefficient k, packing
fraction phi, and jamming fraction phiJ. -/
def shearModulus (k phi phiJ : ℝ) : ℝ := k * (phi - phiJ)

/-- The recorded mean square displacement in the
diffusive class: 6 * D * t, with diffusion constant D
and time t. -/
def msd (D t : ℝ) : ℝ := 6 * D * t

/-- A recorded schema form of the jamming and random
close packing class. `JammingPoint` is a parameter:
`JammingPoint phi` marks the packing fraction phi as a
jamming point of a hard particle packing, in the sense
of the random close packing area of Commons PC-000531.
The schema says a jamming fraction strictly between 0
and 1 exists in the recorded class. The packing itself,
and the value of the random close packing fraction,
are not built here. That layer is the GAP step. This
file does not prove this statement. -/
def JammingStatement (JammingPoint : ℝ → Prop) :
    Prop :=
  ∃ phi : ℝ, JammingPoint phi ∧ 0 < phi ∧ phi < 1

/-- A recorded schema form of the glass transition
class. `GlassTransition` is a parameter:
`GlassTransition T` marks the temperature value T as a
glass transition point, in the sense of the ideal
glass area of Commons PC-000550. The schema says a
positive transition temperature exists in the recorded
class. The transition itself, equilibrium or dynamic,
is not built here. That layer is the GAP step. This
file does not prove this statement. -/
def GlassTransitionStatement
    (GlassTransition : ℝ → Prop) : Prop :=
  ∃ T : ℝ, GlassTransition T ∧ 0 < T

/-- A recorded schema form of the entangled polymer
dynamics class. `EntangledRelaxation` is a parameter:
`EntangledRelaxation tau` marks the time value tau as
a relaxation time of an entangled polymer melt, in the
sense of the area of Commons PC-000541 and PC-000564.
The schema says a positive relaxation time exists in
the recorded class. The relaxation spectrum itself is
not built here. That layer is the GAP step. This file
does not prove this statement. -/
def PolymerDynamicsStatement
    (EntangledRelaxation : ℝ → Prop) : Prop :=
  ∃ tau : ℝ, EntangledRelaxation tau ∧ 0 < tau

/-- The packing fraction is positive at positive data.
The positivity of n, of v, and of V are hypotheses of
the theorem. -/
theorem packingFraction_pos {n v V : ℝ} (hn : 0 < n)
    (hv : 0 < v) (hV : 0 < V) :
    0 < packingFraction n v V := by
  unfold packingFraction
  positivity

/-- Doubling the particle count doubles the packing
fraction. The total volume is nonzero, a hypothesis of
the theorem. -/
theorem packingFraction_double_n {n v V : ℝ}
    (hV : V ≠ 0) :
    packingFraction (2 * n) v V
      = 2 * packingFraction n v V := by
  have h1 : (2 * n) * v = 2 * (n * v) := by ring
  unfold packingFraction
  rw [h1, mul_div_assoc]

/-- The isostatic contact number is positive in
positive dimension. The positivity of d is a
hypothesis of the theorem. -/
theorem isostaticZ_pos {d : ℝ} (hd : 0 < d) :
    0 < isostaticZ d := by
  unfold isostaticZ
  linarith

/-- The excess contact count vanishes at the isostatic
point. The isostatic fact z = 2 * d is a hypothesis of
the theorem. -/
theorem excessZ_eq_zero_at_isostatic {z d : ℝ}
    (h : z = 2 * d) : excessZ z d = 0 := by
  unfold excessZ
  rw [h]
  ring

/-- The ideal chain mean square end-to-end size is
positive at positive data. The positivity of N and of
b are hypotheses of the theorem. -/
theorem meanSqEndToEnd_pos {N b : ℝ} (hN : 0 < N)
    (hb : 0 < b) : 0 < meanSqEndToEnd N b := by
  unfold meanSqEndToEnd
  positivity

/-- Doubling the segment count doubles the ideal chain
mean square end-to-end size. -/
theorem meanSqEndToEnd_double_N (N b : ℝ) :
    meanSqEndToEnd (2 * N) b
      = 2 * meanSqEndToEnd N b := by
  unfold meanSqEndToEnd
  ring

/-- The shear modulus vanishes at the jamming
fraction. -/
theorem shearModulus_eq_zero_at_jamming (k phiJ : ℝ) :
    shearModulus k phiJ phiJ = 0 := by
  unfold shearModulus
  simp

/-- The shear modulus is positive above jamming. The
positivity of k and the order fact phiJ < phi are
hypotheses of the theorem. -/
theorem shearModulus_pos_above {k phi phiJ : ℝ}
    (hk : 0 < k) (h : phiJ < phi) :
    0 < shearModulus k phi phiJ := by
  unfold shearModulus
  exact mul_pos hk (sub_pos.mpr h)

/-- The shear modulus grows with the packing fraction:
at fixed k positive and fixed phiJ, a larger phi gives
a larger modulus. The positivity of k and the order
fact phi1 < phi2 are hypotheses of the theorem. -/
theorem shearModulus_mono {k phi1 phi2 phiJ : ℝ}
    (hk : 0 < k) (h : phi1 < phi2) :
    shearModulus k phi1 phiJ < shearModulus k phi2 phiJ := by
  unfold shearModulus
  exact mul_lt_mul_of_pos_left (sub_lt_sub_right h phiJ) hk

/-- The mean square displacement is positive at
positive data. The positivity of D and of t are
hypotheses of the theorem. -/
theorem msd_pos {D t : ℝ} (hD : 0 < D) (ht : 0 < t) :
    0 < msd D t := by
  unfold msd
  positivity

/-- Doubling the time doubles the mean square
displacement. -/
theorem msd_double_t (D t : ℝ) :
    msd D (2 * t) = 2 * msd D t := by
  unfold msd
  ring

end SoftMatter

#print axioms SoftMatter.packingFraction_pos
#print axioms SoftMatter.packingFraction_double_n
#print axioms SoftMatter.isostaticZ_pos
#print axioms SoftMatter.excessZ_eq_zero_at_isostatic
#print axioms SoftMatter.meanSqEndToEnd_pos
#print axioms SoftMatter.meanSqEndToEnd_double_N
#print axioms SoftMatter.shearModulus_eq_zero_at_jamming
#print axioms SoftMatter.shearModulus_pos_above
#print axioms SoftMatter.shearModulus_mono
#print axioms SoftMatter.msd_pos
#print axioms SoftMatter.msd_double_t
