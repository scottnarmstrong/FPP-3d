module

public import FPP3.Braids.LowPrices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transplanting a minimizing suffix after matching the prices
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


theorem matched_departure (hY : RegularField Y) (hℓ : 0 ≤ ℓ)
    (ha : a ∈ Icc (0:ℚ) 1) (hw : Departs Y a x w) (p' : BraidSpace) :
    ∃ z, RegularTrack 0 1 z ∧ z a = x ∧ (Icc a 1).EqOn w z ∧
      ActionLe Y z (Icc 0 1) 0 1 (throughPrice Y ℓ p' a x - initialPrice ℓ p' z) := by
  obtain ⟨u,hu⟩ := arrivalPrice_witness hY.1 hY.2.1 hℓ p' x ha.1
  let v := pathSplice a u w
  have he : (Icc (0:ℚ) 1).EqOn v ((Icc 0 1).indicator v) :=
    fun _ hi => (indicator_of_mem hi v).symm
  have hb : (Icc a 1).EqOn w ((Icc 0 1).indicator v) := by
    intro i hi
    exact (pathSplice_right (hu.1.trans hw.1.symm) hi.1).symm.trans
      (he ⟨ha.1.trans hi.1,hi.2⟩)
  have hc := hu.join hw hY.1 ha
  refine ⟨_,action_regularTrack hY.2.1 zero_le_one hc,
    (hb (left_mem_Icc.mpr ha.2)).symm.trans hw.1,hb,?_⟩
  rw [← initialPrice_local ℓ p' he]
  exact actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr zero_le_one)
    (right_mem_Icc.mpr zero_le_one) hc he

theorem PriceMatch.suffix (hh : PriceMatch X Y ℓ p p' a T C)
    (hX : RegularField X) (hY : RegularField Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hℓ : 1 ≤ ℓ)
    (ha : a ∈ Icc (0:ℚ) 1) (ht : 0 ≤ T)
    (hw : FreeNear X ℓ p 0 w) (hw' : UniqueFree Y ℓ p' w') :
    (Icc a 1).EqOn w w' := by
  have hu := hw.through_eq hX.1 hX.2.1 hx hℓ ha
  have hp := hh.2.2 (w a) (Or.inl (by linarith only [hu,ht]))
  have hd := (hw.profiles hX.1 hX.2.1 hx hℓ ha).2.future hh.1
  obtain ⟨z,_,_,he,hz⟩ := matched_departure hY (zero_le_one.trans hℓ) ha hd p'
  have hg : FreeNear Y ℓ p' 0 z := by
    apply freeNear_of_action hy hℓ
    rw [add_zero,hh.2.1,←hu,←hp]
    exact hz
  exact he.trans ((hw'.2 z hg).mono (Icc_subset_Icc ha.1 le_rfl))

end FPP3
