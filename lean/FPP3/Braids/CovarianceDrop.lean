module

public import FPP3.Braids.CovarianceRays
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A strictly positive covariance drop at finite positive separations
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

theorem critical_covariance_drop (hν : CriticalLimit ν) :
    ∀ e : BraidSpace, ‖e‖ = 1 → ∃ s t : ℝ, 0 < s ∧ s < t ∧
      flatCovariance ν (t • e) < flatCovariance ν (s • e) := by
  intro e he
  obtain ⟨h₀,h₁,h₂⟩ := critical_covariance_rays hν e he
  have hh := h₁.eventually (lt_mem_nhds (half_lt_self h₀))
  have hk := h₂.eventually (gt_mem_nhds (half_pos h₀))
  obtain ⟨n,hn,hs,ht⟩ := ((eventually_gt_atTop 1).and (hh.and hk)).exists
  have hn' : 1 < (n:ℝ) := by exact_mod_cast hn
  refine ⟨1/((n:ℝ)+1),n,by positivity,?_,ht.trans hs⟩
  refine lt_trans ?_ hn'
  rw [div_lt_one (by positivity)]
  linarith

end FPP3
