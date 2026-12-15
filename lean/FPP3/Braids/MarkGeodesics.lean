module

public import FPP3.Braids.GeodesicRadiusBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geodesics across the renewal stay in a fixed multiple of its width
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


theorem GeodesicsIn.world (h : GeodesicsIn (localField ν hr t z X)
    (localTime r t a) (localTime r t b) 0 R (closedBall 0 M))
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r) :
    GeodesicsIn X a b z (R*localWidth ν r) (closedBall z (M*localWidth ν r)) := by
  intro l m w hw i hi
  have hh : InteriorSegment X (worldTime r t (localTime r t a)) (worldTime r t (localTime r t b))
      z (R*localWidth ν r) l m w (rationalCost X l m (w l) (w m)) := by
    rwa [worldTime_local hr,worldTime_local hr]
  have hu := hh.localize hr hW hQ
  have he := h _ _ _ (by
    rw [localTrack_cost hr hW,worldTime_local hr,worldTime_local hr]
    exact hu) _ (localTime_mem hr t hi)
  rwa [mem_closedBall,dist_zero_right,localTrack_at hr,localPoint_norm hW,div_le_iff₀ hW] at he

theorem GeodesicsIn.shift (h : GeodesicsIn X a b z R (closedBall z M))
    (hB : dist x z+B ≤ R) (hK : dist x z+M ≤ K) :
    GeodesicsIn X a b x B (closedBall x K) := by
  rintro s t w ⟨hl,hh,hu,hx,hy,hw⟩ l hi
  have he := h s t w ⟨hl,hh,hu,by linarith only [hx,hB,dist_triangle (w s) x z],
    by linarith only [hy,hB,dist_triangle (w t) x z],hw⟩ l hi
  rw [mem_closedBall] at he ⊢
  linarith only [he,hK,dist_triangle (w l) z x,dist_comm x z]

noncomputable def markRadius (L M : ℝ) :=
  geodesicRadius (L*(13:ℝ)^((58:ℝ)/100)) (3*M^3) 26 + 1

theorem LocalCorrection.mark_geodesics (h : LocalCorrection (localField ν hr t z X) r L₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hH : 2 ≤ H) (hM : H ≤ M) :
    let W := localWidth ν r
    let y := markCenter r W t z
    GeodesicsIn X (markStart r y) (markStop r y) (centerPosition W y)
      (2*H^3*W) (closedBall (centerPosition W y) (markRadius L₀ M*W)) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hh := mark_horizon hr ht z (localWidth ν r)
  have hc : 0 ≤ H := by linarith only [hH]
  have hM' := hc.trans hM
  have hu := (h.linear hL hh).geodesics (by positivity) (show 0 ≤ 3*M^3 by positivity)
    (show (0:ℝ) ≤ 26 by norm_num) (by linarith only [hh.2.2.2.1,hh.2.2.2.2])
  have hd := markCenter_position hW r t z
  dsimp only [markRadius]
  apply (hu.world hW hQ).shift
  · rw [dist_comm]
    have h₁ := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hc hM 3) hW.le
    have h₂ := mul_le_mul_of_nonneg_right (show 1 ≤ H^3 by linarith only [hH,cube_gap hH]) hW.le
    linarith only [h₁,h₂,hd]
  rw [dist_comm,add_mul,one_mul,add_comm]
  exact add_le_add_right hd _

end FPP3
