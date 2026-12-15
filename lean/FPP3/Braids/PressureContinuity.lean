module

public import FPP3.Braids.PairPressure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A dense supremum dominates every pair of tested endpoints
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ}
    {δ ε H Q c d s r θ : ℝ}
variable {X : Setting 2} {a b C n D R W : ℝ} {i j : ℕ} {l : ℤ}
    {p : CubePair 2} {v : Pt 2 × Pt 2 → ℝ} {u w : Pt 2}
    {k k' : BraidLabel}

theorem le_pairPressure (s Q R : ℝ) (hv : Continuous v) (hu : u ∈ p.first) (hw : w ∈ p.second) :
    ENNReal.ofReal (exp (R * (s-v (u,w)) / Q)) ≤ pairPressure s Q R p v := by
  let G := fun z : p.first × p.second =>
    ENNReal.ofReal (exp (R * (s-v (z.1.val,z.2.val)) / Q))
  have hc : Continuous (fun z : p.first × p.second => (z.1.val,z.2.val)) :=
    (continuous_subtype_val.comp continuous_fst).prodMk
      (continuous_subtype_val.comp continuous_snd)
  have hg : Continuous G :=
    ENNReal.continuous_ofReal.comp
      ((continuous_const.mul (continuous_const.sub (hv.comp hc))).div_const _).rexp
  have hh : pairDense p ⊆ {z | G z ≤ pairPressure s Q R p v} := by
    intro z hz
    exact le_iSup (fun d : pairDense p => G d.val) (⟨z,hz⟩ : pairDense p)
  exact closure_minimal hh (isClosed_le hg continuous_const)
    (pairDense_dense p (⟨u,hu⟩,⟨w,hw⟩))

end FPP3
