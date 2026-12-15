module

public import FPP3.Braids.BoxSequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The crossing and the lower price guarantee in original units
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
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}


theorem boxCrossing_witness (hX : RegularField X) (hr : 0 < r)
    (hW : 0 < W) (hQ : 0 < Q) (he : W^2 = (r:ℝ)*Q)
    (h : X ∈ boxCrossing hr W Q t z H) :
    ∃ w, w t = z ∧ w (t+r) = z ∧ (∀ l ∈ Icc t (t+r), dist (w l) z ≤ W) ∧
      ActionLe X w (Icc t (t+r)) t (t+r) (-H*Q) := by
  obtain ⟨w,hw,hv,hm,ha⟩ :=
    (confinedCrossing_iff (boxField_regular hX hr hW hQ he t z).2.1 zero_le_one).mp h
  have hh := (boxField_action hr hQ t z zero_le_one).mp ha
  have ht : worldTime r t 0 = t := by simp [worldTime]
  have hu : worldTime r t 1 = t+r := by simp [worldTime,add_comm]
  rw [ht,hu] at hh
  refine ⟨_,?_,?_,?_,hh⟩
  · have hc := worldTrack_at hr W t z w 0
    rw [ht,hw,worldPoint,smul_zero,zero_add] at hc
    exact hc
  · have hc := worldTrack_at hr W t z w 1
    rw [hu,hv,worldPoint,smul_zero,zero_add] at hc
    exact hc
  intro l hl
  have hq : l ∈ Icc (worldTime r t 0) (worldTime r t 1) := by rwa [ht,hu]
  have hc := (localTime_strict hr t).monotone.mapsTo_Icc hq
  rw [localTime_world hr,localTime_world hr] at hc
  have hg := hm _ hc
  rw [mem_closedBall,dist_zero_right] at hg
  rw [worldTrack,worldPoint_distance hW]
  exact (mul_le_mul_of_nonneg_right hg hW.le).trans_eq (one_mul _)

theorem boxFailure_lower (hX : RegularField X) (hr : 0 < r)
    (hW : 0 < W) (hQ : 0 < Q) (he : W^2 = (r:ℝ)*Q)
    (h : X ∉ boxFailure hr W Q t z R B)
    (ha : t ≤ a) (hab : a < b) (hb : b ≤ t+r)
    (hw : ∀ l ∈ Icc a b, dist (w l) z ≤ R*W)
    (hc : ActionLe X w (Icc a b) a b C) : -B * Q < C := by
  have ho := boxField_regular hX hr hW hQ he t z
  let i := rationalStep _ _ (localTime_strict hr t hab)
  let v := localTrack W r t z w
  have hi : i ∈ stepsAt 0 := by
    refine ⟨div_nonneg (sub_nonneg.mpr ha) hr.le,?_⟩
    change (b-t)/r ≤ 0+1
    rw [div_le_iff₀ hr]
    linarith only [hb]
  have hl {l : ℚ} (hl : l ∈ Icc i.val.1 i.val.2) : worldTime r t l ∈ Icc a b := by
    change l ∈ Icc (localTime r t a) (localTime r t b) at hl
    have hu := (worldTime_strict hr t).monotone.mapsTo_Icc hl
    rwa [worldTime_local hr,worldTime_local hr] at hu
  have hv : TracksIn i.val.1 i.val.2 R v := by
    intro l hj
    rw [show v l = localPoint W z (w (worldTime r t l)) from rfl,localPoint_norm hW]
    exact (div_le_iff₀ hW).mpr (hw _ (hl hj))
  have hk : ActionLe (boxField hr W Q t z X) v
      (Icc i.val.1 i.val.2) i.val.1 i.val.2 (C/Q) := by
    apply (boxField_action hr hQ t z i.property.le).mpr
    simp only [i,rationalStep,v,worldTrack_local hr hW,worldTime_local hr,div_mul_cancel₀ _ hQ.ne']
    exact hc
  have hh := fast_lower ho.2.1 h hi hv hk
  unfold correctedBudget at hh
  have hk' := kinetic_nonneg (stepSize_pos i) (v i.val.1) (v i.val.2)
  exact (lt_div_iff₀ hQ).mp (by linarith only [hh,hk'])

end FPP3
