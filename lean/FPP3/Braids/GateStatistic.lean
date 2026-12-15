module

public import FPP3.Braids.GatePowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extremal values of bounded statistics at constrained optima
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
variable {A : RationalTrajectory → ℝ} {σ θ : ℝ}


theorem real_infimum_support {S : Set ℝ} (hn : S.Nonempty) (hb : BddBelow S)
    (h : ∀ t ∈ S, D ≤ θ*t + K) : D ≤ θ*sInf S + K := by
  rcases le_or_gt θ 0 with ht|ht
  · obtain ⟨x,hx⟩ := hn
    exact (h x hx).trans (add_le_add (mul_le_mul_of_nonpos_left (csInf_le hb hx) ht) le_rfl)
  have he : (D-K)/θ ≤ sInf S := by
    refine le_csInf hn fun x hx => (div_le_iff₀ ht).mpr ?_
    linarith only [h x hx]
  linarith only [(div_le_iff₀ ht).mp he]

theorem gateStatistic_bdd (h : ∀ w, GateOptimum X ℓ p a S w → |A w| ≤ B) :
    BddBelow (A '' {w | GateOptimum X ℓ p a S w}) := by
  refine ⟨-B,?_⟩
  rintro _ ⟨w,hw,rfl⟩
  exact (abs_le.mp (h w hw)).1

theorem GateOptimum.statistic_le (hw : GateOptimum X ℓ p a S w)
    (h : ∀ w, GateOptimum X ℓ p a S w → |A w| ≤ B) :
    gateStatistic X ℓ p a S A ≤ A w :=
  csInf_le (gateStatistic_bdd h) ⟨w,hw,rfl⟩

theorem gateStatistic_abs (hB : 0 ≤ B)
    (h : ∀ w, GateOptimum X ℓ p a S w → |A w| ≤ B) :
    |gateStatistic X ℓ p a S A| ≤ B := by
  rcases (A '' {w | GateOptimum X ℓ p a S w}).eq_empty_or_nonempty with he|hn
  · simpa only [gateStatistic,he,Real.sInf_empty,abs_zero] using hB
  refine abs_le.mpr ⟨le_csInf hn ?_,?_⟩
  · rintro _ ⟨w,hw,rfl⟩
    exact (abs_le.mp (h w hw)).1
  obtain ⟨_,w,hw,rfl⟩ := hn
  exact (csInf_le (gateStatistic_bdd h) ⟨w,hw,rfl⟩).trans (abs_le.mp (h w hw)).2

theorem gateStatistic_support (hn : ∃ w, GateOptimum X ℓ p a S w)
    (hb : ∀ w, GateOptimum X ℓ p a S w → |A w| ≤ B)
    (h : ∀ w, GateOptimum X ℓ p a S w → D ≤ θ*A w + K) :
    D ≤ θ*gateStatistic X ℓ p a S A + K := by
  refine real_infimum_support (Nonempty.image A hn) (gateStatistic_bdd hb) ?_
  rintro _ ⟨w,hw,rfl⟩
  exact h w hw

end FPP3
