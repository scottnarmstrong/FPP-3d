module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowTimeIndependence
public import FPP3.Braids.TimeIndependence
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence of the limiting field across time intervals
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
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {I : Type} {α β : I → ℝ} {D : Setting 2} {ρ : ℝ}
variable {U : ℕ → D.Ω → RationalField}

theorem slow_slab_array [Countable I] (hD : D.IsNormalized) (hb : D.IsUpperBound b)
    (h : SlowEnvelope P F M L)
    (hU : ∀ j ω i x y, U j ω i (x,y) =
      (D.passTime ω (slowPoint L M j (stepStart i) x) (slowPoint L M j (stepEnd i) y) -
        (stepEnd i-stepStart i)*L j)/slowScale M j (L j))
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i))) :
    ∃ V : ℕ → I → D.Ω → RationalSite → ℝ,
      (∀ j i, Measurable (V j i)) ∧ (∀ j, iIndepFun (V j) D.P) ∧
        ∀ i z, TendstoInMeasure D.P (fun j ω => V j i ω z -
          rationalObservation (restrictRational (α i) (β i) (U j ω)) z)
          atTop (fun _ => 0) := by
  choose V hm he using fun i z => slow_slab_restriction hD hb h hU (α i) (β i) z
  let G := fun j i ω z => V i z j ω
  have hc (j : ℕ) (i : I) :
      Measurable[D.info (scaledSlab (L j) (α i) (β i)).set] (G j i) :=
    slab_row_measurable (fun z => hm i z j)
  exact ⟨G,fun j i => (hc j i).mono (D.info_le _) le_rfl,
    fun j => independent_slab_observations D (slow_length_pos h j) hd (hc j),he⟩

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
variable {I : Type} {α β : I → ℝ} {D : Setting 2} {ρ : ℝ}
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

theorem slow_canonical_slab_array [Countable I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i))) :
    ∃ V : ℕ → I → WhiteNoiseConfig (Pt 2) → RationalSite → ℝ,
      (∀ j i, Measurable (V j i)) ∧ (∀ j, iIndepFun (V j) μ) ∧
        ∀ i z, TendstoInMeasure μ (fun j ω => V j i ω z -
          rationalObservation (restrictRational (α i) (β i) (slowRational hf hσ hb L M j ω)) z)
          atTop (fun _ => 0) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  exact slow_slab_array (D := X) (b := b) (P := μ) (L := L) (M := M)
    (α := α) (β := β) (U := slowRational hf hσ hb L M) hn
    (show X.IsUpperBound b from fun _ _ => (hb _).2) h (fun _ _ _ _ _ => rfl) hd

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
variable {I : Type} {α β : I → ℝ} {D : Setting 2} {ρ : ℝ}

theorem slow_rational_independent (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalIndependent ν := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  intro I _ α β hd
  obtain ⟨V,hm,hi,he⟩ := slow_canonical_slab_array hμ hrad hf hσ ha hb hX h hd
  refine observed_limit_independent (U := fun i => restrictRational (α i) (β i))
    (e := rationalObservation) (Y := fun j => V (φ j))
    (slow_rational_distribution hμ hf hσ ha hb hν)
    (fun i => (restrictRational_continuous (α i) (β i)).measurable)
    (.of_eval fun z => (rationalObservation_continuous z).measurable)
    rationalObservation_generates
    (fun i z => (rationalObservation_continuous z).comp
      (restrictRational_continuous (α i) (β i)))
    (fun j => hm (φ j)) (fun j => hi (φ j)) ?_
  exact fun i z => (he i z).comp hφ.tendsto_atTop

end

end FPP3
