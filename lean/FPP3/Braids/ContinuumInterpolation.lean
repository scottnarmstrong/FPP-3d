module

public import FPP3.Braids.InterpolationTail
public import FPP3.Braids.RationalTimeLimit
public import FPP3.Braids.LocalLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A rational critical limit with interpolation, local lowering and paired comparison
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {Y : RationalField} {A' : Set RationalField}
attribute [local instance] rational_polish

def InterpolatedLimit (ν : ProbabilityMeasure RationalField) : Prop :=
  CriticalLimit ν ∧ RationalSpatialIndependence ν ∧ RationalPairComparison ν ∧
  RationalAssociated ν ∧ RationalTimeContinuous ν ∧
  ∃ C : ℝ, 0 < C ∧ ∀ o : ℚ, ∀ v : ℝ, 0 ≤ v →
    (ν : Measure RationalField).real {X | ¬ RationalInterpolation X o ((1:ℝ)/3) C v} ≤ 5000 * exp (-v)

theorem rational_interpolated_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      InterpolatedLimit ν := by
  obtain ⟨φ,ν,hφ,hν,hc,hs,hp,ha'⟩ :=
    rational_associated_limit hμ hrad hf hσ ha hb hX h hf₀ hm
  have ht := rational_time_limit hμ hrad hf hσ ha hb hX h hφ hν
  exact ⟨φ,ν,hφ,hν,hc,hs,hp,ha',ht,critical_interpolation hc ht⟩

theorem continuum_interpolated_limit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hf₀ : ∀ x, 0 ≤ f x) (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) ≤
          n ^ ((1 : ℝ)/3 - ε)) :
    ∃ ν : ProbabilityMeasure RationalField, InterpolatedLimit ν ∧
      ∀ e : BraidSpace, ‖e‖ = 1 → ∃ s t : ℝ, 0 < s ∧ s < t ∧
      flatCovariance ν (t • e) < flatCovariance ν (s • e) := by
  let μ := P.map W
  have hμ : IsWhiteNoise id μ := IsotropicVariance.Paper.Proofs.Bridge.isWhiteNoise_id_map hW
  obtain ⟨d,hm⟩ := signed_response_order hd
  obtain ⟨u,M,L,hu,hX,h⟩ := continuum_critical_records hW hrad hf hσ ha hb hfail
  obtain ⟨_,ν,_,_,hν⟩ := rational_interpolated_limit hμ hrad hf (hσ.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) hX h hf₀
    (d := d) (fun x y hxy => div_le_div_of_nonneg_right (hm x y hxy) hu.le)
  exact ⟨ν,hν,critical_covariance_drop hν.1⟩

end FPP3
