module

public import FPP3.Braids.RationalModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform spatial continuity of corrections, including across very short times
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

def SpatialErrorModulus (X : RationalField) (a b : ℚ) (B η ε : ℝ) : Prop :=
  ∀ d e : ℚ, a ≤ d → d < e → e ≤ b →
    ∀ x y p q, ‖x‖ ≤ B → ‖y‖ ≤ B → ‖p‖ ≤ B → ‖q‖ ≤ B →
    dist x p ≤ η → dist y q ≤ η →
    |rationalError X d e p q - rationalError X d e x y| ≤ ε

theorem kinetic_endpoint_bound (hr : 0 < r) (ht : r ≤ t)
    (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) (hp : ‖p‖ ≤ B) (hq : ‖q‖ ≤ B)
    (hxp : dist x p ≤ η) (hyq : dist y q ≤ η) :
    |kinetic t p q - kinetic t x y| ≤ 2*kineticSlope B r * η := by
  have hh : |t-t| ≤ η := by rw [sub_self,abs_zero]; exact dist_nonneg.trans hxp
  have h₁ := kinetic_variation hr ht ht hx hp hq hh hxp
  have h₂ := kinetic_variation hr ht ht hy hq hx hh hyq
  rw [kinetic_comm _ y _,kinetic_comm _ q _] at h₂
  rw [abs_sub_comm]
  exact (abs_sub_le _ (kinetic t x q) _).trans (by linarith only [h₁,h₂])

theorem spatial_error_modulus (hX : GlobalEnvelope X) (hc : RationalComposes X)
    (hs : SmallCorrection X a b) (hB : 0 ≤ B) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ SpatialErrorModulus X a b B η ε := by
  obtain ⟨r,hr,h₁⟩ := hs B (ε/2) (half_pos hε)
  obtain ⟨η,hη,h₂⟩ := rational_modulus hX hc hs B hr (half_pos hε)
  let K := 2*kineticSlope B r
  have hK : 0 ≤ K := mul_nonneg (by norm_num) (kineticSlope_nonneg hB hr)
  let δ := min η (ε/2/(K+1))
  have hδ : 0 < δ := by unfold δ; positivity
  have h₃ : K*δ ≤ ε/2 := by
    have hh := (le_div_iff₀ (by positivity : 0 < K+1)).mp
      (show δ ≤ ε/2/(K+1) from min_le_right _ _)
    linarith only [hh,hδ]
  refine ⟨δ,hδ,?_⟩
  intro d e hd hde he x y p q hx hy hp hq hxp hyq
  rcases le_total ((e:ℝ)-(d:ℝ)) r with ht | ht
  · have hh := abs_le.mp (h₁ d e hd hde he ht _ _ hx hy)
    have hk := abs_le.mp (h₁ d e hd hde he ht _ _ hp hq)
    rw [abs_le]
    constructor <;> linarith only [hh.1,hh.2,hk.1,hk.2]
  have hh := abs_le.mp (h₂ d e d e hd he ht hd he ht _ _ _ _ hx hy hp hq
    (by simpa only [sub_self,abs_zero] using hη.le)
    (by simpa only [sub_self,abs_zero] using hη.le)
    (hxp.trans (min_le_left _ _)) (hyq.trans (min_le_left _ _)))
  have hk := abs_le.mp ((kinetic_endpoint_bound hr ht hx hy hp hq hxp hyq).trans h₃)
  rw [rationalError,rationalError,abs_le]
  constructor <;> linarith only [hh.1,hh.2,hk.1,hk.2]

end FPP3
