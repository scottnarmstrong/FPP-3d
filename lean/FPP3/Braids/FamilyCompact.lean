module

public import FPP3.Braids.FamilyContinuity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact containment of spatial slices by Arzelà–Ascoli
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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {F₀ : BraidPair → ℝ} {w : BraidPair} {N n : ℕ}
variable {ρ : ℕ → ℝ}

theorem sliceFamily_compact (K : ℝ) (hρ : ∀ n, 0 < ρ n) :
    IsCompact (closure (sliceFamily K ρ)) := by
  have hc : ⋃₀ {A : Set BraidPair | IsCompact A} = univ :=
    eq_univ_iff_forall.mpr fun w => mem_sUnion_of_mem (mem_singleton w) isCompact_singleton
  let : T2Space (UniformOnFun BraidPair ℝ {A | IsCompact A}) :=
    UniformOnFun.t2Space_of_covering hc
  refine ArzelaAscoli.isCompact_closure_of_isClosedEmbedding
    (F := ContinuousMap.toFun) (𝔖 := {A : Set BraidPair | IsCompact A})
    (fun _ hA => hA) ContinuousMap.isUniformEmbedding_toUniformOnFunIsCompact.isClosedEmbedding
    (fun A _ => (sliceFamily_equicontinuous K hρ).equicontinuousOn A) ?_
  intro _ _ w _
  obtain ⟨B,hB⟩ := sliceFamily_range K hρ w
  exact ⟨Icc (-B) B,isCompact_Icc,fun S hS => abs_le.mp (hB S hS)⟩

end FPP3
