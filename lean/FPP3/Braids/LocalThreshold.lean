module

public import FPP3.Braids.LocalTests
public import FPP3.Braids.TestCovariance
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closed threshold tests with atoms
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

theorem testMismatch_triangle [IsFiniteMeasure P] (f g h : Ω → ℝ) :
    testMismatch P f h ≤ testMismatch P f g + testMismatch P g h := by
  refine (measureReal_mono ?_).trans (measureReal_union_le _ _)
  intro x hx
  by_cases he : f x = g x
  · exact Or.inr fun h' => hx (he.trans h')
  · exact Or.inl he

theorem testMismatch_tendsto [IsFiniteMeasure P] {G : ℕ → Ω → ℝ}
    (hf : Measurable f) (hg : ∀ n, Measurable (G n))
    (h : ∀ᵐ x ∂P, ∀ᶠ n in atTop, f x = G n x) :
    Tendsto (fun n => testMismatch P f (G n)) atTop (𝓝 0) := by
  let S (n : ℕ) := {x | f x ≠ G n x}
  have hm (n : ℕ) : MeasurableSet (S n) := (measurableSet_eq_fun hf (hg n)).compl
  have hh : ∀ᵐ x ∂P, Tendsto (fun n => eventTest (S n) x) atTop (𝓝 0) := by
    filter_upwards [h] with x hx
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hx] with n hn
    exact (eventTest_notMem (show x ∉ S n from fun h' => h' hn)).symm
  have ht := tendsto_integral_of_dominated_convergence (μ := P) (F := fun n => eventTest (S n))
    (f := fun _ => (0:ℝ)) (fun _ => (1:ℝ))
    (fun n => (eventTest_measurable (hm n)).aestronglyMeasurable) (integrable_const _)
    (fun n => Eventually.of_forall (eventTest_unit (S n)).norm) hh
  simp only [eventTest_integral P (hm _),integral_zero] at ht
  exact ht

noncomputable def thresholdTest (c : ℝ) (n : ℕ) (x : ℝ) : ℝ :=
  min 1 (max 0 (1 - (x-c)*(n:ℝ)))

theorem thresholdTest_continuous (c : ℝ) (n : ℕ) : Continuous (thresholdTest c n) :=
  continuous_const.min (continuous_const.max (continuous_const.sub
    ((continuous_id.sub continuous_const).mul continuous_const)))

theorem thresholdTest_unit (c : ℝ) (n : ℕ) : UnitTest (thresholdTest c n) :=
  fun _ => ⟨le_min zero_le_one (le_max_left _ _),min_le_left _ _⟩

theorem thresholdTest_of_le (h : a ≤ c) (n : ℕ) : thresholdTest c n a = 1 := by
  apply min_eq_left
  exact le_max_of_le_right ((le_sub_self_iff _).mpr (mul_nonpos_of_nonpos_of_nonneg
    (sub_nonpos.mpr h) (by positivity)))

theorem thresholdTest_of_gt (h : c < a) :
    ∀ᶠ n in atTop, thresholdTest c n a = 0 := by
  have ht := Tendsto.const_mul_atTop (sub_pos.mpr h) (tendsto_natCast_atTop_atTop (R := ℝ))
  filter_upwards [ht.eventually (eventually_ge_atTop 1)] with n hn
  rw [thresholdTest,max_eq_left (sub_nonpos.mpr hn),min_eq_right zero_le_one]

omit mΩ in
theorem thresholdTest_event (f : Ω → ℝ) (c : ℝ) (x : Ω) :
    ∀ᶠ n in atTop, eventTest {x | f x ≤ c} x = thresholdTest c n (f x) := by
  by_cases h : f x ≤ c
  · rw [eventTest_mem (show x ∈ {x | f x ≤ c} from h)]
    exact Eventually.of_forall fun n => (thresholdTest_of_le h n).symm
  · rw [eventTest_notMem (show x ∉ {x | f x ≤ c} from h)]
    exact (thresholdTest_of_gt (lt_of_not_ge h)).mono fun _ hn => hn.symm

theorem threshold_mismatch [IsFiniteMeasure P] (hf : Measurable f) (c : ℝ) :
    Tendsto (fun n => testMismatch P (eventTest {x | f x ≤ c})
      (fun x => thresholdTest c n (f x))) atTop (𝓝 0) :=
  testMismatch_tendsto
    (eventTest_measurable (measurableSet_le hf measurable_const))
    (fun n => (thresholdTest_continuous c n).measurable.comp hf)
    (Eventually.of_forall (thresholdTest_event f c))

theorem event_mismatch [IsFiniteMeasure P] (hE : MeasurableSet E)
    {G : ℕ → Ω → ℝ} (hG : ∀ n, Measurable (G n))
    (h : ∀ᵐ x ∂P, ∀ᶠ n in atTop, G n x ≤ c ↔ x ∈ E) :
    Tendsto (fun n => testMismatch P (eventTest E)
      (eventTest {x | G n x ≤ c})) atTop (𝓝 0) := by
  refine testMismatch_tendsto (eventTest_measurable hE)
    (fun n => eventTest_measurable (measurableSet_le (hG n) measurable_const)) ?_
  filter_upwards [h] with x hx
  filter_upwards [hx] with n hn
  by_cases he : x ∈ E
  · exact (eventTest_mem he).trans
      (eventTest_mem (show x ∈ {x | G n x ≤ c} from hn.mpr he)).symm
  · exact (eventTest_notMem he).trans
      (eventTest_notMem (show x ∉ {x | G n x ≤ c} from fun h' => he (hn.mp h'))).symm

theorem local_threshold [TopologicalSpace Ξ] [OpensMeasurableSpace Ξ]
    [IsFiniteMeasure P] [IsFiniteMeasure Q] (hA : MeasurableSet A)
    {G : ℕ → Ξ → ℝ} (hG : ∀ n, Continuous (G n))
    (h : ∀ᵐ x ∂Q, ∀ᶠ n in atTop, G n x ≤ c ↔ x ∈ A)
    (hr : ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, ∀ᶠ j in atTop,
      ∃ g : Ω → ℝ, Measurable[M j] g ∧
        P.real {ω | g ω ≠ G n (T j ω)} ≤ ε) :
    LocalEvent P T M Q A := by
  refine ⟨hA,?_⟩
  intro ε hε
  have ht := event_mismatch hA (fun n => (hG n).measurable) h
  obtain ⟨n,hn,hr'⟩ := ((ht.eventually (ge_mem_nhds (half_pos hε))).and (hr ε hε)).exists
  obtain ⟨m,hm⟩ := ((threshold_mismatch (P := Q) (hG n).measurable c).eventually
    (ge_mem_nhds (half_pos hε))).exists
  refine ⟨_,(thresholdTest_continuous c m).comp (hG n),
    (thresholdTest_unit c m).comp (G n),?_,?_⟩
  · exact (testMismatch_triangle _ _ _).trans ((add_le_add hn hm).trans_eq (add_halves _))
  · filter_upwards [hr'] with j hj
    obtain ⟨g,hg,he⟩ := hj
    refine ⟨_,(thresholdTest_continuous c m).measurable.comp hg,
      (thresholdTest_unit c m).comp g,?_⟩
    rw [testMismatch_comm]
    exact (testMismatch_comp g (fun ω => G n (T j ω)) (thresholdTest c m)).trans he

end FPP3
