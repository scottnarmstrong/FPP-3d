module

public import FPP3.Reflection
public import FPP3.Coupling
public import FPP3.PassageLaw
public import FPP3.InitialSegment
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith

/-!
# Uniform nondegeneracy in a smooth Gaussian medium

Reflect the white noise in one coordinate. Nonnegativity of the kernel orders
the old and the new density pointwise, with a strict inequality at the origin
when the coordinate is nonzero. The initial segment of every competitor then
gives a common gain, uniformly in the endpoint outside the open unit ball.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra
open scoped Distributions

namespace FPP3

variable {m : ℕ} {f : 𝓓((⊤ : Opens (Pt m)), ℝ)} {σ : ℝ → ℝ}

private theorem order_noise (hpos : ∀ x, 0 ≤ f x) (ν : WhiteNoiseConfig (Pt m)) :
    let a := fun x => ν (IsotropicVariance.TestFunction.reflectTranslate f x)
    let b := fun x => reflectNoise f ν (IsotropicVariance.TestFunction.reflectTranslate f x)
    a ≤ b ∨ b ≤ a := by
  intro a b
  let c := 2 * ν f / (∫ x, f x ^ 2)
  have he (x) : b x = a x - c * (∫ y, f (x - y) * f y) := reflectNoise_apply f _ _
  have hn (x) : 0 ≤ ∫ y, f (x - y) * f y :=
    integral_nonneg fun y => mul_nonneg (hpos _) (hpos _)
  rcases le_total c 0 with h|h
  · refine Or.inl fun x => ?_
    rw [he]
    exact le_sub_iff_add_le.mpr (add_le_of_nonpos_right (mul_nonpos_of_nonpos_of_nonneg h (hn x)))
  · exact Or.inr fun x => by rw [he]; exact sub_le_self _ (mul_nonneg h (hn x))

private theorem order_density (hpos : ∀ x, 0 ≤ f x) (hσ : StrictMono σ ∨ StrictAnti σ)
    (ν : WhiteNoiseConfig (Pt m)) :
    convolutionDensity f σ ν ≤ convolutionDensity f σ (reflectNoise f ν) ∨
      convolutionDensity f σ (reflectNoise f ν) ≤ convolutionDensity f σ ν := by
  rcases hσ with h|h <;> rcases order_noise hpos ν with ha|hb
  · exact Or.inl fun x => h.monotone (ha x)
  · exact Or.inr fun x => h.monotone (hb x)
  · exact Or.inr fun x => h.antitone (ha x)
  · exact Or.inl fun x => h.antitone (hb x)

theorem density_origin_ne (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hq : 0 < ∫ x, f x ^ 2) (hσ : StrictMono σ ∨ StrictAnti σ)
    (ν : WhiteNoiseConfig (Pt m)) (hne : ν f ≠ 0) :
    convolutionDensity f σ ν 0 ≠ convolutionDensity f σ (reflectNoise f ν) 0 := by
  have he : IsotropicVariance.TestFunction.reflectTranslate f 0 = f := by
    ext x
    exact hrad (0 - x) x (by rw [zero_sub, norm_neg])
  have hi : Function.Injective σ := hσ.elim (fun h => h.injective) (fun h => h.injective)
  unfold convolutionDensity
  rw [he, reflectNoise_coordinate f hq ν]
  intro hh
  exact hne (by linarith only [hi hh])

/-- The gap is allowed to depend on the sampled configuration. It works simultaneously
for all destinations outside the open unit ball. -/
theorem reflection_gap (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hq : 0 < ∫ x, f x ^ 2)
    (hc : Continuous σ) {M : ℝ} (hb : ∀ z, 0 ≤ σ z ∧ σ z ≤ M)
    (hσ : StrictMono σ ∨ StrictAnti σ) (ν : WhiteNoiseConfig (Pt m)) (hne : ν f ≠ 0) :
    ∃ d : ℝ, 0 < d ∧ ∀ x : Pt m, 1 ≤ ‖x‖ →
      d ≤ |passageTime (convolutionDensity f σ ν) 0 x -
        passageTime (convolutionDensity f σ (reflectNoise f ν)) 0 x| := by
  have hdiff := density_origin_ne hrad hq hσ ν hne
  have cc (w) : Continuous (convolutionDensity f σ w) :=
    hc.comp (Example.continuous_convolution f hs w)
  have lo (w x) : 0 ≤ convolutionDensity f σ w x := (hb _).1
  have up (w x) : convolutionDensity f σ w x ≤ M := (hb _).2
  rcases order_density hpos hσ ν with h|h
  · obtain ⟨d, hd, hg⟩ := exists_passageTime_gain (cc _) (cc _) (lo _) (up _) h
      (lt_of_le_of_ne (h 0) hdiff)
    refine ⟨d, hd, fun x hx => ?_⟩
    rw [abs_sub_comm]
    exact (le_sub_iff_add_le.mpr (hg x (by simpa only [dist_zero_left] using hx))).trans
      (le_abs_self _)
  · obtain ⟨d, hd, hg⟩ := exists_passageTime_gain (cc _) (cc _) (lo _) (up _) h
      (lt_of_le_of_ne (h 0) hdiff.symm)
    refine ⟨d, hd, fun x hx => ?_⟩
    exact (le_sub_iff_add_le.mpr (hg x (by simpa only [dist_zero_left] using hx))).trans
      (le_abs_self _)

/-- A positive, uniform variance lower bound. This estimate itself gives no growth rate. -/
theorem uniform_variance_lower {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt m)} (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hi : 0 < ∫ x, f x)
    (hc : Continuous σ) {M : ℝ} (hb : ∀ z, 0 ≤ σ z ∧ σ z ≤ M)
    (hσ : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ c : ℝ, 0 < c ∧ ∀ x : Pt m, 1 ≤ ‖x‖ →
      c ≤ Var[fun ω => passageTime (convolutionDensity f σ (W ω)) 0 x; P] := by
  have hq := integral_sq_pos f hi
  have hZ : ¬ (fun ω => W ω f) =ᵐ[P] 0 := by
    intro hz
    rw [← WhiteNoiseProps.variance_eval_eq_integral hW f, variance_congr hz, variance_zero] at hq
    exact (lt_irrefl _) hq
  have hV := reflectNoise_isWhiteNoise hW f hq
  have hm : StrictMono σ ∨ StrictAnti σ :=
    hσ.imp strictMono_of_deriv_pos strictAnti_of_deriv_neg
  let I := {x : Pt m // 1 ≤ ‖x‖}
  obtain ⟨c, hc', hh⟩ := uniform_variance_lower_of_coupling (ι := I)
    hZ (fun x => passage_identDistrib hW hV hs hc 0 x.val)
    (fun x => passage_memLp hW hs hc hb 0 x.val 2)
    (fun ω hω => by
      obtain ⟨d, hd, hd'⟩ := reflection_gap hpos hrad hs hq hc hb hm (W ω) hω
      exact ⟨d, hd, fun x => hd' x.val x.property⟩)
  exact ⟨c, hc', fun x hx => hh ⟨x, hx⟩⟩

end FPP3
