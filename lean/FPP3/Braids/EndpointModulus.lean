module

public import FPP3.Braids.MovingFailure
public import FPP3.Braids.CrossingTolerance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equicontinuity in probability for deterministic moving time pairs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

theorem record_endpoint_modulus (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ᶠ j in atTop, ∀ t u t' u' : ℝ,
      u-t ∈ Icc c d → u'-t' ∈ Icc c d → |t-t'| ≤ η → |u-u'| ≤ η →
      μ.real {ω | ¬ HasEndpointModulus (recordField f σ L M j ω) t u t' u' B η ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hδ' : 0 < δ/7 := by positivity
  obtain ⟨H,hH,hh⟩ := record_crossing_tolerance hμ hrad hf hσ ha hb hX h
    (half_pos hc) (by positivity : 0 < 2*d) hB hδ'
  have he := record_short_failure hμ hrad hf hσ ha hb hX h H
    (by positivity : 0 < ε/8) hδ'
  obtain ⟨k,⟨hk,hk'⟩,hw⟩ := ((he.and (eventually_ge_atTop 1)).and
    (meshTime_tendsto.eventually (ge_mem_nhds (by positivity : 0 < c/3)))).exists
  obtain ⟨η,hη,hη',hε'⟩ := moving_tolerance (hB.le.trans hH) (meshTime_pos hk') hε
  refine ⟨η,hη,?_⟩
  filter_upwards [hh,hk] with j hj hj'
  exact moving_failure (c := c) (d := d) (record_compose hf hσ ha hb h j) (meshTime_pos hk')
    (by linarith only [hw]) hη' hH hε' hj hj'

end FPP3
