module

public import FPP3.Braids.KineticExit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement of all minimizing chords over a short step
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

theorem small_time_no_exit (hK : 0 ≤ K) (hB : 0 ≤ B) (ht : 0 < t)
    (hs : 2*t*K*(5+6*B) < 1)
    (h : (s-B)^2 ≤ 2*t*(K*(3+4*B+2*s))) : s ≤ B+1 := by
  by_contra! hn
  have hd : 1 ≤ s-B := by linarith
  have he : 3+4*B+2*s ≤ (5+6*B)*(s-B) := by
    linarith only [mul_le_mul_of_nonneg_left hd (show 0 ≤ 3+6*B by positivity)]
  have hh := h.trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left he hK)
    (show 0 ≤ 2*t by positivity))
  have hp := zero_lt_one.trans_le hd
  have hm := mul_lt_mul_of_pos_right hs hp
  nlinarith only [hh,hm,mul_le_mul_of_nonneg_right hd hp.le]

theorem LinearEnvelope.short_exit (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hs : 2*((b:ℝ)-a)*K*(5+6*B) < 1)
    (ha : a < u) (hb : u < b) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B)
    (hc : rationalCost X a u x z + rationalCost X u b z y ≤ rationalCost X a b x y) :
    ‖z‖ ≤ B+1 := by
  rcases le_total ‖z‖ B with hz | hz
  · exact hz.trans (le_add_of_nonneg_right zero_le_one)
  have ht := sub_pos.mpr (show (a:ℝ) < u by exact_mod_cast ha)
  have ht' := sub_pos.mpr (show (u:ℝ) < b by exact_mod_cast hb)
  have hu := sub_pos.mpr (show (a:ℝ) < b by exact_mod_cast ha.trans hb)
  refine small_time_no_exit hK ((norm_nonneg _).trans hx) hu hs ?_
  have he := kinetic_exit ht ht' hx hy hz
  rw [show (u:ℝ)-a + ((b:ℝ)-u) = (b:ℝ)-a by ring] at he
  refine he.trans (mul_le_mul_of_nonneg_left ?_ (by positivity))
  have h₁ := (abs_le.mp (h a u le_rfl ha hb.le x z)).1
  have h₂ := (abs_le.mp (h u b ha.le hb le_rfl z y)).1
  have h₃ := (abs_le.mp (h a b le_rfl (ha.trans hb) le_rfl x y)).2
  unfold rationalError at h₁ h₂ h₃
  linarith only [hc,h₁,h₂,h₃,mul_le_mul_of_nonneg_left hx hK,mul_le_mul_of_nonneg_left hy hK]

theorem LinearEnvelope.short_minimum (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hs : 2*((b:ℝ)-a)*K*(5+6*B) < 1)
    (hx : ‖w a‖ ≤ B) (hy : ‖w b‖ ≤ B)
    (ha : ActionLe X w (Icc a b) a b (rationalCost X a b (w a) (w b))) (hu : u ∈ Icc a b) :
    ‖w u‖ ≤ B+1 := by
  rcases hu.1.eq_or_lt with rfl | hl
  · exact hx.trans (le_add_of_nonneg_right zero_le_one)
  rcases hu.2.eq_or_lt with rfl | hr
  · exact hy.trans (le_add_of_nonneg_right zero_le_one)
  obtain ⟨_,_,h₁,h₂,h₃⟩ := actionLe_split hl.le hr.le ha
  refine h.short_exit hK hs hl hr hx hy ?_
  rw [rationalCost_apply _ hl,rationalCost_apply _ hr]
  exact (add_le_add (actionLe_link h₁ (left_mem_Icc.mpr hl.le) (right_mem_Icc.mpr hl.le) hl)
    (actionLe_link h₂ (left_mem_Icc.mpr hr.le) (right_mem_Icc.mpr hr.le) hr)).trans h₃

theorem short_confined_price (hX : RegularField X) (hab : a < b)
    (h : LinearEnvelope X a b K) (hK : 0 ≤ K) (hs : 2*((b:ℝ)-a)*K*(5+6*B) < 1)
    (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) :
    X ∈ confinedCrossing (closedBall 0 (B+1)) a b x y (rationalCost X a b x y) := by
  have he : X (rationalStep a b hab) (x,y) ≤ rationalCost X a b x y :=
    (rationalCost_apply X hab _ _).symm.le
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hX.1 hab x y _).mp he
  subst x y
  refine (confinedCrossing_iff hX.2.1 hab.le).mpr ⟨w,rfl,rfl,?_,ha⟩
  intro u hu
  rw [mem_closedBall,dist_zero_right]
  exact h.short_minimum hK hs hx hy ha hu

end FPP3
