module

public import FPP3.Braids.ArcDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Control of a cut point on a short priced arc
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


theorem MotionBudget.kinetic_upper (hb : MotionBudget X n R v) (hk : k ≤ n)
    (ha : 0 ≤ a) (hab : a < b) (hc : b ≤ 1) (hs : (b:ℝ)-a ≤ dyadicSize k)
    (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    kinetic ((b:ℝ)-a) x y ≤ rationalCost X a b x y + dyadicSize k * v^2 := by
  have hh := (abs_le.mp (hb k hk a b ha hab hc hs x y hx hy)).1
  unfold rationalError at hh
  linarith only [hh]

theorem PricedArc.piece_cost (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hu : a < u) (hu' : u < b) (hs : (b:ℝ)-a ≤ dyadicSize k) :
    kinetic ((u:ℝ)-a) (w a) (w u) + kinetic ((b:ℝ)-u) (w u) (w b) ≤
      7 * dyadicSize k * v^2 := by
  have hab := hu.trans hu'
  have hu₀ : (a:ℝ) ≤ u := by exact_mod_cast hu.le
  have hu₁ : (u:ℝ) ≤ b := by exact_mod_cast hu'.le
  have hm := hw u ⟨hu.le,hu'.le⟩
  have hl := hb.kinetic_upper hk ha hu (hu'.le.trans hc)
    (by linarith only [hs,hu₁]) (hw _ (left_mem_Icc.mpr hab.le)) hm
  have hr := hb.kinetic_upper hk (ha.trans hu.le) hu' hc
    (by linarith only [hs,hu₀]) hm (hw _ (right_mem_Icc.mpr hab.le))
  have hh := h.cost_upper hb hv ha hc hw hk hab hs
  linarith only [hl,hr,hh,h.1 a u b le_rfl hu hu' le_rfl]

theorem PricedArc.pieces (h : PricedArc X a b v w) (hb : MotionBudget X n R v)
    (hv : 0 ≤ v) (ha : 0 ≤ a) (hc : b ≤ 1) (hw : TracksIn a b R w)
    (hk : k ≤ n)
    (hu : u ∈ Icc a b) (hs : (b:ℝ)-a ≤ dyadicSize k) :
    dist (w a) (w u) ≤ 4 * dyadicSize k * v ∧
    dist (w b) (w u) ≤ 4 * dyadicSize k * v := by
  have hd := h.distance hb hv ha hc hw hk (hu.1.trans hu.2) hs
  have hn := (dist_nonneg.trans hd)
  rcases hu.1.eq_or_lt with he|hl
  · rw [← he,dist_self,dist_comm (w b)]
    exact ⟨hn,hd⟩
  rcases hu.2.eq_or_lt with he|hr
  · rw [he,dist_self]
    exact ⟨hd,hn⟩
  have ht := h.piece_cost hb hv ha hc hw hk hl hr hs
  have h₁ : 0 < (u:ℝ)-a := sub_pos.mpr (by exact_mod_cast hl)
  have h₂ : 0 < (b:ℝ)-u := sub_pos.mpr (by exact_mod_cast hr)
  unfold kinetic at ht
  rw [dist_comm (w b) (w u)]
  exact ⟨motion_piece h₁ (by linarith only [h₂,hs]) hv
    ((le_add_of_nonneg_right (by positivity)).trans ht),
    motion_piece h₂ (by linarith only [h₁,hs]) hv
      ((le_add_of_nonneg_left (by positivity)).trans ht)⟩

end FPP3
