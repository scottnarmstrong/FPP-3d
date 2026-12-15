module

public import FPP3.Braids.TransferFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transferring the mean using a square moment and a mismatch estimate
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem three_cost_error {A B C D E T : ℝ} (ha : |A| ≤ C) (hb : |B| ≤ D+E) (ht : 0 ≤ T) :
    T * |A-B| ≤ 3*T^2 + (C^2+D^2+E^2) := by
  have hh := mul_le_mul_of_nonneg_left ((abs_sub A B).trans (add_le_add ha hb)) ht
  linarith only [hh,sq_nonneg (T-C),sq_nonneg (T-D),sq_nonneg (T-E),
    sq_nonneg T,sq_nonneg C,sq_nonneg D,sq_nonneg E]

theorem mismatch_integral {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {F G A B C : Ω → ℝ} (hf : Measurable F) (hg : Measurable G)
    (hi : Integrable F P) (hj : Integrable G P)
    (ha : Integrable (fun x => (A x)^2) P) (hb : Integrable (fun x => (B x)^2) P)
    (hc : Integrable (fun x => (C x)^2) P) (ht : 0 ≤ T)
    (h : ∀ᵐ x ∂P, |F x| ≤ A x ∧ |G x| ≤ B x + C x) :
    T * |(∫ x, F x ∂P) - ∫ x, G x ∂P| ≤
      P.real {x | F x ≠ G x} * (3*T^2) +
      ((∫ x, (A x)^2 ∂P) + (∫ x, (B x)^2 ∂P) + ∫ x, (C x)^2 ∂P) := by
  let S := {x | F x ≠ G x}
  have hs : MeasurableSet S := (measurableSet_eq_fun hf hg).compl
  have hu : Integrable (S.indicator (fun _ => 3*T^2)) P := (integrable_const _).indicator hs
  have hm : Integrable (fun x => (A x)^2+(B x)^2+(C x)^2) P := (ha.add hb).add hc
  have hn : ∀ᵐ x ∂P, T*|F x-G x| ≤
      S.indicator (fun _ => 3*T^2) x + ((A x)^2+(B x)^2+(C x)^2) := by
    filter_upwards [h] with x hx
    by_cases h₀ : x ∈ S
    · rw [indicator_of_mem h₀]
      exact three_cost_error hx.1 hx.2 ht
    have he : F x = G x := not_not.mp h₀
    rw [indicator_of_notMem h₀,he,sub_self,abs_zero,mul_zero,zero_add]
    positivity
  rw [← integral_sub hi hj]
  refine (mul_le_mul_of_nonneg_left (abs_integral_le_integral_abs) ht).trans ?_
  rw [← integral_const_mul]
  have hr := integral_mono_ae ((hi.sub hj).abs.const_mul T) (hu.add hm) hn
  simp only [Pi.add_apply,Pi.sub_apply] at hr
  rw [integral_add hu hm,integral_indicator_const _ hs,smul_eq_mul] at hr
  have hh : Integrable (fun x => (A x)^2+(B x)^2) P := ha.add hb
  rw [integral_add hh hc,integral_add ha hb] at hr
  exact hr

end FPP3
