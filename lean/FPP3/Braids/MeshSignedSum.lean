module

public import FPP3.Braids.MeshMass
public import FPP3.Braids.SiteGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed site sum as an integral on the mesh
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}
variable {ι κ : Type*} {y₂ : MarkCenter} {K₀ : ℝ} {ν₀ : Measure Ω}
variable {μ : Measure Ω} [IsProbabilityMeasure μ] {f : Ω → ℝ} {D₀ : Set Ω}
variable {g₀ : ι → Ω → ℝ} {A₀ : ι → Set Ω} {J₂ : κ → ι → Set Ω} {S₀ : Finset κ}
variable {P₀ P₁ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
variable {o₀ : MeshSite ν (1/5) n}


theorem meshSite_sum (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (f : ℕ → BraidLabel → ℝ) :
    ∑ o : MeshSite ν (1/5) n, f o.1.val o.2.val =
      ∑ j ∈ Finset.range (2^n), ∑ k ∈ siteLabels (motionWidth ν (1/5) n) ((2^n:ℕ):ℝ),
        f j k := by
  rw [Fintype.sum_prod_type,← Fin.sum_univ_eq_sum_range,Nat.cast_pow,Nat.cast_ofNat]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_coe_sort _ (f j.val)

theorem meshSigned_sum (ν : ProbabilityMeasure RationalField) (n : ℕ)
    (ℓ : ℝ) (p e₀ : BraidSpace) (d B : ℝ) (P₀ P₁ : RationalField → RationalTrajectory) :
    ∑ o : MeshSite ν (1/5) n, ∫ X, meshSigned ν n ℓ p e₀ d B P₀ P₁ o X ∂(ν : Measure RationalField) =
      siteSum ν (2^n) ℓ p e₀ d B (motionWidth ν (1/5) n) P₀ P₁ :=
  meshSite_sum ν n (fun j k => ∫ X, siteIntegral (2^n) (j+1) ℓ 0 p e₀ ((2^n:ℕ):ℝ)
    d B (motionWidth ν (1/5) n) (P₀ X) (P₁ X) X k ∂(ν : Measure RationalField))

theorem siteSum_le_mass (hw : Measurable P₀) (hw' : Measurable P₁)
    (hd : 0 ≤ d) (hB : 0 ≤ B) (ν : ProbabilityMeasure RationalField)
    (n : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) :
    siteSum ν (2^n) ℓ p e₀ d B (motionWidth ν (1/5) n) P₀ P₁ ≤
      ∑ o : MeshSite ν (1/5) n, ∫ X, meshMass ν n ℓ p e₀ d B P₀ P₁ o X ∂(ν : Measure RationalField) := by
  rw [← meshSigned_sum]
  refine Finset.sum_le_sum fun o _ => ?_
  obtain ⟨hl,hr⟩ := meshMass_integrable hw hw' hd hB ℓ p e₀ o
  exact integral_mono hl hr fun X => (le_abs_self _).trans
    (meshMass_bound hd hB ℓ p e₀ P₀ P₁ o X).1

end FPP3
