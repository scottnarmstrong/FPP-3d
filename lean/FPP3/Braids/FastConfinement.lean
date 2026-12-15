module

public import FPP3.Braids.FirstExit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A negative unit cost forces a confined crossing outside the violation event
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
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}
variable {ζ : ℝ} {w' : RationalTrajectory}

theorem action_midpoint (hw : ActionLe X w (Icc a b) a b D)
    (ha : a < u) (hb : u < b) :
    X (rationalStep _ _ ha) (w a,w u) + X (rationalStep _ _ hb) (w u,w b) ≤ D := by
  have hh := (ha.trans hb).le
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff hh).mp hw
  have hu : u ∈ Icc a b := ⟨ha.le,hb.le⟩
  have he := add_le_add (hp' a (left_mem_Icc.mpr hh) u hu ha)
    (hp' u hu b (right_mem_Icc.mpr hh) hb)
  exact he.trans ((show p u - p a + (p b-p u) = p b - p a by ring).trans_le hp)

theorem fast_exit (hw : ActionLe X w (Icc o (o+1)) o (o+1) (-H))
    (h₁ : w o = 0) (h₂ : w (o+1) = 0)
    (hH : 128 ≤ H) (hζ : ζ ≤ 1/2)
    (hl : o < u) (hr : u < o+1) (hx : H/8 < ‖w u‖) (hx' : ‖w u‖ ≤ 2*(H/8)) :
    X ∈ fastAdjacent o (3*H) ((1+ζ)*H) := by
  have hu := action_midpoint hw hl hr
  rw [h₁,h₂] at hu
  have hb : ‖(0:BraidSpace)‖ ≤ 3*H := by rw [norm_zero]; linarith
  have hc : ‖w u‖ ≤ 3*H := by linarith
  have hs : stepSize (rationalStep _ _ hl) ≤ 1 := by
    change (u:ℝ)-o ≤ 1
    exact_mod_cast (show u-o ≤ 1 by linarith)
  have he := exit_penalty hH hζ hx (stepSize_pos _) hs (stepSize_pos (rationalStep _ _ hr))
  refine fastAdjacent_mem le_rfl hl hr le_rfl hb hc hc hb ?_
  unfold rationalCorrection
  dsimp only
  linarith only [hu,he]

theorem fast_confinement (hX : RegularField X) (hH : 128 ≤ H) (hζ : ζ ≤ 1/2)
    (h : X ∈ originAtMost (translateStep o unitStep) (-H)) :
    X ∈ ballCrossing o (o+1) (H/8) (-H) ∪ fastViolation o (3*H) ((1+ζ)*H) := by
  have ho : o < o+1 := by linarith
  have hs : translateStep o unitStep = rationalStep _ _ ho := by
    apply Subtype.ext
    exact Prod.ext (zero_add _) (add_comm _ _)
  rw [hs] at h
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hX.1 ho 0 0 (-H)).mp h
  by_cases he : TracksIn o (o+1) (H/8) w
  · refine Or.inl ((confinedCrossing_iff hX.2.1 ho.le).mpr ⟨w,hw,hw',?_,ha⟩)
    exact fun i hi => mem_closedBall.mpr ((dist_zero_right _).trans_le (he i hi))
  have hr : 0 < H/8 := by linarith
  obtain ⟨u,hu,h₁,h₂⟩ := action_exit hX.2.1 ho ha hr
    (by rw [hw,norm_zero]; exact hr.le) (by rw [hw',norm_zero]; exact hr.le) he
  exact Or.inr (Or.inr (fast_exit ha hw hw' hH hζ hu.1 hu.2 h₁ h₂))

theorem SmallViolations.crossing (h : SmallViolations ν H ε ζ δ)
    (hν : ScaledModel ν ρ) (hH : 128 ≤ H) (hζ : ζ ≤ 1/2) (o : ℚ) :
    (1-δ)*unitTail ν H ≤ (ν : Measure RationalField).real (ballCrossing o (o+1) (H/8) (-H)) := by
  rw [sub_mul,one_mul]
  have he : unitTail ν H ≤ (ν : Measure RationalField).real
      (originAtMost (translateStep o unitStep) (-H)) :=
    (originAtMost_translate hν.2.1 unitStep o (-H)).ge
  exact probability_after_exclusion (hν.1.mono fun _ hX => fast_confinement hX hH hζ)
    he (h o).1

end FPP3
