module

public import FPP3.Braids.StrictPrefixes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Arrival and departure data measured from the shifted slab exterior
-/

public section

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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}


theorem arrivalPrice_restrict (X : RationalField) (ℓ : ℝ) (p x : BraidSpace) (a : ℚ) :
    arrivalPrice (restrictRational 0 a X) ℓ p a x = arrivalPrice X ℓ p a x := by
  by_cases ha : 0 < a
  · have he : restrictRational 0 a X (rationalStep 0 a ha) = X (rationalStep 0 a ha) :=
      restrictRational_eq (by simp [stepStart,rationalStep]) le_rfl _
    simp only [arrivalPrice,dite_eq_left ha,flatPrice,arrivalField,he]
  simp only [arrivalPrice,dite_eq_right ha]

theorem departurePrice_restrict (X : RationalField) (x : BraidSpace) (b : ℚ) :
    departurePrice (restrictRational b 1 X) b x = departurePrice X b x := by
  by_cases hb : b < 1
  · have he : restrictRational b 1 X (rationalStep b 1 hb) = X (rationalStep b 1 hb) :=
      restrictRational_eq (i := rationalStep b 1 hb) (b := 1) le_rfl
        (by simp [stepEnd,rationalStep]) X
    simp only [departurePrice,dite_eq_left hb,flatPrice,he]
  simp only [departurePrice,dite_eq_right hb]

theorem entranceDelay_restrict (X : RationalField) (ℓ : ℝ) (p q x : BraidSpace) (a : ℚ) :
    entranceDelay (restrictRational 0 a X) ℓ p q a x = entranceDelay X ℓ p q a x := by
  rw [entranceDelay,entranceDelay,arrivalPrice_restrict,arrivalPrice_restrict]

theorem hatExterior_observed (N j : ℕ) :
    Measurable[hatExteriorInfo N j] (hatExterior N j) := Measurable.of_comap_le le_rfl

theorem exterior_evaluation {Ω E Z : Type*} {mΩ : MeasurableSpace Ω} [MeasurableSpace E]
    [MeasurableSpace Z] {g : E × Z → ℝ} {a : Ω → E} {f : Ω → ℝ} (z : Z)
    (hg : Measurable g) (ha : Measurable[mΩ] a) (he : ∀ X, f X = g (a X,z)) :
    Measurable[mΩ] f := by
  rw [funext he]
  exact hg.comp (ha.prodMk measurable_const)

theorem arrivalPrice_exterior (N j : ℕ) (ℓ : ℝ) (p x : BraidSpace) :
    Measurable[hatExteriorInfo N j] (fun X => arrivalPrice X ℓ p (hatTime N (j-1)) x) := by
  have he (X : RationalField) : arrivalPrice X ℓ p (hatTime N (j-1)) x =
      arrivalPrice (hatExterior N j X).1 ℓ p (hatTime N (j-1)) x :=
    (arrivalPrice_restrict _ _ _ _ _).symm
  exact exterior_evaluation (mΩ:=hatExteriorInfo N j) x (arrivalPrice_measurable ℓ p (hatTime N (j-1)))
    (hatExterior_observed N j).fst he

theorem departurePrice_exterior (N j : ℕ) (x : BraidSpace) :
    Measurable[hatExteriorInfo N j] (fun X => departurePrice X (hatTime N (j+1)) x) := by
  have he (X : RationalField) : departurePrice X (hatTime N (j+1)) x =
      departurePrice (hatExterior N j X).2 (hatTime N (j+1)) x :=
    (departurePrice_restrict _ _ _).symm
  exact exterior_evaluation (mΩ:=hatExteriorInfo N j) x (departurePrice_measurable (hatTime N (j+1)))
    (hatExterior_observed N j).snd he

end FPP3
