module

public import FPP3.Indices.CentralInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Simultaneous approximation of the extremal slope on the two half-lines
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

/-- First choose a sequence of centers. For every error tolerance, the
same allowance then works for all shifts, once the center index is large
enough for that particular shift. -/
def SlopeCenters (F : ℝ → ℝ) (κ : ℝ) (p : ℕ → ℝ) : Prop :=
  Tendsto p atTop atTop ∧ ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 ≤ C ∧
    ∀ t : ℝ, ∀ᶠ n in atTop, |F (p n+t) - F (p n) - κ*t| ≤ ε*|t| + C

theorem SharpSlope.centers (h : SharpSlope F κ) :
    ∃ p : ℕ → ℝ, SlopeCenters F κ p := by
  let G (x) := F x - κ*x
  have hg : SharpSlope G 0 := h.centered
  choose T C hC hF using fun i => hg.1 _ (slopeAllowance_pos i)
  choose p hp hc using central_interval hg hC hF
  refine ⟨p,tendsto_atTop_mono hp tendsto_natCast_atTop_atTop,?_⟩
  intro ε hε
  obtain ⟨i,hi⟩ := (timeMesh_tendsto.eventually (ge_mem_nhds hε)).exists
  refine ⟨timeMesh i + C i,add_nonneg (timeMesh_pos i).le (hC i),?_⟩
  intro t
  filter_upwards [eventually_ge_atTop i,
    tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop |t|)] with j hj ht
  rw [show F (p j + t) - F (p j) - κ*t = G (p j+t) - G (p j) by unfold G; ring]
  exact (hc j i hj t ht).trans (by linarith only [mul_le_mul_of_nonneg_right hi (abs_nonneg t)])

theorem SlopeCenters.neg {p : ℕ → ℝ} (h : SlopeCenters (fun x => -F x) (-κ) p) :
    SlopeCenters F κ p := by
  refine ⟨h.1,fun ε he => ?_⟩
  obtain ⟨C,hC,hb⟩ := h.2 ε he
  refine ⟨C,hC,fun t => ?_⟩
  filter_upwards [hb t] with n hn
  rwa [← abs_neg,show -(F (p n + t) - F (p n) - κ*t) =
    -F (p n+t) - -F (p n) - -κ*t by ring]

end FPP3
