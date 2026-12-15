module

public import FPP3.Braids.CompactSeparation
public import FPP3.Braids.LocalThreshold
public import FPP3.Braids.OrderedObservation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Converging approximations of the observations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J : Type*} {x y : ι → ℝ} {K L : Set (ι → ℝ)}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A : Set Ω} {G : Ω → ι → ℝ} {ε : ℝ}
variable {D B : Set Ω} {U : ℕ → Set Ω} {Z : ℕ → Ω → ι → ℝ}

def AgreementOff {Ω : Type*} (D A B : Set Ω) : Prop :=
  ∀ ω ∉ D, ω ∈ A ↔ ω ∈ B

omit [MeasurableSpace Ω] in
theorem AgreementOff.symm (h : AgreementOff D A B) : AgreementOff D B A :=
  fun _ hω => (h _ hω).symm

theorem AgreementOff.measure_le [IsFiniteMeasure P] (h : AgreementOff D A B) :
    P.real A ≤ P.real B + P.real D := by
  refine (measureReal_mono ?_).trans (measureReal_union_le B D)
  intro ω hω
  by_cases hd : ω ∈ D
  · exact Or.inr hd
  · exact Or.inl ((h ω hd).mp hω)

omit [MeasurableSpace Ω] in
theorem eventTest_agree {ω : Ω} : eventTest A ω = eventTest B ω ↔ (ω ∈ A ↔ ω ∈ B) := by
  by_cases ha : ω ∈ A <;> by_cases hb : ω ∈ B <;> simp [eventTest,ha,hb]

omit [MeasurableSpace Ω] in
theorem agreement_error (D A B : Set Ω) :
    AgreementOff (D ∪ {ω | eventTest (A \ D) ω ≠ eventTest (B \ D) ω}) A B := by
  intro ω hω
  have hd : ω ∉ D := fun h => hω (Or.inl h)
  have he : eventTest (A \ D) ω = eventTest (B \ D) ω :=
    Classical.byContradiction fun h => hω (Or.inr h)
  simpa only [eventTest_agree,Set.mem_sdiff,hd,not_false_eq_true,and_true] using he

theorem eventual_agreement [IsFiniteMeasure P] (hA : MeasurableSet A)
    (hD : MeasurableSet D) (hU : ∀ n, MeasurableSet (U n))
    (hε : 0 < ε) (hd : P.real D ≤ ε/2)
    (h : ∀ᵐ ω ∂P, ω ∉ D → ∀ᶠ n in atTop, ω ∈ A ↔ ω ∈ U n) :
    ∀ᶠ n in atTop, ∃ D' : Set Ω, MeasurableSet D' ∧ P.real D' ≤ ε ∧ AgreementOff D' A (U n) := by
  have he : ∀ᵐ ω ∂P, ∀ᶠ n in atTop, eventTest (A \ D) ω = eventTest (U n \ D) ω := by
    filter_upwards [h] with ω hω
    by_cases h' : ω ∈ D
    · exact Eventually.of_forall fun _ => by simp [eventTest_agree,h']
    · filter_upwards [hω h'] with n hn
      simp only [eventTest_agree,Set.mem_sdiff,hn]
  have hm := eventTest_measurable (hA.diff hD)
  have hn := fun n => eventTest_measurable ((hU n).diff hD)
  have ht := testMismatch_tendsto hm hn he
  filter_upwards [ht.eventually (ge_mem_nhds (half_pos hε))] with n hh
  refine ⟨_,hD.union (measurableSet_eq_fun hm (hn n)).compl,?_,agreement_error D A (U n)⟩
  exact (measureReal_union_le _ _).trans ((add_le_add hd hh).trans_eq (add_halves _))

theorem cylinder_agreement {F : LowerCylinder ι}
    (hp : ∀ ω ∉ D, ω ∈ A → G ω ∈ cylinderPass F)
    (hr : ∀ ω ∉ D, ω ∉ A → G ω ∈ cylinderReject F)
    (ht : ∀ᵐ ω ∂P, Tendsto (fun n => Z n ω) atTop (𝓝 (G ω))) :
    ∀ᵐ ω ∂P, ω ∉ D → ∀ᶠ n in atTop, ω ∈ A ↔ ω ∈ (Z n) ⁻¹' cylinderPass F := by
  filter_upwards [ht] with ω hω
  intro hd
  by_cases ha : ω ∈ A
  · have hh := hω.eventually ((cylinderPass_open F).eventually_mem (hp _ hd ha))
    exact hh.mono fun _ hx => iff_of_true ha hx
  · have hh := hω.eventually ((cylinderReject_open F).eventually_mem (hr _ hd ha))
    exact hh.mono fun _ hx => iff_of_false ha (cylinderReject_notMem hx)

theorem cylinder_convergence [Countable ι] [StandardBorelSpace Ω] [IsFiniteMeasure P]
    (hG : Measurable G) (hA : MeasurableSet A) (hl : LowerObservation G A) (hε : 0 < ε)
    (hZ : ∀ n, Measurable (Z n)) (ht : ∀ᵐ ω ∂P, Tendsto (fun n => Z n ω) atTop (𝓝 (G ω))) :
    ∃ F : LowerCylinder ι, ∀ᶠ n in atTop, ∃ D : Set Ω, MeasurableSet D ∧
      P.real D ≤ ε ∧ AgreementOff D A ((Z n) ⁻¹' cylinderPass F) := by
  obtain ⟨F,D,hD,he,hp,hr⟩ := cylinder_approximation (P := P) hG hA hl (half_pos hε)
  exact ⟨F,eventual_agreement hA hD
    (fun n => hZ n (cylinderPass_open F).measurableSet) hε he (cylinder_agreement hp hr ht)⟩

end FPP3
