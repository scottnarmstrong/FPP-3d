module

public import FPP3.Growth.LayerProduct
public import FPP3.Slow.FillingCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Laplace bounds along consecutive trips
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

noncomputable def tripWeight (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (x y : Pt 2) (t R : ℝ) (ω : WhiteNoiseConfig (Pt 2)) : ℝ :=
  exp ((t - passageTime (convolutionDensity f σ ω) x y) / R)

theorem tripWeight_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (x y : Pt 2) (t R : ℝ) :
    Measurable (tripWeight f σ x y t R) :=
  ((measurable_const.sub (configuration_passage_measurable hf hσ ha hb x y)).div_const _).exp

theorem tripWeight_integrable [IsFiniteMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (x y : Pt 2) (t : ℝ) (hR : 0 < R) : Integrable (tripWeight f σ x y t R) μ := by
  refine Integrable.of_bound (tripWeight_measurable hf hσ ha hb x y t R).aestronglyMeasurable
    (exp (t/R)) (ae_of_all _ fun ω => ?_)
  rw [tripWeight, Real.norm_of_nonneg (Real.exp_pos _).le]
  exact Real.exp_le_exp.mpr (div_le_div_of_nonneg_right
    (sub_le_self _ (Profiles.passageTime_nonneg _ _ _)) hR.le)

theorem tripWeight_decreasing (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (x y : Pt 2) (t : ℝ) (hR : 0 < R) (z : ℝ) :
    DecreasingEvent f σ univ {ω | z ≤ tripWeight f σ x y t R ω} := by
  intro ω ω' hd he
  refine le_trans he (Real.exp_le_exp.mpr (div_le_div_of_nonneg_right
    (sub_le_sub_left ?_ t) hR.le))
  exact passageTime_mono (M := b) (ρ := convolutionDensity f σ ω)
    (σ := convolutionDensity f σ ω') (fun _ => ha.le.trans (hb _).1) (fun _ => (hb _).2)
    (fun z => hd z (subset_univ _))

theorem tripWeight_product (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) (x y z : Pt 2) (s t : ℝ) (hR : 0 < R) :
    (∫ ω, tripWeight f σ x y s R ω ∂μ) * (∫ ω, tripWeight f σ y z t R ω ∂μ) ≤
      ∫ ω, tripWeight f σ x z (s+t) R ω ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have h₁ := tripWeight_measurable hf hσ ha hb x y s R
  have h₂ := tripWeight_measurable hf hσ ha hb y z t R
  refine layer_product_le h₁ h₂ (fun _ => (exp_pos _).le) (fun _ => (exp_pos _).le)
    (tripWeight_integrable hf hσ ha hb _ _ _ hR) (tripWeight_integrable hf hσ ha hb _ _ _ hR)
    (tripWeight_integrable hf hσ ha hb _ _ _ hR) ?_ ?_
  · intro l m
    exact regional_harris hμ hf₀ hf hσ hm
      (measurableSet_le measurable_const h₁) (measurableSet_le measurable_const h₂)
      (tripWeight_decreasing ha hb _ _ _ hR l) (tripWeight_decreasing ha hb _ _ _ hR m)
  intro ω
  simp only [tripWeight, ← exp_add, ← add_div, exp_le_exp]
  apply div_le_div_of_nonneg_right _ hR.le
  have hc : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  linarith only [passageTime_triangle hc (fun _ => (hb _).2) x y z]

end FPP3
