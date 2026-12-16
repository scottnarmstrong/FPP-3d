module

public import FPP3.Slow.SlowExpectations
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowOrigin
public import FPP3.Slow.SlowOriginal
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.AxisSquare
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform integrability of the axial evaluations
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {T D : ℝ}

theorem slow_origin_early (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L) (hc : 0 < c) (htu : u-t ∈ Icc c d) (j : ℕ)
    (ω : WhiteNoiseConfig (Pt 2)) :
    |slowField f σ L M j ω t u 0 0| ≤ (b+1)*(d*L j) / slowScale M j (L j) := by
  have hb₀ := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have he := Infra.TimeConstant.passage_bounds (σ := convolutionDensity f σ ω) ha.le
    (fun _ => hb _) (slowPoint L M j t 0) (slowPoint L M j u 0)
  rw [Infra.TimeConstant.passage_eq_surface] at he
  have hh := IsotropicVariance.Paper.Proofs.Localization.abs_sub_dist_le
    ((mul_nonneg ha.le dist_nonneg).trans he.1) he.2 dist_nonneg
  rw [slow_origin_value_eq h (sub_pos.mp (hc.trans_le htu.1))]
  exact div_le_div_of_nonneg_right
    (hh.trans (mul_le_mul_of_nonneg_left (slowPoint_axis_window h hc htu j).2 (by positivity)))
    (slowScale_pos h.1 j (slow_length_pos h j)).le

theorem slow_origin_finite (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L) (hc : 0 < c) (d : ℝ) (N : ℕ) :
    ∃ K : ℝ, ∀ j < N, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∀ ω, |slowField f σ L M j ω t u 0 0| ≤ K := by
  obtain ⟨K,hK⟩ := ((finite_lt_nat N).image (fun j => (b+1)*(d*L j) / slowScale M j (L j))).bddAbove
  exact ⟨K,fun j hj _ _ htu ω => (slow_origin_early ha hb h hc htu j ω).trans
    (hK (mem_image_of_mem _ hj))⟩

theorem slow_origin_late (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ |slowField f σ L M j ω t u 0 0| ≤ K} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨H,hH,hh⟩ := slow_canonical_moments_pair hμ hrad hf hσ ha hb hX h hc hd zero_lt_one
  obtain ⟨T,_,_,he⟩ := crossing_tolerance zero_lt_one hδ 0
  rw [div_one] at he
  refine ⟨H+T^2,by positivity,?_⟩
  filter_upwards [hh] with j hj
  intro t u htu
  have ht := sub_pos.mp (hc.trans_le htu.1)
  have hq := slowScale_pos h.1 j (slow_length_pos h j)
  have hU := hj _ _ (slowPoint_axis_window h hc htu j)
  rw [one_mul] at hU
  have hu := measure_ge_le_of_isOs hU zero_lt_one hq (sq_nonneg T)
  rw [rpow_one] at hu
  refine (measureReal_mono ?_).trans ((ENNReal.toReal_mono ENNReal.ofReal_ne_top hu).trans ?_)
  · intro ω hω
    have hz : H+T^2 < |slowField f σ L M j ω t u 0 0| := lt_of_not_ge hω
    rw [slow_origin_value_eq h ht j ω,lt_div_iff₀ hq] at hz
    change slowScale M j (L j) * T^2 ≤
      |passageTime (convolutionDensity f σ ω) (slowPoint L M j t 0) (slowPoint L M j u 0) - dist (slowPoint L M j t 0) (slowPoint L M j u 0)| -
        H * slowScale M j (L j)
    linarith only [hz]
  · rwa [ENNReal.toReal_ofReal (by positivity)]

theorem slow_origin_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ j : ℕ, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ |slowField f σ L M j ω t u 0 0| ≤ K} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨K,hK,hh⟩ := slow_origin_late hμ hrad hf hσ ha hb hX h hc hd hδ
  obtain ⟨N,hN⟩ := eventually_atTop.mp hh
  obtain ⟨H,hH⟩ := slow_origin_finite ha hb h hc d N
  refine ⟨max K H,hK.trans_le (le_max_left _ _),?_⟩
  intro j t u htu
  rcases le_or_gt N j with hj|hj
  · refine (measureReal_mono ?_).trans (hN j hj t u htu)
    exact fun _ hω hg => hω (hg.trans (le_max_left _ _))
  have he (ω) := (hH j hj t u htu ω).trans (le_max_right K H)
  simp only [he,not_true_eq_false,Set.ofPred_false,measureReal_empty]
  exact hδ.le

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}

theorem slow_limit_origin_exp (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) (hR : 0 < R) :
    Integrable (fun X => exp (R * |rationalOrigin i X|)) (ν : Measure RationalField) := by
  obtain ⟨_,_,hh⟩ := slow_rationalOrigin_moment hμ hrad hf hσ ha hb hX h i hR
  exact (slow_rational_nonnegative_expectation hμ hf hσ ha hb hφ hν
    (origin_exp_continuous i R) (fun _ => (exp_pos _).le) hh).1

theorem slow_limit_origin_integrable (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) :
    Integrable (rationalOrigin i) (ν : Measure RationalField) :=
  integrable_quadratic (rationalOrigin_continuous i).measurable
    (slow_limit_origin_exp hμ hrad hf hσ ha hb hX h hφ hν i (by norm_num : (0:ℝ) < 2)) (origin_square i)

end

end FPP3
