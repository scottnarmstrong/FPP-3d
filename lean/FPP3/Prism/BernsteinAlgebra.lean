module

public import FPP3.Prism.Saving
public import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith

/-!
# A variance-sensitive exponential bound without a moment series

Center Y and set Z equal to exp(Y) minus one. The pointwise
inequality Z − Y ≤ YZ gives both first-moment bounds below.
Only a variance estimate on Z − Y is needed after normalization.
-/

public section

open MeasureTheory ProbabilityTheory Real

namespace FPP3

theorem exp_remainder_one_sided (x : ℝ) :
    0 ≤ exp x - 1 - x ∧ exp x - 1 - x ≤ x * (exp x - 1) := by
  have hh := mul_le_mul_of_nonneg_left (add_one_le_exp (-x)) (exp_pos x).le
  rw [← exp_add, add_neg_cancel, exp_zero] at hh
  constructor
  · linarith only [add_one_le_exp x]
  linarith only [hh]

theorem exp_remainder_young (x : ℝ) :
    exp x - 1 - x ≤ x ^ 2 + (exp x - 1) ^ 2 / 4 := by
  refine (exp_remainder_one_sided x).2.trans ?_
  linarith only [sq_nonneg (2*x - (exp x - 1))]

theorem exp_remainder_scaled {a : ℝ} (ha : 0 ≤ a) (x : ℝ) :
    2*a*(exp x - 1 - x) ≤ 6*a^2*x^2 + (exp x - 1)^2/6 := by
  refine (mul_le_mul_of_nonneg_left (exp_remainder_one_sided x).2 (by positivity :
    0 ≤ 2*a)).trans ?_
  linarith only [sq_nonneg (6*a*x - (exp x - 1))]

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {Y : Ω → ℝ}

theorem centered_exp_first_moment (hY : MemLp Y 2 P)
    (hZ : MemLp (fun ω => exp (Y ω) - 1) 2 P) (hy : ∫ ω, Y ω ∂P = 0)
    (hy' : (∫ ω, Y ω ^ 2 ∂P) ≤ 1 / 6) :
    let Z := fun ω => exp (Y ω) - 1
    (∫ ω, Z ω ∂P) ≤ (∫ ω, Y ω ^ 2 ∂P) + (∫ ω, Z ω ^ 2 ∂P) / 4 ∧
    (∫ ω, Z ω ∂P) ^ 2 ≤ (∫ ω, Z ω ^ 2 ∂P) / 6 := by
  intro Z
  let a := ∫ ω, Z ω ∂P
  let R := fun ω => Z ω - Y ω
  have hi := hY.integrable (by norm_num)
  have hj : Integrable Z P := hZ.integrable (by norm_num)
  have hr : Integrable R P := hj.sub hi
  have he : (∫ ω, R ω ∂P) = a := by
    unfold R
    rw [integral_sub hj hi,hy,sub_zero]
  have ha : 0 ≤ a := he ▸ integral_nonneg (fun ω => (exp_remainder_one_sided (Y ω)).1)
  have h₁ : Integrable (fun ω => Y ω ^ 2) P := hY.integrable_sq
  have h₂ : Integrable (fun ω => Z ω ^ 2) P := hZ.integrable_sq
  constructor
  · change a ≤ _
    rw [← he, ← integral_div, ← integral_add h₁ (h₂.div_const _)]
    exact integral_mono hr (h₁.add (h₂.div_const 4)) fun ω => exp_remainder_young (Y ω)
  have hu : Integrable (fun ω => 6*a^2*Y ω^2 + Z ω^2/6) P :=
    (h₁.const_mul _).add (h₂.div_const _)
  have hh := integral_mono (hr.const_mul (2*a)) hu
    (fun ω => exp_remainder_scaled ha (Y ω))
  rw [integral_const_mul,he,integral_add (h₁.const_mul _) (h₂.div_const _),
    integral_const_mul,integral_div] at hh
  have hl := mul_le_mul_of_nonneg_left hy' (show 0 ≤ 6*a^2 by positivity)
  change a^2 ≤ _
  linarith only [hh,hl]

theorem centered_exp_bound (hY : MemLp Y 2 P)
    (hZ : MemLp (fun ω => exp (Y ω) - 1) 2 P) (hy : ∫ ω, Y ω ∂P = 0)
    (hy' : (∫ ω, Y ω ^ 2 ∂P) ≤ 1 / 6)
    (hr : variance (fun ω => exp (Y ω) - 1 - Y ω) P ≤
      (∫ ω, (exp (Y ω) - 1) ^ 2 ∂P) / 12) :
    (∫ ω, exp (Y ω) ∂P) ≤ 1 + 2 * ∫ ω, Y ω ^ 2 ∂P := by
  let Z := fun ω => exp (Y ω) - 1
  let R := fun ω => Z ω - Y ω
  have hi := hY.integrable (by norm_num)
  have hj : Integrable Z P := hZ.integrable (by norm_num)
  have hR : MemLp R 2 P := hZ.sub hY
  have h₁ : Integrable (fun ω => Y ω ^ 2) P := hY.integrable_sq
  have h₂ : Integrable (fun ω => Z ω ^ 2) P := hZ.integrable_sq
  have h₃ : Integrable (fun ω => R ω ^ 2) P := hR.integrable_sq
  have h₄ : Integrable (fun ω => 2 * R ω ^ 2 + 2 * Y ω ^ 2) P :=
    (h₃.const_mul _).add (h₁.const_mul _)
  have hh := integral_mono h₂ h₄ fun ω => by
    change Z ω ^ 2 ≤ 2 * (Z ω - Y ω) ^ 2 + 2 * Y ω ^ 2
    linarith only [sq_nonneg (Z ω - 2*Y ω)]
  rw [integral_add (h₃.const_mul _) (h₁.const_mul _),integral_const_mul,
    integral_const_mul] at hh
  change variance R P ≤ (∫ ω, Z ω ^ 2 ∂P) / 12 at hr
  rw [variance_eq_sub hR] at hr
  have he : (∫ ω, R ω ∂P) = ∫ ω, Z ω ∂P := by
    unfold R
    rw [integral_sub hj hi,hy,sub_zero]
  rw [he] at hr
  simp only [Pi.pow_apply] at hr
  obtain ⟨hl,hu⟩ := centered_exp_first_moment hY hZ hy hy'
  have hex : (fun ω => exp (Y ω)) = fun ω => Z ω + 1 := by
    funext ω
    exact (sub_add_cancel _ _).symm
  rw [hex,integral_add hj (integrable_const _),integral_const,probReal_univ,one_smul]
  change (∫ ω, Z ω ∂P) ≤ _ + (∫ ω, Z ω ^ 2 ∂P) / 4 at hl
  change (∫ ω, Z ω ∂P) ^ 2 ≤ (∫ ω, Z ω ^ 2 ∂P) / 6 at hu
  linarith only [hr,hl,hu,hh]

end FPP3
