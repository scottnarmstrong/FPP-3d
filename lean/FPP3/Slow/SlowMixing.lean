module

public import FPP3.Slow.SlowMovingTubes
public import FPP3.Slow.SlowObservations
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowShift
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.SpatialMixing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial mixing of the limiting rational field
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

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
variable {I : Type} [Fintype I] {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

attribute [local instance] rational_second_countable rational_borel_space
variable {κ : ProbabilityMeasure (I → RationalField)}

theorem slowRecord_diagonal (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hκ : Tendsto (fun n => ν.map (shiftSamples (V n))) atTop (𝓝 κ)) :
    ∃ β : ℕ → ℕ, Tendsto β atTop atTop ∧ (∀ n, 1 ≤ slowWidth M (β n) (L (β n))) ∧
      Tendsto (fun n => (slowLawAt hμ hf hσ ha hb L M (β n)).map
        (shiftSamples (V n))) atTop (𝓝 κ) := by
  let : MetrizableSpace (I → RationalField) := inferInstance
  have he (n : ℕ) := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hν
    (shiftSamples_continuous (V n))
  obtain ⟨γ,hγ,hw,hh⟩ := moving_diagonal he hκ
    (hφ.tendsto_atTop.eventually (slow_width_lower h))
  exact ⟨φ ∘ γ,hφ.tendsto_atTop.comp hγ,hw,hh⟩

theorem slow_diagonal_distribution [IsProbabilityMeasure μ] (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hκ : Tendsto (fun n => (slowLawAt hμ hf hσ ha hb L M (β n)).map
        (shiftSamples (V n))) atTop (𝓝 κ)) :
    TendstoInDistribution (fun n => shiftSamples (V n) ∘
      slowRational hf hσ hb L M (β n)) atTop id (fun _ => μ)
      (κ : Measure (I → RationalField)) := by
  have hm (n : ℕ) := slowRational_measurable hf hσ ha hb L M (β n)
  refine ⟨fun n => ((shiftSamples_measurable (V n)).comp (hm n)).aemeasurable,
    measurable_id.aemeasurable,?_⟩
  have he : (⟨(κ : Measure (I → RationalField)).map id,inferInstance⟩ :
      ProbabilityMeasure (I → RationalField)) = κ := Subtype.ext Measure.map_id
  rw [he]
  refine hκ.congr fun n => Subtype.ext ?_
  exact Measure.map_map (shiftSamples_measurable (V n)) (hm n)

theorem slow_distant_samples_independent (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hα : Tendsto α atTop atTop)
    (hd : ∀ n, Pairwise fun i k => 2*α n + 2 < dist (V n i) (V n k))
    (hκ : Tendsto (fun n => ν.map (shiftSamples (V n))) atTop (𝓝 κ)) :
    iIndepFun (fun i (X : I → RationalField) => X i) (κ : Measure (I → RationalField)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨β,hβ,hw,hh⟩ := slowRecord_diagonal hμ hf hσ ha hb h hφ hν hκ
  obtain ⟨hm,hi,he⟩ := slow_independent_tubes hμ hrad hf hσ ha hb hX h hα hβ hw hd
  refine observed_limit_independent
    (U := fun i (X : I → RationalField) => X i)
    (e := rationalObservation) (Y := fun n i => slowTubeObservation hf hσ ha hb L M (β n) (α n) (V n i))
    (slow_diagonal_distribution hμ hf hσ ha hb hh) (fun i => measurable_pi_apply i)
    (.of_eval fun z => (rationalObservation_continuous z).measurable)
    rationalObservation_generates
    (fun i z => (rationalObservation_continuous z).comp (continuous_apply i))
    hm hi he

theorem slow_separated_subsequence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hα : Tendsto α atTop atTop)
    (hd : ∀ n, Pairwise fun i k => 2*α n + 2 < dist (V n i) (V n k)) :
    ∃ (γ : ℕ → ℕ) (κ : ProbabilityMeasure (I → RationalField)), StrictMono γ ∧
      Tendsto (fun n => ν.map (shiftSamples (V (γ n)))) atTop (𝓝 κ) ∧
      (∀ i, MeasurePreserving (fun X : I → RationalField => X i) (κ : Measure (I → RationalField)) (ν : Measure RationalField)) ∧
      iIndepFun (fun i (X : I → RationalField) => X i) (κ : Measure (I → RationalField)) := by
  have ht := slow_rational_stationary hμ hrad hf hσ ha hb hν
  obtain ⟨γ,κ,hγ,hκ⟩ := shiftSamples_subsequence ht V
  exact ⟨γ,κ,hγ,hκ,shiftSamples_marginal ht hκ,
    slow_distant_samples_independent hμ hrad hf hσ ha hb hX h hφ hν
      (hα.comp hγ.tendsto_atTop) (fun n => hd (γ n)) hκ⟩

theorem slow_rational_mixing (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalMixing ν := by
  intro I _ V hd
  apply tendsto_of_subseq_tendsto
  intro ns hn
  obtain ⟨γ,_,hγ⟩ := separating_translations
    (V := V ∘ ns) (fun _ _ h => (hd h).comp hn)
  obtain ⟨δ,κ,_,hκ,hm,hi⟩ := slow_separated_subsequence hμ hrad hf hσ ha hb hX h hφ hν
    (V := (V ∘ ns) ∘ γ) tendsto_natCast_atTop_atTop hγ
  rw [fieldCopies_unique hm hi] at hκ
  exact ⟨γ ∘ δ,hκ⟩

end FPP3
