module

public import FPP3.Relay.Bounds
public import FPP3.Relay.Envelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Eight affine tests for the tail estimate

We bound all eight tests by their nonnegative maximum on each record.
Completing the square then costs at most the original sum of squares.
-/

@[expose] public section

open MeasureTheory Set Real Filter

namespace FPP3

/-- Linear form for the `i`-th slope when the ordinate has scale `M`. -/
noncomputable def relayTangent (M q : ℝ) (i : Fin 8) (x y : ℝ) : ℝ :=
  (q * ((i.val : ℝ) + 1) ^ 2) * x -
    (M * ((q * ((i.val : ℝ) + 1) ^ 2) / 2) ^ 2) * y

/-- Finite upper envelope of the linear forms and zero. -/
noncomputable def relayCap (M q x y : ℝ) : ℝ :=
  max 0 (Finset.univ.sup' Finset.univ_nonempty fun i => relayTangent M q i x y)

variable {M q x y : ℝ}

theorem relayTangent_le_cap (M q x y : ℝ) (i : Fin 8) :
    relayTangent M q i x y ≤ relayCap M q x y :=
  (Finset.le_sup' (fun j => relayTangent M q j x y) (Finset.mem_univ i)).trans (le_max_right _ _)

theorem relayCap_upper (hM : 0 ≤ M) (hq : 0 ≤ q) (hx : x ≤ 1) (hy : 0 ≤ y) :
    relayCap M q x y ≤ q * 64 := by
  refine max_le (by positivity) (Finset.sup'_le _ _ fun i _ => ?_)
  have hi : (i.val : ℝ) + 1 ≤ 8 := by exact_mod_cast i.isLt
  have hs : ((i.val : ℝ) + 1) ^ 2 ≤ 64 := by
    exact (pow_le_pow_left₀ (by positivity) hi 2).trans (by norm_num)
  exact (sub_le_self _ (mul_nonneg (mul_nonneg hM (sq_nonneg _)) hy)).trans
    ((mul_le_of_le_one_right (mul_nonneg hq (sq_nonneg _)) hx).trans
      (mul_le_mul_of_nonneg_left hs hq))

theorem relayCap_square (M q x y : ℝ) :
    M * (relayCap M q x y * y) ≤ x ^ 2 := by
  unfold relayCap
  obtain ⟨i, _, hi⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty
    (fun j => relayTangent M q j x y)
  rw [hi]
  rcases le_total (relayTangent M q i x y) 0 with h | h
  · rw [max_eq_left h, zero_mul, mul_zero]
    exact sq_nonneg _
  rw [max_eq_right h]
  let a := q * ((i.val : ℝ) + 1) ^ 2
  change M * ((a * x - (M * (a / 2) ^ 2) * y) * y) ≤ x ^ 2
  nlinarith only [sq_nonneg (x - M * (a / 2) * y)]

theorem relayTangent_price {θ β T u v X Y E R F : ℝ} (hθ : 0 < θ) (hq : 0 ≤ q)
    (i : Fin 8) (hl : F ≤ θ * tariffAlpha θ q β T i * Y + E)
    (hr : u - X ≤ β * (v - Y) + R) :
    ((i.val : ℝ) + 1) ^ 2 * (F - (E + q * (R + β * v - u))) ≤
      relayTangent (θ * T ^ 2 / 64) q i X Y := by
  let k := ((i.val : ℝ) + 1) ^ 2
  have ha : θ * tariffAlpha θ q β T i = q * β - (θ * T ^ 2 / 64) * (q ^ 2 / 4) * k := by
    rw [tariffAlpha, mul_sub, mul_div_cancel₀ _ hθ.ne']
    unfold k
    ring
  rw [ha] at hl
  change k * _ ≤ q * k * X - (θ * T ^ 2 / 64) * (q * k / 2) ^ 2 * Y
  have he : F - (E + q * (R + β * v - u)) ≤ q * X - (θ * T ^ 2 / 64) * (q ^ 2 / 4) * k * Y := by
    linarith only [hl, mul_le_mul_of_nonneg_left hr hq]
  exact (mul_le_mul_of_nonneg_left he (show 0 ≤ k from sq_nonneg _)).trans_eq (by ring)

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {f g : Ω → ℝ}

theorem relayBound_cap (hM : 0 ≤ M) (hq : 0 ≤ q)
    (hf : RelayBound μ f 1) (hg : RelayBound μ g 1) :
    RelayBound μ (fun ω => relayCap M q (f ω) (g ω)) (q * 64) := by
  have ht (i : Fin 8) : Measurable (fun ω => relayTangent M q i (f ω) (g ω)) :=
    (measurable_const.mul hf.meas).sub (measurable_const.mul hg.meas)
  refine ⟨measurable_const.max ?_, ?_⟩
  · convert! Finset.measurable_sup' Finset.univ_nonempty (fun i _ => ht i) using 1
  · filter_upwards [hf.upper, hg.nonneg] with ω hx hy
    exact ⟨le_max_left _ _, relayCap_upper hM hq hx hy⟩

end FPP3
