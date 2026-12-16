module

public import FPP3.Slow.FillingMass
public import FPP3.Slow.SlowAssociated
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive association and the variance cost of a long saving
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

def quickTrip (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (x y : Pt 2) (s : ℝ) : Set (WhiteNoiseConfig (Pt 2)) :=
  {ω | passageTime (convolutionDensity f σ ω) x y ≤ s}

theorem measurableSet_quickTrip (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (x y : Pt 2) (s : ℝ) : MeasurableSet (quickTrip f σ x y s) :=
  measurableSet_le (configuration_passage_measurable hf hσ ha hb x y) measurable_const

theorem quickTrip_decreasing (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (x y : Pt 2) (s : ℝ) : DecreasingEvent f σ univ (quickTrip f σ x y s) := by
  intro ω ω' hd he
  change passageTime (convolutionDensity f σ ω') x y ≤ s at he
  refine le_trans ?_ he
  exact passageTime_mono (M := b) (ρ := convolutionDensity f σ ω)
    (σ := convolutionDensity f σ ω') (fun _ => ha.le.trans (hb _).1) (fun _ => (hb _).2)
    (fun z => hd z (subset_univ _))

theorem quickTrip_product (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) (x y z : Pt 2) (s t : ℝ) :
    μ.real (quickTrip f σ x y s) * μ.real (quickTrip f σ y z t) ≤
      μ.real (quickTrip f σ x z (s+t)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have he := regional_harris hμ hf₀ hf hσ hm
    (measurableSet_quickTrip hf hσ ha hb x y s) (measurableSet_quickTrip hf hσ ha hb y z t)
    (quickTrip_decreasing ha hb _ _ _) (quickTrip_decreasing ha hb _ _ _)
  refine he.trans (measureReal_mono ?_)
  rintro ω ⟨h₁,h₂⟩
  have hc : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  exact (passageTime_triangle hc (fun _ => (hb _).2) x y z).trans (add_le_add h₁ h₂)

theorem quickTrip_variance (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hX : NormalizedDirection μ f σ) (hn : 0 ≤ n) (hs : 0 < s) :
    μ.real (quickTrip f σ 0 (n • e₁) (n-s)) * s^2 ≤ (axisFluctuation μ id f σ n)^2 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let T (ω) := passageTime (convolutionDensity f σ ω) 0 (n • e₁)
  have ht : MemLp T 2 μ := passage_memLp hμ hf hσ (fun z => ⟨ha.le.trans (hb z).1,(hb z).2⟩) _ _ _
  have hh : 0 ≤ variance T μ / s^2 := div_nonneg (variance_nonneg _ _) (sq_nonneg s)
  change _ ≤ (√(variance T μ))^2
  rw [Real.sq_sqrt (variance_nonneg _ _)]
  apply (le_div_iff₀ (sq_pos_of_pos hs)).mp
  refine ENNReal.toReal_le_of_le_ofReal hh
    ((measure_mono ?_).trans (meas_ge_le_variance_div_sq ht hs))
  intro ω hω
  change T ω ≤ n-s at hω
  change s ≤ |T ω - ∫ ν, T ν ∂μ|
  have h₀ : n ≤ ∫ ν, T ν ∂μ := hX.2 n hn
  exact le_trans (by linarith only [hω,h₀]) (neg_le_abs _)

theorem peak_variance (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    {η : ℝ} (hB : b+1 ≤ fillingAllowance η D α * axisRadius μ f σ u)
    (hα : 0 ≤ α) (hD : 1 ≤ D) (hu : 1 ≤ u) (hun : u ≤ n) (hn : n < D*u)
    (hh : ∀ t ∈ Icc 1 n, powerRatio (axisRadius μ f σ) α t ≤ powerRatio (axisRadius μ f σ) α u) :
    let Q := axisRadius μ f σ u
    let H := fillingAllowance η D α + 1
    μ.real (quickTrip f σ 0 (u • e₁) (u-H*Q)) * Q^2 ≤
      2 * (axisFluctuation μ id f σ n)^2 := by
  intro Q H
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hp := zero_lt_one.trans_le (axisRadius_one (μ := μ) hf hσ ha hb (zero_le_one.trans hu))
  have he := quickTrip_product hμ hf hσ ha hb hf₀ hm 0 (u • e₁) (n • e₁)
    (u-H*Q) (n-u+fillingAllowance η D α*Q)
  rw [show u-H*Q+(n-u+fillingAllowance η D α*Q)=n-Q by unfold H; ring] at he
  have hh' := filling_half_mass hμ hrad hf hσ ha hb hB hα hD hu hun hn hh
  have hv := quickTrip_variance hμ hf hσ ha hb hX ((zero_le_one.trans hu).trans hun) hp
  have hl := (mul_le_mul_of_nonneg_left hh'
    (measureReal_nonneg (μ := μ) (s := quickTrip f σ 0 (u • e₁) (u-H*Q)))).trans he
  have hk := (mul_le_mul_of_nonneg_right hl (sq_nonneg Q)).trans hv
  linarith only [hk]

end FPP3
