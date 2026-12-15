module

public import FPP3.Braids.PairCopies
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convergence of product moments for any square-integrable Borel observation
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

theorem moving_pair_moment (ht : RationalStationary ν) (hm : RationalMixing ν)
    (hD : Tendsto (fun n => ‖D n‖) atTop atTop)
    (hG : Measurable G) (hi : MemLp G 2 (ν : Measure RationalField)) :
    Tendsto (fun n => ∫ X, G (X false) * G (X true) ∂(ν.map (shiftPair (D n)) : Measure (Bool → RationalField))) atTop
      (𝓝 ((∫ X, G X ∂(ν : Measure RationalField)) ^ 2)) := by
  let : MetrizableSpace RationalField := inferInstance
  rw [← fieldCopies_product ν hG]
  exact pair_weak_limit (shiftPair_mixing hm hD) (continuous_apply false) (continuous_apply true)
    (fun n => shiftPair_marginal ht (D n) false) (fun n => shiftPair_marginal ht (D n) true)
    (fieldCopies_marginal ν false) (fieldCopies_marginal ν true) hi

end FPP3
