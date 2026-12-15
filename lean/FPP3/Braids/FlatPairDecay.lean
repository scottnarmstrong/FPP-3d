module

public import FPP3.Braids.MovingPairMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Decay of the flat covariance along diverging spatial sequences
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
variable {I : Type} [Fintype I] {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

attribute [local instance] rational_second_countable rational_borel_space
variable {D : ℕ → BraidSpace} {G : RationalField → ℝ}

theorem unitFlat_pair_product (ν : ProbabilityMeasure RationalField) (v : BraidSpace) :
    (∫ X, unitFlat 0 (X false) * unitFlat 0 (X true) ∂(ν.map (shiftPair v) : Measure (Bool → RationalField))) =
      ∫ X, (unitFlat 0 * unitFlat v) X ∂(ν : Measure RationalField) := by
  have hm : Measurable (fun X : Bool → RationalField =>
      unitFlat 0 (X false) * unitFlat 0 (X true)) :=
    ((unitFlat_measurable 0).comp (measurable_pi_apply false)).mul
      ((unitFlat_measurable 0).comp (measurable_pi_apply true))
  rw [ProbabilityMeasure.toMeasure_map,integral_map
    (shiftPair_measurable v).aemeasurable hm.aestronglyMeasurable]
  change (∫ X, (unitFlat 0 ∘ translateRational 0 0) X *
    (unitFlat 0 ∘ translateRational 0 v) X ∂(ν : Measure RationalField)) = _
  rw [unitFlat_shift,unitFlat_shift,zero_add,zero_add]
  rfl

theorem flatCovariance_decay (hn : RationalNormalized ν) (ht : RationalStationary ν) (hp : RationalPressure ν)
    (hm : RationalMixing ν) (hD : Tendsto (fun n => ‖D n‖) atTop atTop) :
    Tendsto (fun n => flatCovariance ν (D n)) atTop (𝓝 0) := by
  have he := (moving_pair_moment ht hm hD (unitFlat_measurable 0)
    (unitFlat_memLp hn ht hp 0)).sub_const ((∫ X, unitFlat 0 X ∂(ν : Measure RationalField)) ^ 2)
  rw [sub_self] at he
  refine he.congr fun n => ?_
  rw [unitFlat_pair_product,flatCovariance,covariance_eq_sub
    (unitFlat_memLp hn ht hp 0) (unitFlat_memLp hn ht hp (D n)),
    (unitFlat_law ht (D n)).integral_eq,pow_two]

end FPP3
