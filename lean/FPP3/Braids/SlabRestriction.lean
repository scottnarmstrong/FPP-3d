module

public import FPP3.Braids.RationalRestriction
public import FPP3.Braids.SlabCoordinates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximating every observation of a time-restricted field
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

theorem slab_restriction (hD : D.IsNormalized) (hb : D.IsUpperBound b)
    (h : CriticalRecords P F M L)
    (hU : ∀ j ω i x y, U j ω i (x,y) =
      (D.passTime ω (recordPoint L M j (stepStart i) x) (recordPoint L M j (stepEnd i) y) -
        (stepEnd i-stepStart i)*L j)/recordScale M j (L j))
    (t u : ℝ) (z : RationalSite) :
    ∃ V : ℕ → D.Ω → ℝ, (∀ j, Measurable[D.info (scaledSlab (L j) t u).set] (V j)) ∧
      TendstoInMeasure D.P (fun j ω => V j ω -
        rationalObservation (restrictRational t u (U j ω)) z) atTop (fun _ => 0) := by
  obtain ⟨i,x,y⟩ := z
  by_cases hi : t ≤ stepStart i ∧ stepEnd i ≤ u
  · obtain ⟨V,hm,he⟩ := slab_coordinates hD hb h (step_order i) x y
    refine ⟨V,fun j => (hm j).mono (D.info_mono
      (scaledSlab_mono (critical_length_pos h j).le hi.1 hi.2)) le_rfl,?_⟩
    simp only [rationalObservation,restrictRational_eq hi.1 hi.2,hU]
    exact he
  refine ⟨fun _ _ => 0,fun _ => measurable_const,?_⟩
  rw [tendstoInMeasure_iff_norm]
  intro ε hε
  simp [rationalObservation,restrictRational_zero hi,hε.not_ge]

end FPP3
