module

public import FPP3.Indices.CentralInterval
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Multiplicative growth indices and additive slopes
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {A : ℝ → ℝ} {M m n : ℝ}

/-- The constants and threshold may depend on the exponent. -/
def upperPowers (A : ℝ → ℝ) : Set ℝ :=
  {b | ∃ T C : ℝ, 1 ≤ T ∧ 0 < C ∧
    ∀ m n : ℝ, T ≤ m → m ≤ n → A n / A m ≤ C * (n/m)^b}

def lowerPowers (A : ℝ → ℝ) : Set ℝ :=
  {a | ∃ T c : ℝ, 1 ≤ T ∧ 0 < c ∧
    ∀ m n : ℝ, T ≤ m → m ≤ n → c * (n/m)^a ≤ A n / A m}

noncomputable def upperIndex (A : ℝ → ℝ) : ℝ := sInf (upperPowers A)
noncomputable def lowerIndex (A : ℝ → ℝ) : ℝ := sSup (lowerPowers A)
noncomputable def logProfile (A : ℝ → ℝ) (x : ℝ) : ℝ := log (A (exp x))

theorem log_power_bound (hm : 0 < m) (hmn : m ≤ n) (hC : 0 < C) (b : ℝ) :
    log (C * (n/m)^b) = log C + b * (log n - log m) := by
  have hn := hm.trans_le hmn
  rw [log_mul hC.ne' (by positivity),log_rpow (by positivity),log_div hn.ne' hm.ne']

theorem upper_slope_iff (hM : 1 ≤ M) (hA : ∀ t, M ≤ t → 0 < A t) :
    b ∈ upperPowers A ↔ HasUpperSlope (logProfile A) b := by
  constructor
  · rintro ⟨T,C,hT,hC,h⟩
    refine ⟨log (max T M),max 0 (log C),le_max_left _ _,?_⟩
    intro x y hx hxy
    have hu := (log_le_iff_le_exp (zero_lt_one.trans_le (hT.trans (le_max_left T M)))).mp hx
    have hm := (le_max_right _ _).trans hu
    have hn := exp_le_exp.mpr hxy
    have hh := log_le_log (div_pos (hA _ (hm.trans hn)) (hA _ hm))
      (h _ _ ((le_max_left _ _).trans hu) hn)
    rw [log_div (hA _ (hm.trans hn)).ne' (hA _ hm).ne',
      log_power_bound (exp_pos x) hn hC,log_exp,log_exp] at hh
    unfold logProfile
    linarith only [hh,le_max_right 0 (log C)]
  rintro ⟨T,C,_,h⟩
  refine ⟨max M (exp T),exp C,hM.trans (le_max_left _ _),exp_pos C,?_⟩
  intro m n hm hmn
  have hm' := (le_max_left _ _).trans hm
  have hp := zero_lt_one.trans_le (hM.trans hm')
  have hn := hp.trans_le hmn
  have hh := h _ _ ((le_log_iff_exp_le hp).mpr ((le_max_right _ _).trans hm))
    (log_le_log hp hmn)
  simp only [logProfile,exp_log hp,exp_log hn] at hh
  rw [← log_le_log_iff (div_pos (hA _ (hm'.trans hmn)) (hA _ hm')) (by positivity),
    log_div (hA _ (hm'.trans hmn)).ne' (hA _ hm').ne',log_power_bound hp hmn (exp_pos C),log_exp]
  linarith only [hh]

theorem lower_slope_iff (hM : 1 ≤ M) (hA : ∀ t, M ≤ t → 0 < A t) :
    b ∈ lowerPowers A ↔ HasUpperSlope (fun x => -logProfile A x) (-b) := by
  constructor
  · rintro ⟨T,C,hT,hC,h⟩
    refine ⟨log (max T M),max 0 (-log C),le_max_left _ _,?_⟩
    intro x y hx hxy
    have hu := (log_le_iff_le_exp (zero_lt_one.trans_le (hT.trans (le_max_left T M)))).mp hx
    have hm := (le_max_right _ _).trans hu
    have hn := exp_le_exp.mpr hxy
    have he := h _ _ ((le_max_left _ _).trans hu) hn
    have hh := log_le_log (mul_pos hC
      (rpow_pos_of_pos (div_pos (exp_pos y) (exp_pos x)) b)) he
    rw [log_div (hA _ (hm.trans hn)).ne' (hA _ hm).ne',
      log_power_bound (exp_pos x) hn hC,log_exp,log_exp] at hh
    unfold logProfile
    linarith only [hh,le_max_right 0 (-log C)]
  rintro ⟨T,C,_,h⟩
  refine ⟨max M (exp T),exp (-C),hM.trans (le_max_left _ _),exp_pos _,?_⟩
  intro m n hm hmn
  have hm' := (le_max_left _ _).trans hm
  have hp := zero_lt_one.trans_le (hM.trans hm')
  have hn := hp.trans_le hmn
  have hh := h _ _ ((le_log_iff_exp_le hp).mpr ((le_max_right _ _).trans hm))
    (log_le_log hp hmn)
  simp only [logProfile,exp_log hp,exp_log hn] at hh
  rw [← log_le_log_iff (by positivity) (div_pos (hA _ (hm'.trans hmn)) (hA _ hm')),
    log_div (hA _ (hm'.trans hmn)).ne' (hA _ hm').ne',log_power_bound hp hmn (exp_pos (-C)),log_exp]
  linarith only [hh]

end FPP3
