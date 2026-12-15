module

public import FPP3.Braids.LocalCost
public import FPP3.Braids.NearArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transporting a near-arc comparison to a site's local coordinates
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


noncomputable def localSlope (ν : ProbabilityMeasure RationalField) (r v : ℝ) :=
  v * localWidth ν r / localGauge ν r

theorem NearArc.localize (hn : NearArc X a b v K w) (hr : 0 < r)
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r) (t : ℚ) (z : BraidSpace) :
    NearArc (localField ν hr t z X) (localTime r t a) (localTime r t b)
      (localSlope ν r v) (K/localGauge ν r) (localTrack (localWidth ν r) r t z w) := by
  have hh := worldTime_strict hr t
  constructor
  · intro i j l hi hij hjl hl
    have ha := hh.monotone hi
    have hb := hh.monotone hl
    rw [worldTime_local hr] at ha hb
    have he := hn.1 _ _ _ ha (hh hij) (hh hjl) hb
    rw [localTrack_cost hr hW,localTrack_cost hr hW,localTrack_cost hr hW,← add_div,← add_div]
    exact div_le_div_of_nonneg_right he hQ.le
  intro i hi
  obtain ⟨m,hm,he⟩ := hn.2 _ (worldTime_mem hr hi)
  refine ⟨localTime r t m,localTime_mem hr t hm,?_⟩
  rw [localTrack_arc hr hW,localTrack_arc hr hW,localField_arc,localTrack_at hr,
    worldPoint_local hW,localSlope,div_mul_eq_mul_div,mul_assoc v,localTrack_dist hW,
    worldTime_local hr,worldTime_local hr,← add_div,← add_div,← add_div]
  exact div_le_div_of_nonneg_right he hQ.le

theorem NearArc.raise (h : NearArc X a b v K w) (hv : v ≤ u) (hk : K ≤ L) :
    NearArc X a b u L w := by
  refine ⟨fun i j l hi hij hjl hl => (h.1 _ _ _ hi hij hjl hl).trans
    (add_le_add le_rfl hk),?_⟩
  intro t ht
  obtain ⟨s,hs,hh⟩ := h.2 _ ht
  exact ⟨s,hs,hh.trans (add_le_add (add_le_add le_rfl
    (mul_le_mul_of_nonneg_right hv dist_nonneg)) hk)⟩

end FPP3
