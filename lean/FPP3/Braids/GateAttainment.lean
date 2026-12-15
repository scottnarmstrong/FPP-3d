module

public import FPP3.Braids.GateCosts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restricted minima as compact optimizations of the through price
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


theorem through_mem_gateCosts (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p : BraidSpace) (hx : x ∈ S) :
    throughPrice X ℓ p a x ∈ gateCosts X ℓ p a S := by
  obtain ⟨w,hw,h⟩ := throughPrice_witness hc hX hℓ p x ht
  have he : (Icc (0:ℚ) 1).EqOn w ((Icc 0 1).indicator w) :=
    fun _ hu => (indicator_of_mem hu w).symm
  refine ⟨_,action_regularTrack hX zero_le_one h,?_,?_⟩
  · rw [← he ht,hw]
    exact hx
  rw [← initialPrice_local ℓ p he]
  exact actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr zero_le_one)
    (right_mem_Icc.mpr zero_le_one) h he

theorem gateMinimum_attained (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p : BraidSpace) (hs : IsCompact S) (hn : S.Nonempty) :
    IsLeast (gateCosts X ℓ p a S) (gateMinimum X ℓ p a S) := by
  obtain ⟨x,hx,hl⟩ := hs.exists_isMinOn hn (throughPrice_continuous hX hℓ p a).continuousOn
  have hm : IsLeast (gateCosts X ℓ p a S) (throughPrice X ℓ p a x) := by
    refine ⟨through_mem_gateCosts hc hX hℓ ht p hx,?_⟩
    rintro v ⟨w,_,hw,hv⟩
    exact (hl hw).trans ((throughPrice_competitor hX hℓ p ht hv).trans_eq (sub_add_cancel _ _))
  rwa [gateMinimum,hm.csInf_eq]

theorem gateOptimum_exists (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p : BraidSpace) (hs : IsCompact S) (hn : S.Nonempty) :
    ∃ w, GateOptimum X ℓ p a S w := (gateMinimum_attained hc hX hℓ ht p hs hn).1

theorem gateMinimum_le_through (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p : BraidSpace) (hs : IsCompact S) (hx : x ∈ S) :
    gateMinimum X ℓ p a S ≤ throughPrice X ℓ p a x :=
  (gateMinimum_attained hc hX hℓ ht p hs ⟨_,hx⟩).2 (through_mem_gateCosts hc hX hℓ ht p hx)

theorem gateMinimum_le_action (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p : BraidSpace) (hs : IsCompact S) (hw : w a ∈ S)
    (ha : ActionLe X w (Icc 0 1) 0 1 D) :
    gateMinimum X ℓ p a S ≤ D + initialPrice ℓ p w :=
  (gateMinimum_le_through hc hX hℓ ht p hs hw).trans (throughPrice_competitor hX hℓ p ht ha)

theorem GateOptimum.through (hw : GateOptimum X ℓ p a S w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hs : IsCompact S) :
    throughPrice X ℓ p a (w a) = gateMinimum X ℓ p a S :=
  le_antisymm ((throughPrice_competitor hX hℓ p ht hw.2.2).trans_eq (sub_add_cancel _ _))
    (gateMinimum_le_through hc hX hℓ ht p hs hw.2.1)

end FPP3
