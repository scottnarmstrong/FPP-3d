module

public import FPP3.Braids.ShortCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial boundary estimates when a common cut would leave the time interval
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem short_arrival (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hv : ℓ ≤ v) (hk : k ≤ n)
    (hR : R ≤ B)
    (hs : (a:ℝ) ≤ dyadicSize k) :
    startPenalty ℓ p x - v*arcMotion k v - dyadicSize k*v^2 ≤ arrivalPrice X ℓ p a x ∧
    arrivalPrice X ℓ p a x ≤ startPenalty ℓ p x + dyadicSize k*v^2 := by
  have hh := dyadicSize_pos k
  have hu := zero_le_one.trans hℓ
  have hv' := hu.trans hv
  rcases ht.1.eq_or_lt with he|ha
  · rw [← he,arrivalPrice_zero]
    have hm := mul_nonneg hv' (arcMotion_nonneg k hv')
    constructor <;> linarith only [hm,mul_nonneg hh.le (sq_nonneg v)]
  have he : (a:ℝ)-((0:ℚ):ℝ) ≤ dyadicSize k := by simpa using hs
  have hz := hx.trans hR
  obtain ⟨w,hw⟩ := arrivalPrice_witness hr.1 hr.2.1 hu p x ht.1
  have hm := hw.motion hr h hK hℓ ht hx hB hb hv hk 0 (left_mem_Icc.mpr ht.1) he
  have hp := (abs_le.mp (startPenalty_lipschitz hu p x (w 0))).2
  have hd := mul_le_mul hv hm dist_nonneg hv'
  have hl := hb.lower hk le_rfl ht.1 ht.2 he
    ((hw.radius hr h hK hℓ ht hx 0 (left_mem_Icc.mpr ht.1)).trans hB) hz
  have hc := hw.min_endpoint hr.2.1 hu ha
  rw [← rationalCost_apply X ha,initialPrice] at hc
  have hy := arrivalPrice_chord hr.1 hr.2.1 hu p le_rfl ha x x
  rw [arrivalPrice_zero] at hy
  exact ⟨by linarith only [hl,hc,hp,hd],
    hy.trans (add_le_add le_rfl (hb.stationary hk le_rfl ha ht.2 he hz))⟩

theorem short_departure (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (hB : gateRadius ℓ p R K ≤ B) (hb : MotionBudget X n B v) (hk : k ≤ n)
    (hR : R ≤ B)
    (hs : 1-(a:ℝ) ≤ dyadicSize k) :
    |departurePrice X a x| ≤ dyadicSize k*v^2 := by
  rcases ht.2.eq_or_lt with he|ha
  · rw [he,departurePrice_one,abs_zero]
    exact mul_nonneg (dyadicSize_pos _).le (sq_nonneg _)
  have he : ((1:ℚ):ℝ)-(a:ℝ) ≤ dyadicSize k := by simpa using hs
  have hz := hx.trans hR
  obtain ⟨w,hw⟩ := departurePrice_witness hr.1 hr.2.1 x ht.2
  have hl := hb.lower hk ht.1 ht.2 le_rfl he hz
    ((hw.radius hr h hK hℓ ht hx p 1 (right_mem_Icc.mpr ht.2)).trans hB)
  have hc := hw.min_endpoint hr.2.1 ha
  rw [← rationalCost_apply X ha] at hc
  have hy := departurePrice_chord hr.1 hr.2.1 ha le_rfl x x
  rw [departurePrice_one,add_zero] at hy
  exact abs_le.mpr ⟨hl.trans_eq hc,hy.trans (hb.stationary hk ht.1 ha le_rfl he hz)⟩

end FPP3
