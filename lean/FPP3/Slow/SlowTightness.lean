module

public import FPP3.Slow.SlowContinuity
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RationalLimit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tightness and subsequential convergence of slow records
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
open scoped NNReal
variable {α : ℕ → ℝ≥0} {ζ : ℝ≥0∞}

theorem slow_slice_window_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) :
    IsTightMeasureSet {ν | ∃ (j : ℕ) (t u : ℝ), u-t ∈ Icc c d ∧
      ν = μ.map (slowSlice hf hσ hb L M j t u)} := by
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ζ hζ
  obtain ⟨S,hS,hh⟩ := slow_slice_containment hμ hrad hf hσ ha hb hX h hc hd hζ
  refine ⟨S,hS,?_⟩
  rintro _ ⟨j,t,u,htu,rfl⟩
  rw [Measure.map_apply (slowSlice_measurable hf hσ ha hb L M j t u)
    hS.isClosed.measurableSet.compl]
  exact hh j t u htu

theorem slow_slice_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) (htu : t < u) :
    IsTightMeasureSet (range fun j => μ.map (slowSlice hf hσ hb L M j t u)) := by
  have hh := slow_slice_window_tight hμ hrad hf hσ ha hb hX h (sub_pos.mpr htu) (sub_pos.mpr htu)
  refine hh.subset ?_
  rintro _ ⟨j,rfl⟩
  exact ⟨j,t,u,⟨le_rfl,le_rfl⟩,rfl⟩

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

theorem slow_rational_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) :
    IsTightMeasureSet (range fun j => μ.map (slowRational hf hσ hb L M j)) :=
  countable_joint_tight (slowRational_measurable hf hσ ha hb L M)
    (fun i => slow_slice_tight hμ hrad hf hσ ha hb hX h (step_order i))

theorem slow_rational_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  exact tight_law_subsequence (slowRational_measurable hf hσ ha hb L M)
    (slow_rational_tight hμ hrad hf hσ ha hb hX h)

end

end FPP3
