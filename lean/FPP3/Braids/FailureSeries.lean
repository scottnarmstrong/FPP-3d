module

public import FPP3.Braids.FamilyCompact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Adding countably many exceptional probabilities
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
variable {T D : ℝ}
open scoped NNReal
variable {α : ℕ → ℝ≥0} {ζ : ℝ≥0∞}

theorem nnreal_failure [IsFiniteMeasure P] {E : Set Ω} {r : ℝ≥0} (h : P.real E ≤ r) :
    P E ≤ (r:ℝ≥0∞) := by
  have hh := ENNReal.ofReal_le_ofReal h
  rwa [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _),ENNReal.ofReal_coe_nnreal] at hh

theorem failure_series [IsFiniteMeasure P] {E : Set Ω} {A : ℕ → Set Ω}
    (h : E ⊆ ⋃ n, A n) (hA : ∀ n, P.real (A n) ≤ α n)
    (hα : (∑' n, (α n:ℝ≥0∞)) < ζ) : P E ≤ ζ :=
  (measure_mono h).trans ((measure_iUnion_le A).trans
    ((ENNReal.tsum_le_tsum (fun n => nnreal_failure (hA n))).trans hα.le))

theorem slice_family_failure [IsFiniteMeasure P] {U : Ω → BraidSlice} {ρ : ℕ → ℝ}
    (h₀ : P.real {ω | ¬ |U ω 0| ≤ K} ≤ α 0)
    (h : ∀ n : ℕ, P.real {ω | ¬ HasSpatialModulus (U ω) ((n:ℝ)+1) (ρ n)
      (1/((n:ℝ)+1))} ≤ α (n+1))
    (hα : (∑' n, (α n:ℝ≥0∞)) < ζ) :
    P {ω | U ω ∉ closure (sliceFamily K ρ)} ≤ ζ := by
  let A : ℕ → Set Ω
    | 0 => {ω | ¬ |U ω 0| ≤ K}
    | n+1 => {ω | ¬ HasSpatialModulus (U ω) ((n:ℝ)+1) (ρ n) (1/((n:ℝ)+1))}
  refine failure_series (A := A) ?_ ?_ hα
  · intro ω hω
    by_contra he
    apply hω
    refine subset_closure (show U ω ∈ sliceFamily K ρ from ⟨?_,?_⟩)
    · exact of_not_not fun h' => he (mem_iUnion.mpr ⟨0,h'⟩)
    · exact fun n => of_not_not fun h' => he (mem_iUnion.mpr ⟨n+1,h'⟩)
  · rintro (_|n)
    · exact h₀
    exact h n

end FPP3
