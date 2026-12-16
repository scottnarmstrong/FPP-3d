module

public import FPP3.Slow.SlowCompact
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowShortWindows
public import FPP3.Braids.UniformModulus
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two-endpoint modulus on compact time ranges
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
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

theorem slowRecord_endpoint_modulus (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ᶠ j in atTop, ∀ t u t' u' : ℝ,
      u-t ∈ Icc c d → u'-t' ∈ Icc c d → |t-t'| ≤ η → |u-u'| ≤ η →
      μ.real {ω | ¬ HasEndpointModulus (slowField f σ L M j ω) t u t' u' B η ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hδ' : 0 < δ/7 := by positivity
  obtain ⟨H,hH,hh⟩ := slowRecord_crossing_tolerance hμ hrad hf hσ ha hb hX h
    (half_pos hc) (by positivity : 0 < 2*d) hB hδ'
  have he := slowRecord_short_failure hμ hrad hf hσ ha hb hX h H
    (by positivity : 0 < ε/8) hδ'
  obtain ⟨k,⟨hk,hk'⟩,hw⟩ := ((he.and (eventually_ge_atTop 1)).and
    (meshTime_tendsto.eventually (ge_mem_nhds (by positivity : 0 < c/3)))).exists
  obtain ⟨η,hη,hη',hε'⟩ := moving_tolerance (hB.le.trans hH) (meshTime_pos hk') hε
  refine ⟨η,hη,?_⟩
  filter_upwards [hh,hk] with j hj hj'
  exact moving_failure (c := c) (d := d) (slowRecord_compose hf hσ ha hb h j) (meshTime_pos hk')
    (by linarith only [hw]) hη' hH hε' hj hj'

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
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {η' : ℝ}

theorem slowRecord_uniform_modulus (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ j : ℕ, ∀ t u t' u' : ℝ,
      u-t ∈ Icc c d → u'-t' ∈ Icc c d → |t-t'| ≤ η → |u-u'| ≤ η →
      μ.real {ω | ¬ HasEndpointModulus (slowField f σ L M j ω) t u t' u' B η ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨η,hη,hh⟩ := slowRecord_endpoint_modulus hμ hrad hf hσ ha hb hX h hc hd hB hε hδ
  obtain ⟨N,hN⟩ := eventually_atTop.mp hh
  have hb₀ := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hk (j : ℕ) : 0 < earlySlope (L j) (slowScale M j (L j)) (slowWidth M j (L j)) b :=
    earlySlope_pos (slow_length_pos h j) (slowScale_pos h.1 j (slow_length_pos h j))
      (slowWidth_pos h.1 j (slow_length_pos h j)) hb₀
  obtain ⟨η',hη',hle,hk'⟩ := finite_slopes _ hk N hη hε
  refine ⟨η',hη',?_⟩
  intro j t u t' u' htu htu' ht hu
  rcases le_or_gt N j with hj|hj
  · refine (measureReal_mono ?_).trans (hN j hj t u t' u' htu htu' (ht.trans hle) (hu.trans hle))
    exact fun _ hω hg => hω (endpoint_modulus_mono hg hle)
  have hl := slow_length_pos h j
  have he (ω : WhiteNoiseConfig (Pt 2)) : HasEndpointModulus (slowField f σ L M j ω) t u t' u' B η' ε := by
    have hm : Measurable (convolutionDensity f σ ω) :=
      (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
    exact early_modulus hm hb₀ (fun _ => (hb _).2) hl (slowScale_pos h.1 j hl)
      (slowWidth_pos h.1 j hl) ht hu (hk' j hj) B
  simp only [he,not_true_eq_false,Set.ofPred_false,measureReal_empty]
  exact hδ.le

end

end FPP3
