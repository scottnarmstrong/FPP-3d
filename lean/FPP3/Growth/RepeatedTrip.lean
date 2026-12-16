module

public import FPP3.Growth.TripLaplace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Comparing one trip with an integer number of translates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

theorem axial_weight_power (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) (ht : 0 ≤ t) (hR : 0 < R) (k : ℕ) :
    (∫ ω, tripWeight f σ 0 (t • e₁) t R ω ∂μ)^k ≤
      ∫ ω, tripWeight f σ 0 (((k:ℝ)*t) • e₁) ((k:ℝ)*t) R ω ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  induction k with
  | zero =>
    simp only [pow_zero,Nat.cast_zero,zero_mul,zero_smul]
    have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
    have h₀ : (1:ℝ) = ∫ _ : WhiteNoiseConfig (Pt 2), (1:ℝ) ∂μ := by simp
    rw [h₀]
    refine integral_mono (integrable_const _) (tripWeight_integrable hf hσ ha hb _ _ _ hR) ?_
    intro ω
    have hh := Profiles.passageTime_le_mul_dist (σ := convolutionDensity f σ ω)
      (B := b) (fun _ => (hb _).2) hb'.le 0 0
    rw [dist_self,mul_zero] at hh
    exact Real.one_le_exp_iff.mpr (div_nonneg (sub_nonneg.mpr hh) hR.le)
  | succ k ih =>
    let x := ((k:ℝ)*t) • (e₁ : Pt 2)
    let y := ((k:ℝ)*t+t) • (e₁ : Pt 2)
    have he : dist x y = t := by
      unfold x y
      rw [add_smul,dist_self_add_right,norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_nonneg ht,mul_one]
    have hid := identDistrib_passage_axis (by decide : 1 ≤ 2) hμ hrad hf hσ ⟨a,b,ha,hb⟩ x y
    rw [he] at hid
    have hi : (∫ ω, tripWeight f σ x y t R ω ∂μ) =
        ∫ ω, tripWeight f σ 0 (t • e₁) t R ω ∂μ :=
      (hid.comp (u := fun z => exp ((t-z)/R))
        ((measurable_const.sub measurable_id).div_const R).exp).integral_eq
    rw [pow_succ,Nat.cast_succ,add_mul,one_mul]
    have hp := tripWeight_product hμ hf hσ ha hb hf₀ hm 0 x y ((k:ℝ)*t) t hR
    rw [hi] at hp
    exact (mul_le_mul_of_nonneg_right ih (integral_nonneg fun _ => (exp_pos _).le)).trans hp

theorem single_trip_laplace (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) (ht : 0 ≤ t) (hR : 0 < R)
    {k : ℕ} (hk : 0 < k) (hq : axisRadius μ f σ ((k:ℝ)*t) ≤ R) :
    (∫ ω, tripWeight f σ 0 (t • e₁) t R ω ∂μ) ≤ 1 + 1/(k:ℝ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let I := ∫ ω, tripWeight f σ 0 (t • e₁) t R ω ∂μ
  have hi : 0 ≤ I := integral_nonneg fun _ => (exp_pos _).le
  have ht' : 0 ≤ (k:ℝ)*t := by positivity
  have hh : I^k ≤ 2 := by
    refine le_trans (axial_weight_power hμ hrad hf hσ ha hb hf₀ hm ht hR k)
      (le_trans ?_ ((axisRadius_le_iff hf hσ ha hb ht').mp hq).2)
    apply integral_mono (tripWeight_integrable hf hσ ha hb _ _ _ hR)
      (integrable_braidMoment (measurable_axialError hf hσ ha hb _).aemeasurable
        (axialError_bound f ha hb ht') hR)
    intro ω
    refine exp_le_exp.mpr (div_le_div_of_nonneg_right ?_ hR.le)
    unfold axialError
    rw [abs_sub_comm]
    exact le_abs_self _
  have hx := one_add_mul_le_pow (by linarith only [hi] : -2 ≤ I-1) k
  rw [show 1+(I-1) = I by ring] at hx
  have hy : I-1 ≤ 1/(k:ℝ) := by
    rw [le_div_iff₀ (by positivity)]
    linarith only [hx,hh]
  change I ≤ _
  linarith only [hy]

end FPP3
