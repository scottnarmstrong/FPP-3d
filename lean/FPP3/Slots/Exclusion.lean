module

public import FPP3.Slots.Compatible
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Excluding the law at a slow record
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}

/-- The ceiling on the number of blocks and the largest portal window
can both be chosen before the law is specified. -/
theorem finite_future_obstruction (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ T : ℝ, 1 ≤ T ∧ ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      ¬ FutureMoment ν T := by
  obtain ⟨L,hL,hno⟩ := SlowLaw.grid_obstruction
  obtain ⟨c,hc,hgrid⟩ := SlowLaw.slot_grid hρ hr
  obtain ⟨D,ε₀,h₀,hfast⟩ := SlowLaw.fast_power hρ hr
  obtain ⟨B,hpar⟩ := scale_parameters hc D L hL
  let ε := min ε₀ 1
  let Λ := ε / 10^15
  have he : 0 < ε := lt_min h₀ zero_lt_one
  have ha : ε ≤ 1 := min_le_right _ _
  have hΛ : 0 < Λ := by unfold Λ; positivity
  have hΛ' : Λ ≤ 1 := by unfold Λ; linarith only [ha]
  let ζ := Λ / 4
  have hζ : 0 < ζ := by unfold ζ; positivity
  have hreg := SlowLaw.portal_polynomial hρ hr hΛ B (B*60)
  obtain ⟨t,ht⟩ := eventually_atTop.1 (hpar.and (hreg.and (eventually_ge_atTop (4/Λ))))
  obtain ⟨U,hU⟩ :=
    hfast ε he (min_le_left _ _) Λ ⟨hΛ,hΛ'⟩ ζ hζ le_rfl (B*60) t
  let y := (max 1 U)^B
  let Z := (2:ℝ)^(22 * ⌈y⌉₊)
  have hy : 1 ≤ y := one_le_pow₀ (le_max_left _ _)
  have hz : 1 ≤ Z := one_le_pow₀ (by norm_num)
  refine ⟨2+2*y*Z,by linarith only [one_le_mul_of_one_le_of_one_le hy hz],?_⟩
  intro ν hν hF
  obtain ⟨H,hHt,hHU,hH,hp,_,hd,hf⟩ := hU ν hν
  obtain ⟨⟨n,r,w,hn,hr',hq,hw,hc',hb,hq',hu⟩,ht',hh⟩ := ht H hHt
  have hW := slot_wide hH hw
  obtain ⟨hwq,hs,hR⟩ := slot_choice_limits hc hH hW hq'
  let M := (2:ℕ)^(1099*n/50)
  let Q := (2:ℕ)^r
  let S := (Q:ℝ)*2^n
  let R := (Q:ℝ)*Real.sqrt ((M:ℝ)*2^n)
  have hn' : 1 ≤ n := by
    have := (Nat.mul_le_mul_right r hL).trans hn
    omega
  have hwy : (w:ℝ) ≤ y := hb.trans (pow_le_pow_left₀ (by linarith only [hH])
    (hHU.trans (le_max_right _ _)) B)
  have hny : (n:ℝ) ≤ y := by
    refine le_trans (le_trans ?_ hc') hwy
    have hu : 1 ≤ H+(n:ℝ) := by linarith only [hH,Nat.cast_nonneg (α := ℝ) n]
    exact (show (n:ℝ) ≤ H+n by linarith only [hH]).trans
      ((le_self_pow₀ hu (by decide : (8:ℕ) ≠ 0)).trans
        (le_mul_of_one_le_left (zero_le_one.trans (one_le_pow₀ hu)) hc))
  have hnz : n ≤ ⌈y⌉₊ := Nat.cast_le.mp (hny.trans (Nat.le_ceil y))
  have hMZ : (M:ℝ) ≤ Z := by
    unfold M Z
    rw [Nat.cast_pow,Nat.cast_ofNat]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  have hF' : FutureMoment ν (2*((w:ℚ):ℝ)*M) := by
    apply hF.restrict
    push_cast
    refine le_trans ?_ (le_add_of_nonneg_left (by norm_num))
    exact mul_le_mul (mul_le_mul_of_nonneg_left hwy (by norm_num)) hMZ
      (by positivity) (by positivity)
  obtain ⟨G,hG,hg,hfail⟩ := hgrid ν hν n M hn' rfl w H S R (by linarith only [hH])
    (by simpa using hc') hs (mul_le_mul_of_nonneg_right hR (Real.sqrt_nonneg _)) hF'
  have hw' : 1 ≤ (w:ℚ) := by exact_mod_cast (show 1 ≤ w by omega)
  let g : SlotGrid := ⟨G,w,hG,zero_lt_one.trans_le hw'⟩
  have hF'' : FutureMoment ν (2+2*((w:ℚ):ℝ)) := by
    apply hF.restrict
    push_cast
    exact add_le_add le_rfl ((mul_le_mul_of_nonneg_left hwy (by norm_num : (0:ℝ) ≤ 2)).trans
      (le_mul_of_one_le_right (by positivity) hz))
  have ht'' := ht' ν hν w hw' (by simpa using hb) hF''
  obtain ⟨hscale,hroot⟩ := slot_portal_parameters (W := w) he ha hΛ le_rfl hζ le_rfl
    hH hh (by simpa using hw)
  have hq'' : 100*(n+1) ≤ (2:ℕ)^r := by exact_mod_cast hq
  have hprice : 16/(Q:ℝ) ≤ unitTail ν H :=
    slot_price_bound (by unfold Q; positivity) hp hd (by unfold Q; simpa using hu)
  exact hno ν ρ hν n r hn hr' hq'' w g hW hwq rfl hg hscale hroot hprice
    (by positivity) (slot_loss_bound hW hb) hf ht'' hfail

theorem SlowLaw.impossible (hν : SlowLaw ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/100) : False := by
  obtain ⟨T,_,h⟩ := finite_future_obstruction hρ hr
  exact h ν hν.base fun i hi _ => hν.future i hi

end FPP3
