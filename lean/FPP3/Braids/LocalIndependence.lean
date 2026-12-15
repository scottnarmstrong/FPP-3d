module

public import FPP3.Braids.LocalTests
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence after approximation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}
variable {T : ℕ → Ω → Ξ} {M M₁ M₂ : ℕ → MeasurableSpace Ω}
variable {A B : Set Ξ} {F₁ F₂ : Ξ → ℝ}


variable [TopologicalSpace Ξ] [OpensMeasurableSpace Ξ] [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

theorem local_event_covariance (h : UnitWeakLimit P T Q)
    (h₁ : ∀ j, M₁ j ≤ mΩ) (h₂ : ∀ j, M₂ j ≤ mΩ)
    (hi : ∀ᶠ j in atTop, Indep (M₁ j) (M₂ j) P)
    (hA : LocalEvent P T M₁ Q A) (hB : LocalEvent P T M₂ Q B) :
    testCovariance Q (eventTest A) (eventTest B) = 0 := by
  by_contra hn
  let r := |testCovariance Q (eventTest A) (eventTest B)|
  have hr : 0 < r := abs_pos.mpr hn
  have he : 0 < r/10 := by positivity
  obtain ⟨F₁,hf,hf',he₁,hl⟩ := hA.2 _ he
  obtain ⟨F₂,hg,hg',he₂,hr'⟩ := hB.2 _ he
  have hs := local_covariance_bound h h₁ h₂ hi hf hf' hg hg' hl hr'
  have ht := testCovariance_gap (P := Q)
    (eventTest_unit A) (eventTest_measurable hA.1)
    (eventTest_unit B) (eventTest_measurable hB.1)
    hf' hf.measurable hg' hg.measurable
  have hh : r ≤ |testCovariance Q (eventTest A) (eventTest B) - testCovariance Q F₁ F₂| +
      |testCovariance Q F₁ F₂| := by
    simpa only [sub_add_cancel] using
      abs_add_le (testCovariance Q (eventTest A) (eventTest B) - testCovariance Q F₁ F₂)
        (testCovariance Q F₁ F₂)
  linarith only [hh,ht,hs,he₁,he₂,hr]

theorem local_event_product (h : UnitWeakLimit P T Q)
    (h₁ : ∀ j, M₁ j ≤ mΩ) (h₂ : ∀ j, M₂ j ≤ mΩ)
    (hi : ∀ᶠ j in atTop, Indep (M₁ j) (M₂ j) P)
    (hA : LocalEvent P T M₁ Q A) (hB : LocalEvent P T M₂ Q B) : Q (A ∩ B) = Q A * Q B := by
  have hh := local_event_covariance h h₁ h₂ hi hA hB
  rw [testCovariance_event Q hA.1 hB.1,sub_eq_zero] at hh
  apply (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _)
    (ENNReal.mul_ne_top (measure_ne_top _ _) (measure_ne_top _ _))).mp
  rw [ENNReal.toReal_mul]
  exact hh

theorem local_indepSets (h : UnitWeakLimit P T Q)
    (h₁ : ∀ j, M₁ j ≤ mΩ) (h₂ : ∀ j, M₂ j ≤ mΩ)
    (hi : ∀ᶠ j in atTop, Indep (M₁ j) (M₂ j) P) :
    IndepSets {A | LocalEvent P T M₁ Q A} {B | LocalEvent P T M₂ Q B} Q := by
  refine indepSets_iff_singleton_indepSets.mpr fun A hA => IndepSets.symm ?_
  refine indepSets_iff_singleton_indepSets.mpr fun B hB => IndepSets.symm ?_
  exact indepSets_singleton_iff.mpr (local_event_product h h₁ h₂ hi hA hB)

theorem local_independence (h : UnitWeakLimit P T Q)
    (h₁ : ∀ j, M₁ j ≤ mΩ) (h₂ : ∀ j, M₂ j ≤ mΩ)
    (hi : ∀ᶠ j in atTop, Indep (M₁ j) (M₂ j) P) :
    Indep (MeasurableSpace.generateFrom {A | LocalEvent P T M₁ Q A})
      (MeasurableSpace.generateFrom {B | LocalEvent P T M₂ Q B}) Q :=
  (local_indepSets h h₁ h₂ hi).indep'
    (fun _ hA => hA.1) (fun _ hB => hB.1)
    (localEvent_piSystem _ _ _ _) (localEvent_piSystem _ _ _ _)

theorem independent_local_generators (h : UnitWeakLimit P T Q)
    (h₁ : ∀ j, M₁ j ≤ mΩ) (h₂ : ∀ j, M₂ j ≤ mΩ)
    (hi : ∀ᶠ j in atTop, Indep (M₁ j) (M₂ j) P)
    {𝒜 ℬ : Set (Set Ξ)}
    (hA : ∀ A ∈ 𝒜, LocalEvent P T M₁ Q A)
    (hB : ∀ B ∈ ℬ, LocalEvent P T M₂ Q B) :
    Indep (MeasurableSpace.generateFrom 𝒜) (MeasurableSpace.generateFrom ℬ) Q :=
  indep_of_indep_of_le (local_independence h h₁ h₂ hi)
    (MeasurableSpace.generateFrom_mono (fun A hA' => hA A hA'))
    (MeasurableSpace.generateFrom_mono (fun B hB' => hB B hB'))

end FPP3
