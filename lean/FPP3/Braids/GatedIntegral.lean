module

public import FPP3.Braids.MeshCancellation
public import FPP3.Braids.SignedPathIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The integral of the restricted slopes
-/

@[expose] public section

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


noncomputable def gatedIntegral (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) (R d₀ B : ℝ)
    (X : RationalField) : ℝ :=
  ∫ c in Icc (-(ℓ*‖p‖)) (ℓ*‖p‖), gatedWinner N j ℓ 0 p e₀ c R d₀ B X

theorem gatedWinner_joint (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R)
    (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (p : BraidSpace) (d₀ B M : ℝ) :
    Integrable (fun z : ℝ × RationalField => gatedWinner N j ℓ 0 p e₀ z.1 R d₀ B z.2)
      ((volume.restrict (Icc (-M) M)).prod (ν : Measure RationalField)) := by
  have hi := (hν.gatedBudget_memLp (zero_le_one.trans hℓ) hR 0 p N).integrable
    (by norm_num)
  refine (hi.comp_snd _).mono'
    (gatedWinner_measurable measurable_snd measurable_fst N j ℓ 0 p e₀ R d₀ B).aestronglyMeasurable ?_
  filter_upwards [Measure.quasiMeasurePreserving_snd.ae hν.regular,
    Measure.quasiMeasurePreserving_snd.ae hν.unit_budget] with z hX hu
  rw [Real.norm_eq_abs]
  exact gatedWinner_abs hX hu (one_le_unitBudget z.2) hℓ hR he hN j 0 p z.1 d₀ B

theorem gatedIntegral_integrable (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R)
    (he : ‖e₀‖ = 1) (hN : 0 < N) (j : ℕ) (p : BraidSpace) (d₀ B : ℝ) :
    Integrable (gatedIntegral N j ℓ p e₀ R d₀ B) (ν : Measure RationalField) :=
  (gatedWinner_joint hν hℓ hR he hN j p d₀ B _).integral_prod_right

theorem gatedIntegral_mean (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R)
    (he : ‖e₀‖ = 1) (hN : 0 < N)
    (hc : ∀ᵐ c : ℝ, |∫ X, gatedWinner N j ℓ 0 p e₀ c R d₀ B X
      ∂(ν : Measure RationalField)| ≤ C) :
    |∫ X, gatedIntegral N j ℓ p e₀ R d₀ B X ∂(ν : Measure RationalField)| ≤
      C * (2*(ℓ*‖p‖)) := by
  let F (c : ℝ) (X : RationalField) := gatedWinner N j ℓ 0 p e₀ c R d₀ B X
  have hi : Integrable (Function.uncurry F)
      ((volume.restrict (Icc (-(ℓ*‖p‖)) (ℓ*‖p‖))).prod (ν : Measure RationalField)) :=
    gatedWinner_joint hν hℓ hR he hN j p d₀ B _
  have hM : 0 ≤ ℓ*‖p‖ := mul_nonneg (zero_le_one.trans hℓ) (norm_nonneg _)
  unfold gatedIntegral
  rw [← integral_integral_swap hi, ← Real.norm_eq_abs]
  refine (norm_setIntegral_le_of_norm_le_const_ae (C:=C) measure_Icc_lt_top ?_).trans_eq ?_
  · simpa only [Real.norm_eq_abs,F] using ae_restrict_of_ae
      (s := Icc (-(ℓ*‖p‖)) (ℓ*‖p‖)) hc
  · rw [Real.volume_real_Icc_of_le (by linarith),sub_neg_eq_add,← two_mul]

end FPP3
