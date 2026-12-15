module

public import FPP3.Braids.SmallCorrection
public import FPP3.Braids.PathConfinement
public import FPP3.Braids.KineticWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact control of minimizing paths on windows away from zero duration
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}

theorem LinearEnvelope.restrict (h : LinearEnvelope X a b K) (hd : a ≤ d) (he : e ≤ b) :
    LinearEnvelope X d e K :=
  fun _ _ h₁ h₂ h₃ => h _ _ (hd.trans h₁) h₂ (h₃.trans he)

theorem LinearEnvelope.upper_cost (h : LinearEnvelope X a b K) (hK : 0 ≤ K) (hα : 0 < α)
    (hd : a ≤ d) (hde : d < e) (he : e ≤ b)
    (ht : α ≤ (e:ℝ)-d) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) :
    X (rationalStep d e hde) (x,y) ≤ 2*B^2/α + K*(1+2*B) := by
  have hh := (abs_le.mp (h d e hd hde he x y)).2
  rw [rationalError,rationalCost_apply _ hde] at hh
  linarith only [hh,kinetic_window hα ht hx hy,mul_le_mul_of_nonneg_left hx hK,
    mul_le_mul_of_nonneg_left hy hK]

def CompactMinima (X : RationalField) (a b : ℚ) (α B H : ℝ) : Prop :=
  ∀ d e : ℚ, a ≤ d → ∀ hde : d < e, e ≤ b → α ≤ (e:ℝ)-d →
    ∀ x y, ‖x‖ ≤ B → ‖y‖ ≤ B →
    ∃ w, w d = x ∧ w e = y ∧ (∀ i ∈ Icc d e, ‖w i‖ ≤ H) ∧
      ActionLe X w (Icc d e) d e (X (rationalStep d e hde) (x,y))

theorem compact_minima (hX : GlobalEnvelope X) (hc : RationalComposes X)
    (a b : ℚ) (B : ℝ) (hα : 0 < α) : ∃ H, B ≤ H ∧ 0 ≤ H ∧ CompactMinima X a b α B H := by
  obtain ⟨K,hK,hl⟩ := hX a b
  let T := |(b:ℝ)-(a:ℝ)|
  let D := 2*B^2/α + K*(1+2*B)
  let H := confinementRadius T K B D
  refine ⟨max |B| H,(le_abs_self _).trans (le_max_left _ _),
    (abs_nonneg _).trans (le_max_left _ _),?_⟩
  intro d e hd hde he ht x y hx hy
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hc hde x y _).mp le_rfl
  refine ⟨w,hw,hw',?_,ha⟩
  have hd' : X (rationalStep d e hde) (x,y) ≤ D := hl.upper_cost hK hα hd hde he ht hx hy
  have hb : (e:ℝ)-(d:ℝ) ≤ T := (sub_le_sub (by exact_mod_cast he) (by exact_mod_cast hd)).trans
    (le_abs_self _)
  intro i hi
  refine le_trans ?_ (le_max_right _ _)
  exact action_confinement (hl.restrict hd he) hK (abs_nonneg _) hb hi (by rwa [hw])
    (fun L hL => (ha L hL).trans hd')

theorem rationalCost_triangle (hc : RationalComposes X) (hd : d < u) (he : u < e)
    (x y z : BraidSpace) : rationalCost X d e x y ≤
      rationalCost X d u x z + rationalCost X u e z y := by
  rw [rationalCost_apply _ (hd.trans he),rationalCost_apply _ hd,rationalCost_apply _ he]
  exact (hc d u e hd he x y).1 z

theorem rationalCost_three (hc : RationalComposes X) (hd : d < i₁) (hi : i₁ < i₂)
    (he : i₂ < e) (x y p q : BraidSpace) : rationalCost X d e x y ≤
      rationalCost X d i₁ x p + rationalCost X i₁ i₂ p q + rationalCost X i₂ e q y :=
  (rationalCost_triangle hc (hd.trans hi) he x y q).trans
    (add_le_add_left (rationalCost_triangle hc hd hi x q p) _)

end FPP3
