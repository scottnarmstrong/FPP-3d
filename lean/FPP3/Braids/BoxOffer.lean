module

public import FPP3.Braids.BoxEvents
public import FPP3.Braids.ForcingGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local lowering and independence for a crossing of either strength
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


theorem box_lowering (hν : MomentLimit ν) (hr : 0 < r)
    (hW : 0 < W) (hQ : 0 < Q)
    (hp : 0 < (ν : Measure RationalField).real (boxCrossing hr W Q t z H)) :
    ∃ R, LocalLowering ν (boxCrossing hr W Q t z H) t ((t:ℝ)+(r:ℝ))
      (ball z (2*W))ᶜ R := by
  obtain ⟨δ,hδ,hd⟩ := radius_gap
    (mul_lt_mul_of_pos_right (show (1:ℝ) < 2 by norm_num) hW) z
  obtain ⟨hm,ha,hl⟩ := boxCrossing_event hr hW hQ t z H le_rfl
  exact local_lowering hν.1.2.2.2.1 hν.1.1.2.2.2.2.2.1 hν.1.2.1 hδ hd
    isOpen_ball.isClosed_compl hm ha hl ((measureReal_ne_zero_iff).mp hp.ne')

theorem box_offer (hν : MomentLimit ν) (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (hp : 0 < p₀) (hA : p₀ ≤ (ν : Measure RationalField).real (boxCrossing hr W Q t z H))
    (hB : (ν : Measure RationalField).real (boxFailure hr W Q t z R B) ≤
      q₀ * (ν : Measure RationalField).real (boxCrossing hr W Q t z H))
    (hR : 2 ≤ R) (hD : R*W < D)
    (hu : u ≤ (t:ℝ)) (hv : (t:ℝ)+(r:ℝ) ≤ v) (he : E ⊆ (ball z D)ᶜ) :
    LoweringOffer ν u v E t ((t:ℝ)+(r:ℝ)) (ball z (2*W))ᶜ (ball z D)ᶜ
      (boxCrossing hr W Q t z H) (boxFailure hr W Q t z R B) p₀ q₀ := by
  have hh := (mul_le_mul_of_nonneg_right hR hW.le).trans hD.le
  exact ⟨hA,hB,box_lowering hν hr hW hQ (hp.trans_le hA),
    ⟨_,MeasurableSpace.measurableSet_generateFrom
      (boxCrossing_event hr hW hQ t z H (by linarith only [hR] : 1 ≤ R)),
      boxFailure_interior hr hW hQ t z R B,radius_gap hD z⟩,
    isOpen_ball.isClosed_compl,exteriorInfo_mono hu hv he,
    exteriorInfo_mono le_rfl le_rfl (compl_subset_compl.mpr (ball_subset_ball hh))⟩

end FPP3
