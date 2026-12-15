module

public import FPP3.Braids.SlabRestriction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent observation rows from the disjoint time slabs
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
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {I : Type} {α β : I → ℝ} {D : Setting 2} {ρ : ℝ}
variable {U : ℕ → D.Ω → RationalField}

omit [MeasurableSpace Ω] in
theorem slab_row_measurable {m : MeasurableSpace Ω} {Y : Ω → RationalSite → ℝ}
    (h : ∀ z, Measurable[m] (fun ω => Y ω z)) : Measurable[m] Y := by
  let : MeasurableSpace Ω := m
  exact .of_eval h

theorem slab_array [Countable I] (hD : D.IsNormalized) (hb : D.IsUpperBound b)
    (h : CriticalRecords P F M L)
    (hU : ∀ j ω i x y, U j ω i (x,y) =
      (D.passTime ω (recordPoint L M j (stepStart i) x) (recordPoint L M j (stepEnd i) y) -
        (stepEnd i-stepStart i)*L j)/recordScale M j (L j))
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i))) :
    ∃ V : ℕ → I → D.Ω → RationalSite → ℝ,
      (∀ j i, Measurable (V j i)) ∧ (∀ j, iIndepFun (V j) D.P) ∧
        ∀ i z, TendstoInMeasure D.P (fun j ω => V j i ω z -
          rationalObservation (restrictRational (α i) (β i) (U j ω)) z)
          atTop (fun _ => 0) := by
  choose V hm he using fun i z => slab_restriction hD hb h hU (α i) (β i) z
  let G := fun j i ω z => V i z j ω
  have hc (j : ℕ) (i : I) :
      Measurable[D.info (scaledSlab (L j) (α i) (β i)).set] (G j i) :=
    slab_row_measurable (fun z => hm i z j)
  exact ⟨G,fun j i => (hc j i).mono (D.info_le _) le_rfl,
    fun j => independent_slab_observations D (critical_length_pos h j) hd (hc j),he⟩

end FPP3
