module

public import FPP3.Track.Bill
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact attainment of the whole-block bill
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

/-- Finite concatenation uses just rational two-piece attainment. -/
theorem trackBill_min (hc : RationalComposes X) (hw : 0 < W)
    (hM : 1 ≤ M) (x y : BraidSpace) :
    ∃ p : ℕ → BraidSpace, p 0 = x ∧ p M = y ∧
      trackBill X W p M = trackCost X W 0 M x y := by
  induction M,hM using Nat.le_induction generalizing y with
  | base =>
    refine ⟨fun i => if i=0 then x else y,by simp,by simp,?_⟩
    simp [trackBill]
  | succ k hk ih =>
    obtain ⟨z,hz⟩ := trackCost_split hc hw hk (Nat.lt_succ_self k) x y
    obtain ⟨p,hp₀,hpk,hp⟩ := ih z
    let q : ℕ → BraidSpace := fun i => if i ≤ k then p i else y
    have he (i) (hi : i ≤ k) : q i = p i := ite_eq_left hi
    have hy : q (k+1) = y := ite_eq_right (Nat.not_succ_le_self k)
    refine ⟨q,(he _ (Nat.zero_le _)).trans hp₀,hy,?_⟩
    rw [trackBill_succ,trackBill_congr X W he,hp,he k le_rfl,hpk,hy,hz]

end FPP3
