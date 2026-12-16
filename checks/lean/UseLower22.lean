module

public import Frozen.LowerOneTwentySecond
public import Frozen.FluctuationInterval
public import Mathlib.Analysis.SpecialFunctions.SmoothTransition
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import IsotropicVariance.Statements.Companions.ExistsIsWhiteNoise

/-!
A client of the two public theorems. First use the same threshold for the
two conclusions. Then instantiate all the assumptions together.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open scoped Distributions ContDiff

namespace Example3D

theorem bounds {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (hf : ∀ x, 0 ≤ f x)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hi : 0 < (∫ x, f x))
    (σ : ℝ → ℝ) (hc : ContDiff ℝ 2 σ)
    (hb : ∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M)
    (hd : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        let T := fun sample => passageTime (convolutionDensity f σ (W sample)) 0 (n • e)
        n ^ ((1 : ℝ) / 22) ≤ Real.sqrt (variance T P) ∧
        Real.sqrt (variance T P) ≤ n ^ ((1 : ℝ) / 3 - ε) ∧
        n ^ ((1 : ℝ) / 11) ≤ variance T P := by
  obtain ⟨L, hL, lower⟩ :=
    FPP3.fluctuation_lower_one_twenty_second hW f hf hrad hs hi σ hc hb hd hsign
  obtain ⟨ε, hε, U, _, upper⟩ :=
    FPP3.fluctuation_interval hW f hf hrad hs hi σ hc hb hd hsign
  refine ⟨ε, hε, max L U, hL.trans (le_max_left _ _), ?_⟩
  intro n hn e he T
  have hn' : 0 < n := zero_lt_one.trans_le (hL.trans (max_le_iff.mp hn).1)
  have hlo : n ^ ((1 : ℝ) / 22) ≤ Real.sqrt (variance T P) :=
    lower n (max_le_iff.mp hn).1 e he
  refine ⟨hlo, (upper n (max_le_iff.mp hn).2 e he).2, ?_⟩
  calc
    _ = n ^ ((1 : ℝ) / 22 + 1 / 22) := by norm_num
    _ = (n ^ ((1 : ℝ) / 22)) ^ 2 := by rw [Real.rpow_add hn', sq]
    _ ≤ (Real.sqrt (variance T P)) ^ 2 := pow_le_pow_left₀ (by positivity) hlo _
    _ = _ := Real.sq_sqrt (variance_nonneg _ _)

/-- A smooth radial function supported in the unit ball with value one at zero. -/
noncomputable def radial (x : Pt 2) : ℝ := Real.smoothTransition (1 - ‖x‖ ^ 2)

theorem radial_smooth : ContDiff ℝ ∞ radial :=
  Real.smoothTransition.contDiff.comp (contDiff_const.sub (contDiff_norm_sq ℝ))

theorem radial_support : tsupport radial ⊆ Metric.closedBall 0 1 := by
  refine closure_minimal ?_ Metric.isClosed_closedBall
  intro x hx
  rw [Metric.mem_closedBall, dist_zero_right]
  by_contra! h
  exact hx (Real.smoothTransition.zero_of_nonpos (by nlinarith))

theorem radial_compact : HasCompactSupport radial :=
  (isCompact_closedBall 0 1).of_isClosed_subset isClosed_closure radial_support

noncomputable def kernel : 𝓓((⊤ : Opens (Pt 2)), ℝ) :=
  ⟨radial, radial_smooth, radial_compact, Set.subset_univ _⟩

theorem kernel_integral : 0 < ∫ x, kernel x := by
  have h0 : radial 0 = 1 := Real.smoothTransition.one_of_one_le (by simp)
  exact integral_pos_of_integrable_nonneg_nonzero radial_smooth.continuous
    (radial_smooth.continuous.integrable_of_hasCompactSupport radial_compact)
    (fun _ => Real.smoothTransition.nonneg _) (h0.trans_ne one_ne_zero)

noncomputable def response (x : ℝ) : ℝ := 1 + Real.pi / 2 + Real.arctan x

theorem response_deriv : deriv response = fun x => (1 + x ^ 2)⁻¹ := by
  funext x
  exact ((Real.hasDerivAt_arctan' x).const_add (1 + Real.pi / 2)).deriv

theorem response_deriv_two (x : ℝ) :
    deriv (deriv response) x = -(2 * x) / (1 + x ^ 2) ^ 2 := by
  rw [response_deriv]
  have h : HasDerivAt (fun y : ℝ => 1 + y ^ 2) (2 * x) x := by
    simpa using (((hasDerivAt_id' x).fun_pow 2).const_add 1)
  exact (h.inv (by dsimp; positivity)).deriv

theorem bounded_derivs (x : ℝ) :
    |deriv response x| ≤ 1 ∧ |deriv (deriv response) x| ≤ 1 := by
  rw [response_deriv_two, response_deriv]
  have hp : 0 < 1 + x ^ 2 := by positivity
  have hc : 1 ≤ 1 + x ^ 2 := by linarith [sq_nonneg x]
  constructor
  · rw [abs_of_pos (inv_pos.mpr hp)]
    exact inv_le_one_of_one_le₀ hc
  · rw [abs_div, abs_neg, abs_of_pos (pow_pos hp 2), div_le_iff₀ (pow_pos hp 2), one_mul]
    refine le_trans ?_ (show 1 + x ^ 2 ≤ (1 + x ^ 2) ^ 2 by nlinarith)
    exact abs_le.mpr ⟨by nlinarith [sq_nonneg (x + 1)], by nlinarith [sq_nonneg (x - 1)]⟩

/-- An actual probability space and noise for which both results apply. -/
theorem example_model :
    ∃ (Ω : Type) (_ : MeasurableSpace Ω) (P : Measure Ω)
      (W : Ω → WhiteNoiseConfig (Pt 2)), IsProbabilityMeasure P ∧ IsWhiteNoise W P ∧
      ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
        ∀ e : Pt 2, ‖e‖ = 1 →
          let T := fun sample => passageTime (convolutionDensity kernel response (W sample)) 0 (n • e)
          n ^ ((1 : ℝ) / 22) ≤ Real.sqrt (variance T P) ∧
          Real.sqrt (variance T P) ≤ n ^ ((1 : ℝ) / 3 - ε) ∧
          n ^ ((1 : ℝ) / 11) ≤ variance T P := by
  obtain ⟨Ω, m, _, P, W, hP, hW⟩ := exists_isWhiteNoise 2
  refine ⟨Ω, m, P, W, hP, hW, ?_⟩
  refine bounds hW kernel (fun _ => Real.smoothTransition.nonneg _) ?_
    radial_support kernel_integral response (contDiff_const.add Real.contDiff_arctan)
    ⟨1, 1 + Real.pi, zero_lt_one, ?_⟩ ⟨1, bounded_derivs⟩ (Or.inl ?_)
  · intro x y he
    change Real.smoothTransition (1 - ‖x‖ ^ 2) = Real.smoothTransition (1 - ‖y‖ ^ 2)
    rw [he]
  · intro z
    unfold response
    constructor
    · linarith [Real.neg_pi_div_two_lt_arctan z]
    · linarith [Real.arctan_lt_pi_div_two z]
  · intro z
    rw [response_deriv]
    positivity

end Example3D
