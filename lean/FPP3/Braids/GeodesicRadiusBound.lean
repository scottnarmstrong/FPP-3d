module

public import FPP3.Braids.CylinderTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A radius bound for geodesics on arbitrarily short intervals
-/

@[expose] public section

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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}


noncomputable def geodesicRadius (K R T : ℝ) :=
  (5*K+3)*R + 2*K + T*(K+1)^2

theorem geodesicRadius_le (hK : 0 ≤ K) (hR : 0 ≤ R) (hT : 0 ≤ T) :
    R ≤ geodesicRadius K R T := by
  unfold geodesicRadius
  nlinarith only [hR,hK,mul_nonneg hK hR,mul_nonneg hT (sq_nonneg (K+1))]

theorem LinearEnvelope.geodesic_radius (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (ht : (b:ℝ)-a ≤ T) (hal : a < l) (hlb : l < b)
    (ha : ‖w a‖ ≤ R) (hb : ‖w b‖ ≤ R)
    (hw : ActionLe X w (Icc a b) a b (rationalCost X a b (w a) (w b))) :
    ‖w l‖ ≤ geodesicRadius K R T := by
  have hs : 0 < (l:ℝ)-a := sub_pos.mpr (by exact_mod_cast hal)
  have hu : 0 < (b:ℝ)-l := sub_pos.mpr (by exact_mod_cast hlb)
  have hp : (l:ℝ)-a ≤ T := by linarith only [hu,ht]
  have hh := kinetic_intermediate hs hu (show 0 ≤ K+1 by positivity) (w a) (w b) (w l)
  rw [show (l:ℝ)-a+((b:ℝ)-l)=(b:ℝ)-a by ring] at hh
  have hl := (abs_le.mp (h a l le_rfl hal hlb.le (w a) (w l))).1
  have hr := (abs_le.mp (h l b hal.le hlb le_rfl (w l) (w b))).1
  have h₀ := (abs_le.mp (h a b le_rfl (hal.trans hlb) le_rfl (w a) (w b))).2
  rw [rationalError,rationalCost_apply _ hal] at hl
  rw [rationalError,rationalCost_apply _ hlb] at hr
  rw [rationalError] at h₀
  unfold geodesicRadius
  linarith only [action_midpoint hw hal hlb,hh,hl,hr,h₀,ha,hb,hK,
    mul_le_mul_of_nonneg_left ha hK,mul_le_mul_of_nonneg_left hb hK,
    mul_le_mul_of_nonneg_right hp (sq_nonneg (K+1))]

theorem LinearEnvelope.geodesics (h : LinearEnvelope X a b K) (hK : 0 ≤ K)
    (hR : 0 ≤ R) (hT : 0 ≤ T) (ht : (b:ℝ)-a ≤ T) :
    GeodesicsIn X a b 0 R (closedBall 0 (geodesicRadius K R T)) := by
  rintro s t w ⟨hl,_,hu,hx,hy,hw⟩ l ⟨hs,he⟩
  rw [dist_zero_right] at hx hy
  rw [mem_closedBall,dist_zero_right]
  rcases hs.eq_or_lt with rfl|hs
  · exact hx.trans (geodesicRadius_le hK hR hT)
  rcases he.eq_or_lt with rfl|he
  · exact hy.trans (geodesicRadius_le hK hR hT)
  exact (h.restrict hl hu).geodesic_radius hK ((sub_le_sub (by exact_mod_cast hu)
    (by exact_mod_cast hl)).trans ht) hs he hx hy hw

end FPP3
