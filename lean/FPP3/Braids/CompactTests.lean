module

public import FPP3.Braids.StretchSpatial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Testing existence over a compact family by finite open covers
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω ι V : Type*} [MeasurableSpace Ω] [TopologicalSpace V]
variable {A : ι → Set Ω} {U : ι → Set V} {L : Set V} {ω : Ω}

def compactTests (L : Set V) (U : ι → Set V) (A : ι → Set Ω) : Set Ω :=
  {ω | ∃ v ∈ L, ∀ i, v ∈ U i → ω ∈ A i}

omit [MeasurableSpace Ω] in
theorem compactTests_iff (hL : IsCompact L) (hU : ∀ i, IsOpen (U i)) :
    ω ∈ compactTests L U A ↔
      ∀ J : Finset ι, L ⊆ ⋃ i ∈ J, U i → ω ∈ ⋃ i ∈ J, A i := by
  constructor
  · rintro ⟨v,hv,ha⟩ J hJ
    obtain ⟨i,hi,hu⟩ := mem_iUnion₂.mp (hJ hv)
    exact mem_iUnion₂.mpr ⟨i,hi,ha i hu⟩
  intro h
  by_contra hn
  let B : Set ι := {i | ω ∉ A i}
  have hc : L ⊆ ⋃ i ∈ B, U i := by
    intro v hv
    by_contra he
    exact hn ⟨v,hv,fun i hi => Classical.byContradiction fun ha =>
      he (mem_iUnion₂.mpr ⟨i,ha,hi⟩)⟩
  obtain ⟨J,hJ,hf,hc'⟩ := hL.elim_finite_subcover_image (fun i (_ : i ∈ B) => hU i) hc
  obtain ⟨i,hi,ha⟩ := mem_iUnion₂.mp (h hf.toFinset (by simpa using hc'))
  exact hJ (hf.mem_toFinset.mp hi) ha

theorem compactTests_measurable [Countable ι] (hL : IsCompact L)
    (hU : ∀ i, IsOpen (U i)) (hA : ∀ i, MeasurableSet (A i)) :
    MeasurableSet (compactTests L U A) := by
  have he : compactTests L U A =
      ⋂ (J : Finset ι) (_ : L ⊆ ⋃ i ∈ J, U i), ⋃ i ∈ J, A i := by
    ext ω
    rw [compactTests_iff hL hU]
    simp only [mem_iInter]
  rw [he]
  exact MeasurableSet.iInter fun J => MeasurableSet.iInter fun _ =>
    MeasurableSet.iUnion fun i => MeasurableSet.iUnion fun _ => hA i

end FPP3
