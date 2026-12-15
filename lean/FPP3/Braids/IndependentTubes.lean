module

public import FPP3.Braids.MovingTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent approximations at pairwise receding centers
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
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {I : Type} {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

theorem independent_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hα : Tendsto α atTop atTop) (hβ : Tendsto β atTop atTop)
    (hW : ∀ n, 1 ≤ recordWidth M (β n) (L (β n)))
    (hd : ∀ n, Pairwise fun i k => 2*α n + 2 < dist (V n i) (V n k)) :
    (∀ n i, Measurable (tubeObservation hf hσ ha hb L M (β n) (α n) (V n i))) ∧
      (∀ n, iIndepFun (fun i => tubeObservation hf hσ ha hb L M (β n) (α n) (V n i)) μ) ∧
      ∀ i z, TendstoInMeasure μ (fun n ω => tubeObservation hf hσ ha hb L M (β n) (α n) (V n i) ω z -
      rationalObservation (translateRational 0 (V n i) (recordRational hf hσ hb L M (β n) ω)) z)
      atTop (fun _ => 0) := by
  refine ⟨fun n i => ?_,fun n => ?_,moving_tube hμ hrad hf hσ ha hb hX h hα hβ V⟩
  · exact (tubeObservation_regional hf hσ ha hb L M (β n) (α n) (V n i)).mono
      (regionInfo_le _) le_rfl
  · exact tube_observations_independent hμ hf hσ ha hb (hW n) (hd n)

end FPP3
