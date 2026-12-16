module

public import FPP3.Track.Window
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite family of simultaneous controls, without measurability assumptions
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

variable {X Y : RationalField} {p q x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

/-- Outer bounds are sufficient, including for sets indexed by arbitrary endpoints. -/
theorem track_union_bound {ι : Type} [Fintype ι] {P : RationalField → Prop}
    (A : ι → RationalField → Prop)
    (h : ∀ i, (ν : Measure RationalField).real {X | ¬ A i X} ≤ B)
    (hp : ∀ X, (∀ i, A i X) → P X) :
    (ν : Measure RationalField).real {X | ¬ P X} ≤ (Fintype.card ι : ℝ) * B := by
  let D := fun i => {X | ¬ A i X}
  have he : {X | ¬ P X} ⊆ ⋃ i, D i := by
    intro X hX
    by_contra h'
    exact hX (hp X fun i => Classical.byContradiction fun hx => h' (mem_iUnion.mpr ⟨i,hx⟩))
  refine (measureReal_mono he).trans ((measureReal_iUnion_fintype_le D).trans ?_)
  refine (Finset.sum_le_sum (s := Finset.univ) fun i _ => h i).trans ?_
  simp

theorem track_pair_bound {P : RationalField → Prop}
    (A : Fin N → Fin N → RationalField → Prop)
    (h : ∀ i j, (ν : Measure RationalField).real {X | ¬ A i j X} ≤ B)
    (hp : ∀ X, (∀ i j, A i j X) → P X) :
    (ν : Measure RationalField).real {X | ¬ P X} ≤ (N:ℝ)^2 * B := by
  have he := track_union_bound (fun p : Fin N × Fin N => A p.1 p.2)
    (fun p => h p.1 p.2) (fun X hX => hp X (fun i j => hX (i,j)))
  simpa only [Fintype.card_prod,Fintype.card_fin,Nat.cast_mul,sq] using he

end FPP3
