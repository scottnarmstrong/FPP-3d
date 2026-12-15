module

public import FPP3.Braids.RationalGeodesic
public import FPP3.Braids.CriticalLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous point-to-point and free-endpoint geodesics on rational times
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}

variable {ν : ProbabilityMeasure RationalField}

theorem rational_flat_geodesic (hX : RationalComposes X) (hc : RationalCoercive X)
    (s t : ℚ) (hst : s < t) (x : BraidSpace) :
    ∃ γ : BudgetPath, γ s = (x,0) ∧ (γ t).2 = flatPrice (rationalStep s t hst) X x ∧
        RationalGeodesic X γ s t := by
  obtain ⟨y,hy⟩ := (flat_attained hc (rationalStep s t hst) x).1
  obtain ⟨γ,h₀,h₁,hγ⟩ := rational_geodesic hX s t hst x y
  exact ⟨γ,h₀,by rw [h₁]; exact hy,hγ⟩

theorem critical_geodesics (hν : CriticalLimit ν) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ (s t : ℚ) (hst : s < t) (x : BraidSpace),
      (∀ y : BraidSpace, ∃ γ : BudgetPath, γ s = (x,0) ∧ γ t = (y,X (rationalStep s t hst) (x,y)) ∧
      RationalGeodesic X γ s t) ∧
      (∃ γ : BudgetPath, γ s = (x,0) ∧ (γ t).2 = flatPrice (rationalStep s t hst) X x ∧
        RationalGeodesic X γ s t) := by
  obtain ⟨hC,_,_,_,_,_,hp,_⟩ := hν
  filter_upwards [hC,rational_coercive hp] with X hX hc
  intro s t hst x
  exact ⟨rational_geodesic hX s t hst x,rational_flat_geodesic hX hc s t hst x⟩

end FPP3
