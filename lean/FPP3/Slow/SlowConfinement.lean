module

public import FPP3.Slow.SlowViolations
public import FPP3.Braids.FastConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Narrow confinement of fast crossings
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

variable {Λ : ℝ} {w : RationalTrajectory}

theorem slow_exit_penalty (hH : 0 < H) (hΛ : 0 < Λ) (hζ : ζ ≤ Λ/4)
    (hx : √(Λ*H)/2 < ‖x‖) (hs : 0 < s) (hs' : s ≤ 1) (ht : 0 < t) (ht' : t ≤ 1) :
    ζ*H ≤ kinetic s 0 x + kinetic t x 0 := by
  have ha : ‖x‖^2/2 ≤ kinetic s 0 x := by
    rw [kinetic,dist_zero_left,le_div_iff₀ (by positivity)]
    nlinarith only [mul_le_mul_of_nonneg_left hs' (sq_nonneg ‖x‖)]
  have hb : ‖x‖^2/2 ≤ kinetic t x 0 := by
    rw [kinetic,dist_zero_right,le_div_iff₀ (by positivity)]
    nlinarith only [mul_le_mul_of_nonneg_left ht' (sq_nonneg ‖x‖)]
  have hc : ζ*H ≤ ‖x‖^2 := by
    nlinarith only [mul_le_mul_of_nonneg_right hζ hH.le,
      pow_le_pow_left₀ (by positivity) hx.le 2,Real.sq_sqrt (mul_pos hΛ hH).le]
  linarith only [ha,hb,hc]

theorem slow_fast_exit (hw : ActionLe X w (Icc o (o+1)) o (o+1) (-H))
    (h₁ : w o = 0) (h₂ : w (o+1) = 0)
    (hH : 128 ≤ H) (hΛ : Λ ∈ Ioc (0:ℝ) 1) (hζ : ζ ≤ Λ/4)
    (hl : o < u) (hr : u < o+1) (hx : √(Λ*H)/2 < ‖w u‖) (hx' : ‖w u‖ ≤ 2*(√(Λ*H)/2)) :
    X ∈ fastAdjacent o (3*H) ((1+ζ)*H) := by
  have hu := action_midpoint hw hl hr
  rw [h₁,h₂] at hu
  have hb : ‖(0:BraidSpace)‖ ≤ 3*H := by rw [norm_zero]; linarith
  have h₀ : 0 < H := by linarith
  have hc : ‖w u‖ ≤ 3*H := by
    have hz : √(Λ*H) ≤ H := by
      rw [Real.sqrt_le_iff]
      exact ⟨h₀.le,by nlinarith only [mul_le_mul_of_nonneg_right (hΛ.2.trans
        (by linarith : 1 ≤ H)) h₀.le]⟩
    linarith only [hx',hz,h₀]
  have hs : stepSize (rationalStep _ _ hl) ≤ 1 := by
    change (u:ℝ)-o ≤ 1
    exact_mod_cast (show u-o ≤ 1 by linarith)
  have ht : stepSize (rationalStep _ _ hr) ≤ 1 := by
    change ((o+1:ℚ):ℝ)-u ≤ 1
    exact_mod_cast (show o+1-u ≤ 1 by linarith)
  have he := slow_exit_penalty h₀ hΛ.1 hζ hx (stepSize_pos _) hs (stepSize_pos _) ht
  refine fastAdjacent_mem le_rfl hl hr le_rfl hb hc hc hb ?_
  unfold rationalCorrection
  dsimp only
  linarith only [hu,he]

theorem slow_fast_confinement (hX : RegularField X) (hH : 128 ≤ H) (hΛ : Λ ∈ Ioc (0:ℝ) 1) (hζ : ζ ≤ Λ/4)
    (h : X ∈ originAtMost (translateStep o unitStep) (-H)) :
    X ∈ ballCrossing o (o+1) (√(Λ*H)/2) (-H) ∪ fastViolation o (3*H) ((1+ζ)*H) := by
  have ho : o < o+1 := by linarith
  have hs : translateStep o unitStep = rationalStep _ _ ho := by
    apply Subtype.ext
    exact Prod.ext (zero_add _) (add_comm _ _)
  rw [hs] at h
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hX.1 ho 0 0 (-H)).mp h
  by_cases he : TracksIn o (o+1) (√(Λ*H)/2) w
  · refine Or.inl ((confinedCrossing_iff hX.2.1 ho.le).mpr ⟨w,hw,hw',?_,ha⟩)
    exact fun i hi => mem_closedBall.mpr ((dist_zero_right _).trans_le (he i hi))
  have h₀ : 0 < H := by linarith
  have h₁ := hΛ.1
  have hr : 0 < √(Λ*H)/2 := by positivity
  obtain ⟨u,hu,h₁,h₂⟩ := action_exit hX.2.1 ho ha hr
    (by rw [hw,norm_zero]; exact hr.le) (by rw [hw',norm_zero]; exact hr.le) he
  exact Or.inr (Or.inr (slow_fast_exit ha hw hw' hH hΛ hζ hu.1 hu.2 h₁ h₂))

theorem SmallViolations.narrow_crossing (h : SmallViolations ν H ε ζ δ)
    (hν : ScaledModel ν ρ) (hH : 128 ≤ H) (hΛ : Λ ∈ Ioc (0:ℝ) 1) (hζ : ζ ≤ Λ/4) (o : ℚ) :
    (1-δ)*unitTail ν H ≤ (ν : Measure RationalField).real (ballCrossing o (o+1) (√(Λ*H)/2) (-H)) := by
  rw [sub_mul,one_mul]
  have he : unitTail ν H ≤ (ν : Measure RationalField).real
      (originAtMost (translateStep o unitStep) (-H)) :=
    (originAtMost_translate hν.2.1 unitStep o (-H)).ge
  exact probability_after_exclusion (hν.1.mono fun _ hX => slow_fast_confinement hX hH hΛ hζ)
    he (h o).1

end FPP3
