module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowShiftedTubes
public import FPP3.Braids.TubeIndependence
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Localized field evaluations and their independent copies
-/

@[expose] public section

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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

noncomputable def slowTubeObservation (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (H : ℝ) (v : BraidSpace)
    (ω : WhiteNoiseConfig (Pt 2)) (z : RationalSite) : ℝ :=
  ((regional_passage_proxy hf hσ ha hb (transverseTube (slowWidth M j (L j)) H v)
      (slowPoint L M j (stepStart z.1) (z.2.1+v)) (slowPoint L M j (stepEnd z.1) (z.2.2+v))).choose ω -
    (stepEnd z.1 - stepStart z.1) * L j) / slowScale M j (L j)

theorem slow_tubeObservation_regional (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (H : ℝ) (v : BraidSpace) :
    Measurable[regionInfo (transverseTube (slowWidth M j (L j)) H v)] (slowTubeObservation hf hσ ha hb L M j H v) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo (transverseTube (slowWidth M j (L j)) H v)
  apply Measurable.of_eval
  intro z
  exact (((regional_passage_proxy hf hσ ha hb (transverseTube (slowWidth M j (L j)) H v)
      (slowPoint L M j (stepStart z.1) (z.2.1+v)) (slowPoint L M j (stepEnd z.1) (z.2.2+v))).choose_spec.1.sub measurable_const).div_const _)

theorem slow_tubeObservation_eq (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (H : ℝ) (v : BraidSpace)
    (ω : WhiteNoiseConfig (Pt 2)) (z : RationalSite)
    (hC : PriceClearance (transverseTube (slowWidth M j (L j)) H v) (convolutionDensity f σ ω)
        (slowPoint L M j (stepStart z.1) (z.2.1+v)) (slowPoint L M j (stepEnd z.1) (z.2.2+v))) :
    slowTubeObservation hf hσ ha hb L M j H v ω z =
      rationalObservation (translateRational 0 v (slowRational hf hσ hb L M j ω)) z := by
  have he := (regional_passage_proxy hf hσ ha hb (transverseTube (slowWidth M j (L j)) H v)
      (slowPoint L M j (stepStart z.1) (z.2.1+v)) (slowPoint L M j (stepEnd z.1) (z.2.2+v))).choose_spec.2 ω hC
  rw [slowTubeObservation,he]
  change _ = slowRational hf hσ hb L M j ω (translateStep 0 z.1) (z.2.1+v,z.2.2+v)
  rw [translateStep_zero]
  rfl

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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {I : Type} {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

theorem slow_tube_observations_independent (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hW : 1 ≤ slowWidth M j (L j))
    (hd : Pairwise fun i k => 2*H + 2 < dist (v₀ i) (v₀ k)) :
    iIndepFun (fun i => slowTubeObservation hf hσ ha hb L M j H (v₀ i)) μ := by
  let S := fun i => transverseTube (slowWidth M j (L j)) H (v₀ i)
  have he : Pairwise (fun i k => Disjoint (interior (S i)) (interior (S k))) :=
    fun _ _ h => (transverseTube_disjoint hW (hd h)).mono interior_subset interior_subset
  rw [iIndepFun_iff_iIndep]
  exact iIndep_of_iIndep_of_le (Infra.WhiteNoiseProps.iIndep_info hμ S he)
    (fun i => (slow_tubeObservation_regional hf hσ ha hb L M j H (v₀ i)).comap_le)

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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

theorem slow_site_clearance (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) (z : RationalSite) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ v : BraidSpace, ∀ H : ℝ, 0 ≤ H →
      μ {ω | ¬ PriceClearance (transverseTube (slowWidth M j (L j)) H v) (convolutionDensity f σ ω)
        (slowPoint L M j (stepStart z.1) (z.2.1+v)) (slowPoint L M j (stepEnd z.1) (z.2.2+v))} ≤ ENNReal.ofReal (2*exp (-(H^2/C))) := by
  let B := ‖z.2.1‖ + ‖z.2.2‖ + 1
  have hx : ‖z.2.1‖ ≤ B := by unfold B; linarith [norm_nonneg z.2.2]
  have hy : ‖z.2.2‖ ≤ B := by unfold B; linarith [norm_nonneg z.2.1]
  obtain ⟨C,hC,hh⟩ := slow_shifted_tube hμ hrad hf hσ ha hb hX h
    (stepSize_pos z.1) (stepSize_pos z.1) (by unfold B; positivity : 0 < B)
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro v H hH
  refine (measure_mono ?_).trans
    (hj (stepStart z.1) (stepEnd z.1) ⟨le_rfl,le_rfl⟩ v H hH)
  exact fun _ hω => ⟨z.2.1,z.2.2,hx,hy,hω⟩

theorem slow_tube_observation_tail (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) (z : RationalSite) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ v : BraidSpace, ∀ H : ℝ, 0 ≤ H →
      μ {ω | slowTubeObservation hf hσ ha hb L M j H v ω z ≠
        rationalObservation (translateRational 0 v (slowRational hf hσ hb L M j ω)) z} ≤
        ENNReal.ofReal (2*exp (-(H^2/C))) := by
  obtain ⟨C,hC,hh⟩ := slow_site_clearance hμ hrad hf hσ ha hb hX h z
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro v H hH
  refine (measure_mono ?_).trans (hj v H hH)
  exact fun ω hω hC' => hω (slow_tubeObservation_eq hf hσ ha hb L M j H v ω z hC')

end

end FPP3
