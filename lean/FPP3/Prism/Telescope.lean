module

public import FPP3.Prism.GaussianTest
import Mathlib.Tactic.Linarith

/-!
# The one-sided telescoping argument in Prism

Index 0 is the first strip, indices 1 and 2 are the adjacent strips at
the same plane. Row 0 here is row j₀ of the paper. All entries in the
deterministic inequality are already averaged. Absolute values are taken
only after the sums over the rows.
-/

@[expose] public section

open Finset MeasureTheory ProbabilityTheory Filter Set

namespace FPP3

/-- Error made by replacing reference squares with actual tests and a
coarse-data correction. The order of averaging and summation matters. -/
noncomputable def testDefect (J : ℕ) (Y Ψ G : Fin 3 → ℕ → ℝ) (i : Fin 3) : ℝ :=
  ∑ j ∈ range J, (Y i j - Ψ i j - G i j)

/-- Signed total cost of moving the observation plane. -/
noncomputable def planeMismatch (J : ℕ) (Ψ : Fin 3 → ℕ → ℝ) : ℝ :=
  ∑ j ∈ range J, (Ψ 0 j - (Ψ 1 j + Ψ 2 j) / 2)

theorem signed_row_telescope {J : ℕ} {Y Ψ G : Fin 3 → ℕ → ℝ} {e : ℕ → ℝ}
    (hY : ∀ j < J, (Y 1 j + Y 2 j) / 2 - e j ≤ Y 0 (j + 1))
    (hG : ∀ j < J, G 0 (j + 1) ≤ (G 1 j + G 2 j) / 2) :
    Y 0 0 - Y 0 J ≤ G 0 0 - G 0 J + (∑ j ∈ range J, e j) + planeMismatch J Ψ
      + testDefect J Y Ψ G 0 - (testDefect J Y Ψ G 1 + testDefect J Y Ψ G 2) / 2 := by
  let Z := fun i j => Y i j - G i j
  have hstep (j : ℕ) (hj : j ∈ range J) :
      Z 0 j - Z 0 (j + 1) ≤ Z 0 j - (Z 1 j + Z 2 j) / 2 + e j := by
    unfold Z
    linarith [hY j (mem_range.mp hj), hG j (mem_range.mp hj)]
  have hs := sum_le_sum hstep
  rw [sum_range_sub'] at hs
  unfold Z at hs
  unfold planeMismatch testDefect
  simp only [sum_add_distrib, sum_sub_distrib, ← sum_div] at hs ⊢
  linarith only [hs]

theorem row_telescope {J : ℕ} {Y Ψ G : Fin 3 → ℕ → ℝ} {e : ℕ → ℝ} {B : ℝ}
    (hY : ∀ j < J, (Y 1 j + Y 2 j) / 2 - e j ≤ Y 0 (j + 1))
    (hG : ∀ j < J, G 0 (j + 1) ≤ (G 1 j + G 2 j) / 2)
    (hfirst : G 0 0 ≤ B) (hlast : 0 ≤ G 0 J) :
    Y 0 0 - Y 0 J ≤ B + (∑ j ∈ range J, e j) + |planeMismatch J Ψ| +
      |testDefect J Y Ψ G 0| + (|testDefect J Y Ψ G 1| + |testDefect J Y Ψ G 2|) / 2 := by
  linarith only [signed_row_telescope (Ψ := Ψ) hY hG, hfirst, hlast,
    le_abs_self (planeMismatch J Ψ), le_abs_self (testDefect J Y Ψ G 0),
    neg_le_abs (testDefect J Y Ψ G 1), neg_le_abs (testDefect J Y Ψ G 2)]

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]
  {T V : ℝ}

theorem integrable_gaussianCorrection {v : Ω → ℝ} (hT : 0 < T)
    (hv : AEMeasurable v μ) (hV : ∀ᵐ ω ∂μ, 0 ≤ v ω ∧ v ω ≤ V) :
    Integrable (fun ω => gaussianCorrection T (v ω)) μ := by
  have hc : Continuous (gaussianCorrection T) := by unfold gaussianCorrection; fun_prop
  refine Integrable.of_bound (hc.measurable.comp_aemeasurable hv).aestronglyMeasurable
    (V ^ 2 / (2 * T ^ 2)) ?_
  filter_upwards [hV] with ω hω
  rw [Real.norm_eq_abs, abs_of_nonneg (gaussianCorrection_nonneg hT _)]
  exact (gaussianCorrection_le hT hω.1).trans
    (div_le_div_of_nonneg_right (pow_le_pow_left₀ hω.1 hω.2 _) (by positivity))

/-- The measure may include an unnormalized counting measure over k. Here
Y is the averaged reference second moment and M has the actual joint law.
In particular no assumption equates actual and reference moments. -/
theorem integrated_row_telescope {J : ℕ} {Y : Fin 3 → ℕ → ℝ} {e : ℕ → ℝ}
    {v : Fin 3 → ℕ → Ω → ℝ} (M : Fin 3 → ℕ → Ω → ℝ) (hT : 0 < T)
    (hv : ∀ i j, j ≤ J → AEMeasurable (v i j) μ)
    (hV : ∀ i j, j ≤ J → ∀ᵐ ω ∂μ, 0 ≤ v i j ω ∧ v i j ω ≤ V)
    (havg : ∀ j < J, ∀ᵐ ω ∂μ, v 0 (j + 1) ω = (v 1 j ω + v 2 j ω) / 2)
    (hY : ∀ j < J, (Y 1 j + Y 2 j) / 2 - e j ≤ Y 0 (j + 1)) :
    let Ψ := fun i j => ∫ ω, cosineTest T (M i j ω) ∂μ
    let G := fun i j => ∫ ω, gaussianCorrection T (v i j ω) ∂μ
    Y 0 0 - Y 0 J ≤ μ.real univ * (V ^ 2 / (2 * T ^ 2)) + (∑ j ∈ range J, e j) +
      |planeMismatch J Ψ| + |testDefect J Y Ψ G 0| +
        (|testDefect J Y Ψ G 1| + |testDefect J Y Ψ G 2|) / 2 := by
  intro Ψ G
  have hi (i j) (hj : j ≤ J) := integrable_gaussianCorrection hT (hv i j hj) (hV i j hj)
  refine row_telescope hY ?_ ?_ ?_
  · intro j hj
    unfold G
    rw [← integral_add (hi 1 j hj.le) (hi 2 j hj.le), ← integral_div]
    refine integral_mono_ae (hi 0 _ hj) (((hi 1 j hj.le).add (hi 2 j hj.le)).div_const _) ?_
    filter_upwards [havg j hj] with ω hω
    rw [hω]
    exact gaussianCorrection_midpoint hT _ _
  · unfold G
    rw [← smul_eq_mul, ← integral_const]
    refine integral_mono_ae (hi 0 0 (Nat.zero_le _)) (integrable_const _) ?_
    filter_upwards [hV 0 0 (Nat.zero_le _)] with ω hω
    exact (gaussianCorrection_le hT hω.1).trans
      (div_le_div_of_nonneg_right (pow_le_pow_left₀ hω.1 hω.2 _) (by positivity))
  · exact integral_nonneg fun ω => gaussianCorrection_nonneg hT _

end FPP3
