module

public import FPP3.Prism.Telescope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The order of the two limits in Prism

The averaging measure over k, the plane, and the actual environment includes
the factor 1/K. Thus it has mass at most one. In particular a bound on the
first correction costs at most V²/(2T²) after averaging, independent of the
number of rows. The test error is small only in the iterated limit.
-/

@[expose] public section

open MeasureTheory Filter Set
open scoped Topology

namespace FPP3

/-- Smallness at large T after taking n large depending on T. -/
def iteratedSmall (f : ℝ → ℕ → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ T in atTop, ∀ᶠ n in atTop, |f T n| ≤ ε

theorem iteratedSmall_add {f g : ℝ → ℕ → ℝ}
    (hf : iteratedSmall f) (hg : iteratedSmall g) :
    iteratedSmall (fun T n => f T n + g T n) := by
  intro ε hε
  filter_upwards [hf _ (half_pos hε), hg _ (half_pos hε)] with T hT hT'
  filter_upwards [hT, hT'] with n hn hn'
  linarith [abs_add_le (f T n) (g T n)]

theorem iteratedSmall_of_tendsto {f : ℝ → ℕ → ℝ}
    (hf : ∀ T, 0 < T → Tendsto (f T) atTop (𝓝 0)) : iteratedSmall f := by
  intro ε hε
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with T hT
  have h := (hf T hT).abs
  rw [abs_zero] at h
  exact (h.eventually_lt_const hε).mono fun _ hn => hn.le

theorem iteratedSmall_of_bound {f : ℝ → ℕ → ℝ} {a : ℝ → ℝ}
    (ha : Tendsto a atTop (𝓝 0))
    (hf : ∀ᶠ T in atTop, ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, |f T n| ≤ a T + ε) :
    iteratedSmall f := by
  intro ε hε
  filter_upwards [ha.eventually_lt_const (half_pos hε), hf] with T ht hT
  filter_upwards [hT _ (half_pos hε)] with n hn
  linarith

variable {Ω : Type*} [MeasurableSpace Ω]

/-- Test under the actual law of the strip. -/
noncomputable def testRow (μ : Measure Ω) (T : ℝ) (M : Fin 3 → ℕ → Ω → ℝ)
    (i : Fin 3) (j : ℕ) : ℝ := ∫ ω, cosineTest T (M i j ω) ∂μ

/-- Gaussian correction under the actual coarse law. -/
noncomputable def correctionRow (μ : Measure Ω) (T : ℝ) (v : Fin 3 → ℕ → Ω → ℝ)
    (i : Fin 3) (j : ℕ) : ℝ := ∫ ω, gaussianCorrection T (v i j ω) ∂μ

/-- The quantitative form of the final telescope. A positive first row
contradicts these estimates and a vanishing last row. -/
theorem first_row_vanishes {J : ℕ → ℕ} {Y : ℕ → Fin 3 → ℕ → ℝ} {e : ℕ → ℕ → ℝ}
    {μ : ℕ → Measure Ω} [∀ n, IsFiniteMeasure (μ n)]
    {M v : ℕ → Fin 3 → ℕ → Ω → ℝ} {V : ℝ}
    (hmass : ∀ᶠ n in atTop, (μ n).real univ ≤ 1)
    (hv : ∀ᶠ n in atTop, ∀ i j, j ≤ J n → AEMeasurable (v n i j) (μ n))
    (hV : ∀ᶠ n in atTop, ∀ i j, j ≤ J n → ∀ᵐ ω ∂μ n, 0 ≤ v n i j ω ∧ v n i j ω ≤ V)
    (havg : ∀ᶠ n in atTop, ∀ j < J n, ∀ᵐ ω ∂μ n,
      v n 0 (j + 1) ω = (v n 1 j ω + v n 2 j ω) / 2)
    (hY : ∀ᶠ n in atTop, ∀ j < J n,
      (Y n 1 j + Y n 2 j) / 2 - e n j ≤ Y n 0 (j + 1))
    (herr : Tendsto (fun n => ∑ j ∈ Finset.range (J n), e n j) atTop (𝓝 0))
    (hmove : ∀ T, 0 < T →
      Tendsto (fun n => planeMismatch (J n) (testRow (μ n) T (M n))) atTop (𝓝 0))
    (hcos : ∀ i, iteratedSmall (fun T n => testDefect (J n) (Y n)
      (testRow (μ n) T (M n)) (correctionRow (μ n) T (v n)) i))
    (hfirst : ∀ᶠ n in atTop, 0 ≤ Y n 0 0)
    (hlast : Tendsto (fun n => Y n 0 (J n)) atTop (𝓝 0)) :
    Tendsto (fun n => Y n 0 0) atTop (𝓝 0) := by
  refine tendsto_order.mpr ⟨fun a ha => hfirst.mono fun _ h => ha.trans_le h, ?_⟩
  intro b hb
  have hε : 0 < b / 8 := by positivity
  have ht : Tendsto (fun T : ℝ => V ^ 2 / (2 * T ^ 2)) atTop (𝓝 0) :=
    ((tendsto_pow_atTop (by decide : 2 ≠ 0)).const_mul_atTop
      (by norm_num : (0 : ℝ) < 2)).const_div_atTop _
  obtain ⟨T, hT, hB, h₀, h₁, h₂⟩ := ((eventually_gt_atTop (0 : ℝ)).and
    ((ht.eventually_lt_const hε).and ((hcos 0 _ hε).and
      ((hcos 1 _ hε).and (hcos 2 _ hε))))).exists
  have hs := (hmove T hT).abs
  rw [abs_zero] at hs
  filter_upwards [hmass, hv, hV, havg, hY, herr.eventually_lt_const hε, hs.eventually_lt_const hε,
    h₀, h₁, h₂, hlast.eventually_lt_const hε] with n hn hvn hVn han hyn hen hsn h₀n h₁n h₂n hln
  have hg := integrated_row_telescope (M n) hT hvn hVn han hyn
  change Y n 0 0 - Y n 0 (J n) ≤ _ + |testDefect (J n) (Y n)
    (testRow (μ n) T (M n)) (correctionRow (μ n) T (v n)) 0| + _ at hg
  have hcap : (μ n).real univ * (V ^ 2 / (2 * T ^ 2)) ≤ V ^ 2 / (2 * T ^ 2) :=
    mul_le_of_le_one_left (by positivity) hn
  unfold testRow at hg hsn h₀n h₁n h₂n
  unfold correctionRow at hg h₀n h₁n h₂n
  linarith only [hb, hg, hcap, hB, hen, hsn, h₀n, h₁n, h₂n, hln]

end FPP3
