module

public import FPP3.Slow.SlowObservations
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.IndependentTubes
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Localization about moving axes and asymptotic independence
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
variable {I : Type} {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

theorem slow_moving_tube (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hα : Tendsto α atTop atTop) (hβ : Tendsto β atTop atTop)
    (V : ℕ → I → BraidSpace) (i : I) (z : RationalSite) :
    TendstoInMeasure μ (fun n ω => slowTubeObservation hf hσ ha hb L M (β n) (α n) (V n i) ω z -
      rationalObservation (translateRational 0 (V n i) (slowRational hf hσ hb L M (β n) ω)) z)
      atTop (fun _ => 0) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slow_tube_observation_tail hμ hrad hf hσ ha hb hX h z
  apply vanishing_mismatch hC hα
  filter_upwards [hβ.eventually hh,hα.eventually (eventually_ge_atTop 0)] with n hn hn'
  exact hn (V n i) (α n) hn'

theorem slow_independent_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hα : Tendsto α atTop atTop) (hβ : Tendsto β atTop atTop)
    (hW : ∀ n, 1 ≤ slowWidth M (β n) (L (β n)))
    (hd : ∀ n, Pairwise fun i k => 2*α n + 2 < dist (V n i) (V n k)) :
    (∀ n i, Measurable (slowTubeObservation hf hσ ha hb L M (β n) (α n) (V n i))) ∧
      (∀ n, iIndepFun (fun i => slowTubeObservation hf hσ ha hb L M (β n) (α n) (V n i)) μ) ∧
      ∀ i z, TendstoInMeasure μ (fun n ω => slowTubeObservation hf hσ ha hb L M (β n) (α n) (V n i) ω z -
      rationalObservation (translateRational 0 (V n i) (slowRational hf hσ hb L M (β n) ω)) z)
      atTop (fun _ => 0) := by
  refine ⟨fun n i => ?_,fun n => ?_,slow_moving_tube hμ hrad hf hσ ha hb hX h hα hβ V⟩
  · exact (slow_tubeObservation_regional hf hσ ha hb L M (β n) (α n) (V n i)).mono
      (regionInfo_le _) le_rfl
  · exact slow_tube_observations_independent hμ hf hσ ha hb (hW n) (hd n)

end FPP3
