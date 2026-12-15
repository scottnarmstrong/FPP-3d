module

public import FPP3.Braids.KineticVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Common short cuts when both times move
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {η v t' u' : ℝ} {D : BraidCost}

theorem moving_cuts (hr : 0 < r) (hr' : 3*r ≤ c) (hη : η ≤ r)
    (htu : u-t ∈ Icc c d) (htu' : u'-t' ∈ Icc c d)
    (ht : |t-t'| ≤ η) (hu : |u-u'| ≤ η) :
    u-t ∈ Icc (c/2) (2*d) ∧ u'-t ∈ Icc (c/2) (2*d) ∧ u'-t' ∈ Icc (c/2) (2*d) ∧
    ∃ s v : ℝ, t < s ∧ v < u' ∧ u-s ∈ Icc r (2*r) ∧ u'-s ∈ Icc r (2*r) ∧
      v-t ∈ Icc r (2*r) ∧ v-t' ∈ Icc r (2*r) := by
  obtain ⟨hl,hu'⟩ := htu
  obtain ⟨hl',hu''⟩ := htu'
  obtain ⟨ht₁,ht₂⟩ := abs_le.mp ht
  obtain ⟨hu₁,hu₂⟩ := abs_le.mp hu
  have m₁ := min_le_left u u'
  have m₂ := min_le_right u u'
  have M₁ := le_max_left t t'
  have M₂ := le_max_right t t'
  refine ⟨⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩,⟨by linarith,by linarith⟩,
    min u u'-r,max t t'+r,?_,?_,?_,?_,?_,?_⟩
  · rw [lt_sub_iff_add_lt,lt_min_iff]
    constructor <;> linarith
  · rw [← lt_sub_iff_add_lt,max_lt_iff]
    constructor <;> linarith
  · rcases min_choice u u' with h|h <;> rw [h] <;> constructor <;> linarith
  · rcases min_choice u u' with h|h <;> rw [h] <;> constructor <;> linarith
  · rcases max_choice t t' with h|h <;> rw [h] <;> constructor <;> linarith
  · rcases max_choice t t' with h|h <;> rw [h] <;> constructor <;> linarith

end FPP3
