module

public import FPP3.Braids.RouteTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The cost of a route and the lower barrier inside a ball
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

theorem confinedCrossing_price (hab : a < b) (h : X ∈ confinedCrossing E a b x y D) :
    rationalCost X a b x y ≤ D := by
  obtain ⟨_,w,hw,ha⟩ := mem_iUnion.mp h
  have he := actionLe_link ha (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le) hab
  rw [hw.1.1,hw.1.2.1] at he
  rwa [rationalCost_apply _ hab]

theorem route_triangle (hX : RationalComposes X) (hτ : StrictMono τ)
    (w : ℕ → BraidSpace) (N : ℕ) :
    rationalCost X (τ 0) (τ N) (w 0) (w N) ≤
      ∑ i ∈ Finset.range N, rationalCost X (τ i) (τ (i+1)) (w i) (w (i+1)) := by
  induction N with
  | zero => simp [rationalCost]
  | succ n ih =>
    rw [Finset.sum_range_succ]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    exact (rationalCost_triangle hX (hτ hn) (hτ (Nat.lt_succ_self _)) _ _ (w n)).trans
      (add_le_add_left ih _)

theorem rowRoute_price (hX : RationalComposes X) (hτ : StrictMono τ)
    (h : rowRoute τ E L D (fun _ : Fin N => X)) :
    ∃ x ∈ E, ∃ y ∈ E, (x,y) ∈ L ∧ rationalCost X (τ 0) (τ N) x y < D := by
  obtain ⟨w,d,hw,hl,hd,h⟩ := h
  refine ⟨w 0,hw 0,w N,hw N,hl,lt_of_le_of_lt ?_ hd⟩
  refine (route_triangle hX hτ w N).trans ?_
  rw [← Fin.sum_univ_eq_sum_range]
  exact Finset.sum_le_sum fun i _ =>
    confinedCrossing_price (hτ (Nat.lt_succ_self i.val)) (h i)

theorem LinearEnvelope.lower_ball (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hab : a < b) (hx : x ∈ closedBall 0 B) (hy : y ∈ closedBall 0 B) :
    -(K*(1+B+B)) ≤ rationalCost X a b x y := by
  rw [mem_closedBall,dist_zero_right] at hx hy
  have he := (abs_le.mp (h a b le_rfl hab le_rfl x y)).1
  unfold rationalError at he
  have hp := kinetic_nonneg (sub_pos.mpr (show (a:ℝ) < b by exact_mod_cast hab)) x y
  have hm := mul_le_mul_of_nonneg_left (add_le_add (add_le_add (le_refl (1:ℝ)) hx) hy) hK
  linarith

theorem no_low_route (hX : RationalComposes X) (hτ : StrictMono τ) (hN : 0 < N)
    (h : LinearEnvelope X (τ 0) (τ N) K) (hK : 0 ≤ K) (B : ℝ) (L : Set BraidPair) :
    ¬ rowRoute τ (closedBall 0 B) L (-(K*(1+B+B))) (fun _ : Fin N => X) := by
  intro hr
  obtain ⟨x,hx,y,hy,_,he⟩ := rowRoute_price hX hτ hr
  exact he.not_ge (h.lower_ball hK (hτ hN) hx hy)

end FPP3
