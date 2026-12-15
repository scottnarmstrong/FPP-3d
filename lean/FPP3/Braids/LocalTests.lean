module

public import FPP3.Braids.TestCovariance
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Limit events tracked by local observations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}
variable {T : ℕ → Ω → Ξ} {M M₁ M₂ : ℕ → MeasurableSpace Ω}
variable {A B : Set Ξ} {F₁ F₂ : Ξ → ℝ}

def LocalTest (P : Measure Ω) (T : ℕ → Ω → Ξ) (M : ℕ → MeasurableSpace Ω)
    (F₁ : Ξ → ℝ) (ε : ℝ) : Prop :=
  ∀ᶠ j in atTop, ∃ g : Ω → ℝ, Measurable[M j] g ∧ UnitTest g ∧
    testMismatch P (fun ω => F₁ (T j ω)) g ≤ ε

omit [MeasurableSpace Ξ] in
theorem LocalTest.mul [IsFiniteMeasure P] (hF : LocalTest P T M F₁ a)
    (hG : LocalTest P T M F₂ b) :
    LocalTest P T M (fun x => F₁ x * F₂ x) (a+b) := by
  filter_upwards [hF,hG] with j hj hk
  obtain ⟨f,hf,hf',he⟩ := hj
  obtain ⟨g,hg,hg',he'⟩ := hk
  refine ⟨fun ω => f ω * g ω,hf.mul hg,hf'.mul hg',?_⟩
  exact (testMismatch_mul _ _ _ _).trans (add_le_add he he')

omit [MeasurableSpace Ξ] in
theorem LocalTest.mono (h : LocalTest P T M F₁ a) (hab : a ≤ b) :
    LocalTest P T M F₁ b := by
  filter_upwards [h] with j hj
  obtain ⟨f,hf,hf',he⟩ := hj
  exact ⟨f,hf,hf',he.trans hab⟩

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}
variable {T : ℕ → Ω → Ξ} {M M₁ M₂ : ℕ → MeasurableSpace Ω}
variable {A B : Set Ξ} {F₁ F₂ : Ξ → ℝ}


variable [TopologicalSpace Ξ]

def LocalEvent (P : Measure Ω) (T : ℕ → Ω → Ξ) (M : ℕ → MeasurableSpace Ω)
    (Q : Measure Ξ) (A : Set Ξ) : Prop :=
  MeasurableSet A ∧ ∀ ε : ℝ, 0 < ε →
    ∃ F₁ : Ξ → ℝ, Continuous F₁ ∧ UnitTest F₁ ∧
      testMismatch Q (eventTest A) F₁ ≤ ε ∧ LocalTest P T M F₁ ε

theorem LocalEvent.empty (P : Measure Ω) (T : ℕ → Ω → Ξ) (M : ℕ → MeasurableSpace Ω) (Q : Measure Ξ) :
    LocalEvent P T M Q ∅ := by
  refine ⟨MeasurableSet.empty,?_⟩
  intro ε hε
  have hh : UnitTest (fun _ : Ξ => (0:ℝ)) := fun _ => ⟨le_rfl,zero_le_one⟩
  refine ⟨_,continuous_const,hh,?_,?_⟩
  · simpa [testMismatch,eventTest] using hε.le
  · exact Eventually.of_forall fun j => ⟨_,measurable_const,hh.comp (T j),
      by simpa [testMismatch] using hε.le⟩

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}
variable {T : ℕ → Ω → Ξ} {M M₁ M₂ : ℕ → MeasurableSpace Ω}
variable {A B : Set Ξ} {F₁ F₂ : Ξ → ℝ}


variable [TopologicalSpace Ξ] [IsFiniteMeasure P] [IsFiniteMeasure Q]

theorem LocalEvent.inter (hA : LocalEvent P T M Q A) (hB : LocalEvent P T M Q B) :
    LocalEvent P T M Q (A ∩ B) := by
  refine ⟨hA.1.inter hB.1,?_⟩
  intro ε hε
  obtain ⟨F₁,hf,hf',he,hh⟩ := hA.2 _ (half_pos hε)
  obtain ⟨F₂,hg,hg',he',hh'⟩ := hB.2 _ (half_pos hε)
  refine ⟨_,hf.mul hg,hf'.mul hg',?_,(hh.mul hh').mono (add_halves ε).le⟩
  rw [eventTest_inter]
  exact (testMismatch_mul _ _ _ _).trans ((add_le_add he he').trans_eq (add_halves _))

theorem localEvent_piSystem (P : Measure Ω) (T : ℕ → Ω → Ξ) (M : ℕ → MeasurableSpace Ω)
    (Q : Measure Ξ) [IsFiniteMeasure P] [IsFiniteMeasure Q] :
    IsPiSystem {A | LocalEvent P T M Q A} :=
  fun _ hA _ hB _ => LocalEvent.inter hA hB

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}
variable {T : ℕ → Ω → Ξ} {M M₁ M₂ : ℕ → MeasurableSpace Ω}
variable {A B : Set Ξ} {F₁ F₂ : Ξ → ℝ}


variable [TopologicalSpace Ξ]

def UnitWeakLimit (P : Measure Ω) (T : ℕ → Ω → Ξ) (Q : Measure Ξ) : Prop :=
  (∀ j, Measurable (T j)) ∧ ∀ F₁ : Ξ → ℝ, Continuous F₁ → UnitTest F₁ →
    Tendsto (fun j => ∫ ω, F₁ (T j ω) ∂P) atTop (𝓝 (∫ x, F₁ x ∂Q))

theorem UnitWeakLimit.testCovariance (h : UnitWeakLimit P T Q)
    (hf : Continuous F₁) (hf' : UnitTest F₁) (hg : Continuous F₂) (hg' : UnitTest F₂) :
    Tendsto (fun j => FPP3.testCovariance P (fun ω => F₁ (T j ω)) (fun ω => F₂ (T j ω)))
      atTop (𝓝 (FPP3.testCovariance Q F₁ F₂)) :=
  (h.2 _ (hf.mul hg) (hf'.mul hg')).sub ((h.2 _ hf hf').mul (h.2 _ hg hg'))

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}
variable {T : ℕ → Ω → Ξ} {M M₁ M₂ : ℕ → MeasurableSpace Ω}
variable {A B : Set Ξ} {F₁ F₂ : Ξ → ℝ}


variable [TopologicalSpace Ξ] [OpensMeasurableSpace Ξ] [IsProbabilityMeasure P]

theorem local_covariance_bound (h : UnitWeakLimit P T Q)
    (h₁ : ∀ j, M₁ j ≤ mΩ) (h₂ : ∀ j, M₂ j ≤ mΩ)
    (hi : ∀ᶠ j in atTop, Indep (M₁ j) (M₂ j) P)
    (hf : Continuous F₁) (hf' : UnitTest F₁) (hg : Continuous F₂) (hg' : UnitTest F₂)
    (hl : LocalTest P T M₁ F₁ ε) (hr : LocalTest P T M₂ F₂ ε) :
    |testCovariance Q F₁ F₂| ≤ 4*ε := by
  refine le_of_tendsto (h.testCovariance hf hf' hg hg').abs ?_
  filter_upwards [hi,hl,hr] with j hj hl' hr'
  obtain ⟨f,hf₁,hf₂,he⟩ := hl'
  obtain ⟨g,hg₁,hg₂,he'⟩ := hr'
  have hind : IndepFun f g P := indep_of_indep_of_le hj
    (measurable_iff_comap_le.mp hf₁) (measurable_iff_comap_le.mp hg₁)
  have hmf := hf₁.mono (h₁ j) le_rfl
  have hmg := hg₁.mono (h₂ j) le_rfl
  have hs := testCovariance_gap (P := P)
    (hf'.comp (T j)) (hf.measurable.comp (h.1 j))
    (hg'.comp (T j)) (hg.measurable.comp (h.1 j)) hf₂ hmf hg₂ hmg
  rw [testCovariance_indep hmf hmg hind,sub_zero] at hs
  exact hs.trans (by linarith only [he,he'])

end FPP3
