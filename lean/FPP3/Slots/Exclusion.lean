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

/-- A slow law would supply a fast crossing at a height for which the
independent grid both permits and forbids the required marked steps. -/
theorem SlowLaw.impossible (hν : SlowLaw ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/100) : False := by
  obtain ⟨L,hL,hno⟩ := hν.grid_obstruction
  obtain ⟨c,hc,hgrid⟩ := hν.slot_grid hρ hr
  obtain ⟨D,ε₀,h₀,hfast⟩ := hν.fast_power hρ hr
  obtain ⟨B,hpar⟩ := scale_parameters hc D L hL
  let ε := min ε₀ 1
  let Λ := ε / 10^15
  have he : 0 < ε := lt_min h₀ zero_lt_one
  have ha : ε ≤ 1 := min_le_right _ _
  have hΛ : 0 < Λ := by unfold Λ; positivity
  have hΛ' : Λ ≤ 1 := by unfold Λ; linarith only [ha]
  let ζ := Λ / 4
  have hζ : 0 < ζ := by unfold ζ; positivity
  have hreg := hν.portal_polynomial hρ hr hΛ B (B*60)
  obtain ⟨t,ht⟩ := eventually_atTop.1 (hpar.and (hreg.and (eventually_ge_atTop (4/Λ))))
  obtain ⟨H,hHt,hH,hp,_,hd,hf⟩ :=
    hfast ε he (min_le_left _ _) Λ ⟨hΛ,hΛ'⟩ ζ hζ le_rfl (B*60) t
  obtain ⟨⟨n,r,w,hn,hr',hq,hw,hc',hb,hq',hu⟩,ht',hh⟩ := ht H hHt
  have hW := slot_wide hH hw
  obtain ⟨hwq,hs,hR⟩ := slot_choice_limits hc hH hW hq'
  let M := (2:ℕ)^(22*n)
  let Q := (2:ℕ)^r
  let S := (Q:ℝ)*2^n
  let R := (Q:ℝ)*Real.sqrt ((M:ℝ)*2^n)
  have hn' : 1 ≤ n := by
    have := (Nat.mul_le_mul_right r hL).trans hn
    omega
  obtain ⟨G,hG,hg,hfail⟩ := hgrid n M hn' rfl w H S R (by linarith only [hH])
    (by simpa using hc') hs (mul_le_mul_of_nonneg_right hR (Real.sqrt_nonneg _))
  have hw' : 1 ≤ (w:ℚ) := by exact_mod_cast (show 1 ≤ w by omega)
  let g : SlotGrid := ⟨G,w,hG,zero_lt_one.trans_le hw'⟩
  have ht'' := ht' w hw' (by simpa using hb)
  obtain ⟨hscale,hroot⟩ := slot_portal_parameters (W := w) he ha hΛ le_rfl hζ le_rfl
    hH hh (by simpa using hw)
  have hq'' : 100*(n+1) ≤ (2:ℕ)^r := by exact_mod_cast hq
  have hprice : 16/(Q:ℝ) ≤ unitTail ν H :=
    slot_price_bound (by unfold Q; positivity) hp hd (by unfold Q; simpa using hu)
  exact hno n r hn hr' hq'' w g hW hwq rfl hg hscale hroot hprice
    (by positivity) (slot_loss_bound hW hb) hf ht'' hfail

end FPP3
