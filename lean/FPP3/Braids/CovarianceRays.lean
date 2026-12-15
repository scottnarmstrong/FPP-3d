module

public import FPP3.Braids.CriticalLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The covariance at the two ends of any spatial ray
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

theorem critical_covariance_rays (hν : CriticalLimit ν)
    (e : BraidSpace) (he : ‖e‖ = 1) :
    0 < flatCovariance ν 0 ∧
      Tendsto (fun n : ℕ => flatCovariance ν ((1/((n:ℝ)+1)) • e)) atTop (𝓝 (flatCovariance ν 0)) ∧
      Tendsto (fun n : ℕ => flatCovariance ν ((n:ℝ) • e)) atTop (𝓝 0) := by
  obtain ⟨_,_,hn,ht,hs,_,hp,hm⟩ := hν
  refine ⟨flatCovariance_pos hn ht hs hp,?_,?_⟩
  · have hh := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const e
    rw [zero_smul] at hh
    exact ((flatCovariance_continuous hn ht hp).tendsto 0).comp hh
  · refine flatCovariance_decay hn ht hp hm ?_
    simpa [norm_smul,he] using (tendsto_natCast_atTop_atTop (R := ℝ))

end FPP3
