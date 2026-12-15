module

public import FPP3.Braids.JumpMeanConvergence
public import FPP3.Braids.RecordSummability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing the sum over all transverse labels through the weak limit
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

theorem jumpMean_nonneg (ν : ProbabilityMeasure RationalField) (i : RationalStep)
    (r R : ℝ) (k : BraidLabel) :
    0 ≤ jumpMean ν i r R k :=
  integral_nonneg (fun _ => (jumpReward_pos _ _ _ _ _).le)

theorem pressure_convergence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) (hr : 0 < r) (hR : 0 < R) :
    Summable (jumpMean ν i r R) ∧
      Tendsto (fun j => ∑' k, recordJumpWeight μ hf hσ hb L M (φ j) i r R k) atTop
        (𝓝 (∑' k, jumpMean ν i r R k)) := by
  obtain ⟨c,K,hc,_,hh⟩ := gaussian_jump_tail hμ hrad hf hσ ha hb hX h i hr hR
  have ht (k : BraidLabel) := (jump_mean_convergence hμ hrad hf hσ ha hb hX h hφ hν i hr hR k).2
  have he := hφ.tendsto_atTop.eventually hh
  have hb' (k : BraidLabel) : jumpMean ν i r R k ≤ K * exp (-c * zNorm k ^ 2) :=
    le_of_tendsto (ht k) (he.mono fun _ hj => hj k)
  refine ⟨label_gaussian_domination hc (jumpMean_nonneg ν i r R) hb',
    tendsto_tsum_of_dominated_convergence ((label_gaussian_summable hc).mul_left K) ht ?_⟩
  filter_upwards [he] with j hj
  intro k
  rw [Real.norm_eq_abs,abs_of_nonneg (recordJumpWeight_nonneg μ hf hσ hb L M (φ j) i r R k)]
  exact hj k

end FPP3
