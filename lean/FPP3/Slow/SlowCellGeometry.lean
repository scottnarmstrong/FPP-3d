module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.CellProfile
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geometry of short cells in fixed-power units
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}

theorem slow_cell_width_lower (h : SlowEnvelope P F M L) (hs : 0 < s) (hs' : s ≤ 1) (j : ℕ) :
    s^((2:ℝ)/3) * slowWidth M j (L j) ≤ slowWidth M j (s*L j) := by
  have hl := slow_length_pos h j
  have hh : (s^((2:ℝ)/3))^2 = s * s^((1:ℝ)/3) := by
    rw [← rpow_mul_natCast hs.le,show (2:ℝ)/3*((2:ℕ):ℝ)=1+1/3 by norm_num,
      rpow_add hs,rpow_one]
  have hq := slowScale_pos h.1 j hl
  have he := rpow_le_rpow_of_exponent_ge hs hs' (show slowIndex M ≤ 1/3 by linarith only [h.1.2.1])
  refine le_of_sq_le_sq ?_ (slowWidth_pos h.1 j (mul_pos hs hl)).le
  rw [mul_pow,hh,slowWidth_square h.1 j hl,slowWidth_square h.1 j (mul_pos hs hl),
    slowScale_rescale M j hs.le hl.le]
  linarith only [mul_le_mul_of_nonneg_right he (mul_pos (mul_pos hs hl) hq).le]

theorem slow_cell_scale_upper (h : SlowEnvelope P F M L) (hs : 0 < s) :
    ∀ᶠ j in atTop, ∀ r : ℝ, 0 < r → r ≤ 3*s*L j →
      slowScale M j r ≤ 3^(slowIndex M)*s^(slowIndex M)*slowScale M j (L j) := by
  have hv : 0 < 3*s := by positivity
  refine Eventually.of_forall fun j r hr hr' => ?_
  have hl := slow_length_pos h j
  rw [← Real.mul_rpow (by norm_num : (0:ℝ) ≤ 3) hs.le,
    ← slowScale_rescale M j hv.le hl.le]
  exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hr.le hr' h.1.1.le)
    (slowAmplitude_pos h.1 j).le

theorem slow_cell_distances (h : SlowEnvelope P F M L) (hs : 0 < s) (B : ℝ) :
    ∀ᶠ j in atTop, ∀ (t u : ℝ) (p q : BraidSpace),
      u-t ∈ Icc s (2*s) → ‖p‖ ≤ B → ‖q‖ ≤ B →
      dist (slowPoint L M j t p) (slowPoint L M j u q) ∈ Icc (s*L j) (3*s*L j) ∧
      256 ≤ dist (slowPoint L M j t p) (slowPoint L M j u q) ∧
      256 * (√2 * (s^((2:ℝ)/3) * slowWidth M j (L j))) ≤ dist (slowPoint L M j t p) (slowPoint L M j u q) := by
  let A := max (2*B) (256*√2*s^((2:ℝ)/3))
  have he := (slow_width_ratio h).const_mul A
  rw [mul_zero] at he
  have ht := Tendsto.const_mul_atTop hs (tendsto_slow_length h)
  filter_upwards [he.eventually (ge_mem_nhds hs),
    ht.eventually (eventually_ge_atTop (256:ℝ))] with j hj h₀
  intro t u p q htu hp hq
  have hl := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hl
  have hd : dist p q ≤ 2*B := by
    rw [dist_eq_norm,two_mul]
    exact (norm_sub_le _ _).trans (add_le_add hp hq)
  rw [← mul_div_assoc,div_le_iff₀ hl] at hj
  have h₁ : s * L j ≤ dist (slowPoint L M j t p) (slowPoint L M j u q) :=
    (mul_le_mul_of_nonneg_right htu.1 hl.le).trans (braidPoint_dist_lower _ _ _ _ _ _)
  refine ⟨⟨h₁,?_⟩,h₀.trans h₁,?_⟩
  · have hh := (mul_le_mul_of_nonneg_right (hd.trans (le_max_left _ _)) hw.le).trans hj
    refine (braidPoint_dist_upper hl.le hw.le (sub_nonneg.mp (hs.le.trans htu.1)) p q).trans ?_
    linarith only [hh,mul_le_mul_of_nonneg_right htu.2 hl.le]
  · have hh := (mul_le_mul_of_nonneg_right (le_max_right _ _) hw.le).trans hj
    linarith only [hh,h₁]

theorem slow_cell_width_control (h : SlowEnvelope P F M L) (hs : 0 < s) (hs' : s ≤ 1)
    {D : ℝ} (hD : 1 ≤ D) (hr : s*L j ≤ r) :
    (√2 * (s^((2:ℝ)/3) * slowWidth M j (L j)))^2 ≤ 2*r*(D*slowAmplitude M j*r^(slowIndex M)) := by
  have hl := slow_length_pos h j
  have hn := mul_pos hs hl
  have ha := slowAmplitude_pos h.1 j
  have hq := slowScale_pos h.1 j hn
  have h₀ := pow_le_pow_left₀
    (mul_nonneg (rpow_nonneg hs.le ((2:ℝ)/3)) (slowWidth_pos h.1 j hl).le)
    (slow_cell_width_lower h hs hs' j) 2
  rw [slowWidth_square h.1 j hn] at h₀
  have h₁ : slowScale M j (s*L j) ≤ D*slowAmplitude M j*r^(slowIndex M) :=
    mul_le_mul (le_mul_of_one_le_left ha.le hD)
      (rpow_le_rpow hn.le hr h.1.1.le) (by positivity)
      (mul_nonneg (zero_le_one.trans hD) ha.le)
  have hh := h₀.trans (mul_le_mul hr h₁ hq.le (hn.le.trans hr))
  rw [mul_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 2),mul_assoc 2 r]
  exact mul_le_mul_of_nonneg_left hh (by norm_num)

theorem slowPoint_cell (h : SlowEnvelope P F M L)
    (hx : dist x p ≤ s^((2:ℝ)/3)) :
    slowPoint L M j t x ∈ fiberBox (slowPoint L M j t p) (s^((2:ℝ)/3) * slowWidth M j (L j)) :=
  braidPoint_fiberBox (slowWidth_pos h.1 j (slow_length_pos h j)).le _ _ hx

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C V : ℝ}
variable {X : Setting 2} {D : ℝ}

theorem slow_cell_profile (h : SlowEnvelope P F M L) (hs : 0 < s) (hs' : s ≤ 1)
    (hD : 1 ≤ D) (hA : 1 ≤ slowAmplitude M j)
    (hp : ProfileScale X (D*slowAmplitude M j) (slowIndex M) (6*L j))
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hr : dist (slowPoint L M j t p) (slowPoint L M j u q) = r)
    (hd : r ∈ Icc (s*L j) (3*s*L j)) (hd' : 256 ≤ r)
    (hw : 256 * (√2 * (s^((2:ℝ)/3) * slowWidth M j (L j))) ≤ r) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (boxBudget 2 (slowIndex M) b 2 * (D*slowAmplitude M j*r^(slowIndex M))) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
        |X.passTime ω (slowPoint L M j t x) (slowPoint L M j u y) -
          dist (slowPoint L M j t x) (slowPoint L M j u y)| ≤ U ω := by
  have hl := slow_length_pos h j
  have hL : 2*r ≤ 6*L j := by
    linarith only [hd.2,mul_le_mul_of_nonneg_right hs' hl.le]
  have hw₀ := mul_nonneg (rpow_nonneg hs.le ((2:ℝ)/3)) (slowWidth_pos h.1 j hl).le
  obtain ⟨U,hU,hU',hh⟩ := uniform_small_boxes (by decide : 1 ≤ 2) hp hb'
    (one_le_mul_of_one_le_of_one_le hD hA) h.1.1 le_rfl h.1.le_one hd' hb (by norm_num) (slow_cell_width_control h hs hs' hD hd.1)
    hL hr hw (fiberBox_rect _ hw₀) (fiberBox_rect _ hw₀)
    (fun _ hv => fiberBox_radius_two hw₀ hv) (fun _ hv => fiberBox_radius_two hw₀ hv)
  exact ⟨U,hU,hU',fun ω _ _ hx hy =>
    hh ω _ (slowPoint_cell h hx) _ (slowPoint_cell h hy)⟩

end

end FPP3
