module

public import FPP3.Prism.Collision
public import Mathlib.Probability.Independence.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Comparing restricted atoms to ordinary independent events

Two observations of the same capped atom need not be independent.
It suffices to find two observable supersets, one in each of two
independent sigma fields.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set

namespace FPP3

variable {Ω : Type*} {m l r : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {E L R F G T : Set Ω} {α : ℝ}

theorem mass_observable_bound (hm : m ≤ mΩ)
    (hE : MeasurableSet E) (hL : MeasurableSet[m] L)
    (hcap : ∀ᵐ ω ∂P, eventMass P m E ω ≤ α)
    (h : F ⊆ E ∩ L) : P.real F ≤ P.real L * α := by
  have hh : (∫ ω in L, eventMass P m E ω ∂P) ≤ ∫ _ in L, α ∂P :=
    setIntegral_mono_ae integrable_condExp.integrableOn (integrable_const α).integrableOn hcap
  rw [eventMass, setIntegral_condExp hm ((integrable_const _).indicator hE) hL,
    integral_indicator hE, setIntegral_const, setIntegral_const, smul_eq_mul, smul_eq_mul,
    mul_one, measureReal_restrict_apply hE] at hh
  exact (measureReal_mono h).trans hh

theorem independent_mass_product (hl : l ≤ mΩ) (hr : r ≤ mΩ) (hind : Indep l r P)
    (hE : MeasurableSet E) (hL : MeasurableSet[l] L) (hR : MeasurableSet[r] R)
    (hcapL : ∀ᵐ ω ∂P, eventMass P l E ω ≤ α) (hcapR : ∀ᵐ ω ∂P, eventMass P r E ω ≤ α)
    (hf : F ⊆ E ∩ L) (hg : G ⊆ E ∩ R) (ht : L ∩ R ⊆ T) :
    P.real F * P.real G ≤ α ^ 2 * P.real T := by
  have h₁ := mass_observable_bound hl hE hL hcapL hf
  have h₂ := mass_observable_bound hr hE hR hcapR hg
  have h₃ : P.real L * P.real R = P.real (L ∩ R) := by
    have hh := ((indep_iff_forall_indepSet P).mp hind L R hL hR).measure_inter_eq_mul
    rw [measureReal_def, measureReal_def, measureReal_def, hh, ENNReal.toReal_mul]
  calc
    _ ≤ (P.real L * α) * (P.real R * α) :=
      mul_le_mul h₁ h₂ measureReal_nonneg (measureReal_nonneg.trans h₁)
    _ = α ^ 2 * (P.real L * P.real R) := by ring
    _ ≤ _ := by
      rw [h₃]
      exact mul_le_mul_of_nonneg_left (measureReal_mono ht) (sq_nonneg _)

end FPP3
