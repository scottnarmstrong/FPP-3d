module

public import FPP3.Slow.SlowCanonicalPressure
public import FPP3.Slow.SlowExpectations
public import FPP3.Slow.SlowGridReward
public import FPP3.Slow.SlowJumpTail
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.LimitPressure
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pressure in the limiting directed field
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
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

theorem slow_jump_mean_convergence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) (k : BraidLabel) :
    Integrable (jumpReward i r R k) (ν : Measure RationalField) ∧
      Tendsto (fun j => slowJumpWeight μ hf hσ hb L M (φ j) i r R k) atTop
        (𝓝 (jumpMean ν i r R k)) := by
  obtain ⟨K,_,hh⟩ := slowRecord_jump_moments hμ hrad hf hσ ha hb hX h i hr
    (by positivity : 0 < 2*R) k
  obtain ⟨hi,ht⟩ := slow_rational_mean_convergence hμ hf hσ ha hb hφ hν
    (jumpReward_continuous i hr.le R k) (fun X => (jumpReward_pos _ _ _ _ X).le)
    (jumpReward_continuous i hr.le (2*R) k) (fun X => (jumpReward_sq i r R k X).le) hh
  have he := hφ.tendsto_atTop.eventually (slowJumpWeight_eventually μ hf hσ hb h i r R k)
  exact ⟨hi,ht.congr' (he.mono fun _ hh => hh.symm)⟩

theorem slow_pressure_convergence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) :
    Summable (jumpMean ν i r R) ∧
      Tendsto (fun j => ∑' k, slowJumpWeight μ hf hσ hb L M (φ j) i r R k) atTop
        (𝓝 (∑' k, jumpMean ν i r R k)) := by
  obtain ⟨c,K,hc,_,hh⟩ := slow_gaussian_jump_tail hμ hrad hf hσ ha hb hX h i hr hR
  have ht (k : BraidLabel) := (slow_jump_mean_convergence hμ hrad hf hσ ha hb hX h hφ hν i hr hR k).2
  have he := hφ.tendsto_atTop.eventually hh
  have hb' (k : BraidLabel) : jumpMean ν i r R k ≤ K * exp (-c * zNorm k ^ 2) :=
    le_of_tendsto (ht k) (he.mono fun _ hj => hj k)
  refine ⟨label_gaussian_domination hc (jumpMean_nonneg ν i r R) hb',
    tendsto_tsum_of_dominated_convergence ((label_gaussian_summable hc).mul_left K) ht ?_⟩
  filter_upwards [he] with j hj
  intro k
  rw [Real.norm_eq_abs,abs_of_nonneg (slowJumpWeight_nonneg μ hf hσ hb L M (φ j) i r R k)]
  exact hj k

theorem slow_rational_pressure_lower (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) :
    1 ≤ ∑' k, jumpMean ν i r R k := by
  apply le_of_forall_pos_le_add
  intro δ hδ
  have hh := ge_of_tendsto (slow_pressure_convergence hμ hrad hf hσ ha hb hX h hφ hν i hr hR).2
    (hφ.tendsto_atTop.eventually (slow_canonical_pressure hμ hrad hf hσ ha hb hX h i hr hR hδ))
  linarith [Real.add_one_le_exp (-δ)]

theorem slow_rational_pressure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalPressure ν := by
  intro i r R hr hR
  exact ⟨fun k => (slow_jump_mean_convergence hμ hrad hf hσ ha hb hX h hφ hν i hr hR k).1,
    (slow_pressure_convergence hμ hrad hf hσ ha hb hX h hφ hν i hr hR).1,
    slow_rational_pressure_lower hμ hrad hf hσ ha hb hX h hφ hν i hr hR⟩

end FPP3
