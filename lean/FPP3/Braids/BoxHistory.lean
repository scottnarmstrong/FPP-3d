module

public import FPP3.Braids.BoxOffer
public import FPP3.Braids.BandInfo
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Earlier selectors and active crossings seen from a later box
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}


theorem band_before_box (hb : b ≤ t) (r : ℚ) (E : Set BraidSpace) :
    bandInfo a b ≤ exteriorInfo t ((t:ℝ)+(r:ℝ)) E := by
  rw [← Rat.cast_add]
  have hd : Disjoint (Ioo (t:ℝ) (↑(t+r):ℝ)) (Ioo (a:ℝ) b) := by
    refine Set.disjoint_left.mpr fun x hx hx' => ?_
    have he : (b:ℝ) ≤ t := by exact_mod_cast hb
    exact hx.1.not_ge (hx'.2.le.trans he)
  exact (restInfo_restriction hd).comap_le.trans le_sup_left

theorem boxCrossing_band (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (t : ℚ) (z : BraidSpace) (H : ℝ) :
    MeasurableSet[bandInfo t (t+r)] (boxCrossing hr W Q t z H) := by
  obtain ⟨hm,he,_⟩ := boxCrossing_event hr hW hQ t z H le_rfl
  exact ⟨_,spatialActionInfo_le _ _ hm,by rw [Rat.cast_add]; exact he⟩

theorem boxCrossing_history (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (H : ℝ) (h : t+r ≤ s ∨ W+D ≤ dist z y) :
    MeasurableSet[exteriorInfo s ((s:ℝ)+(r:ℝ)) (ball y D)ᶜ] (boxCrossing hr W Q t z H) := by
  rcases h with hh|hh
  · exact band_before_box hh r _ _ (boxCrossing_band hr hW hQ t z H)
  have he : closedBall z (1*W) ⊆ (ball y D)ᶜ := by
    intro x hx hx'
    rw [mem_closedBall,one_mul] at hx
    rw [mem_ball] at hx'
    exact (hh.trans (dist_triangle_left z y x)).not_gt (add_lt_add_of_le_of_lt hx hx')
  have hm := (boxCrossing_event hr hW hQ t z H le_rfl).1
  exact (le_sup_right : spatialActionInfo (ball y D)ᶜ ≤ exteriorInfo s ((s:ℝ)+(r:ℝ))
    (ball y D)ᶜ) _ (spatialActionInfo_mono he _ hm)

end FPP3
