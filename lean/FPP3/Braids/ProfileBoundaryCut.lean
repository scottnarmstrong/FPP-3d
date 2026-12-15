module

public import FPP3.Braids.ProfileCutPrice
public import FPP3.Braids.KineticPotential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Near the boundary the kinetic term absorbs the price gradient
-/

public section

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
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


theorem profileBoundary_towards (σ : Bool) (hs : s ∈ Icc a b) :
    profileBoundary σ a b ∈ Icc a b ∧
      (s = profileBoundary σ a b ∨ Towards σ s (profileBoundary σ a b)) := by
  cases σ
  · exact ⟨right_mem_Icc.mpr (hs.1.trans hs.2),hs.2.eq_or_lt⟩
  exact ⟨left_mem_Icc.mpr (hs.1.trans hs.2),hs.1.eq_or_lt.imp Eq.symm id⟩

theorem Towards.ne (h : Towards σ s l) : s ≠ l := by
  cases σ
  · exact (show s < l from h).ne
  exact (show l < s from h).ne'

theorem DirectedProfile.boundary_price (h : DirectedProfile X σ a b f V M)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hM : 1 ≤ M)
    (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b)
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (hH : 1 ≤ H) (hx : ‖x‖ ≤ H)
    (hu : 0 < u) (hR : M * pathScale H (max B (3*u)) ≤ R)
    (hd : arcDuration s (profileBoundary σ a b) ≤ 3*u) :
    |f s x - f (profileBoundary σ a b) x| ≤
      localErrorBound L (B+3*u) R * shellTime (3*u) + 3*u*V^2/2 := by
  have hr := profile_radius hM hB hH hR
  obtain ⟨hl,he⟩ := profileBoundary_towards σ hs
  rcases he with he | he
  · rw [he,sub_self,abs_zero]
    have hp := localErrorBound_nonneg hL (by linarith only [hB,hu] : 0 ≤ B+3*u)
      (zero_le_one.trans (hH.trans hr))
    have hq := shellTime_nonneg (by positivity : 0 ≤ 3*u)
    positivity
  obtain ⟨y,hy,hy'⟩ := h.2.2 _ hs _ hl he H B hH hB hs' x hx
  have hy₀ := hy.trans (profile_radius_cut hM hB hR hd)
  have hc' {z : BraidSpace} (hz : ‖z‖ ≤ R) := hc.short_arc hL ha hb hs hl hB hs' hu hd (hH.trans hr) (hx.trans hr) hz
  have h₁ := (abs_le.mp (hc' hy₀)).1
  have h₂ := (abs_le.mp (hc' (hx.trans hr))).2
  have hf := h.2.1 _ hs _ hl he x x
  have ht := (abs_le.mp (h.1 x y)).2
  have hk := kinetic_potential (arcDuration_pos he.ne) x y V
  have ho := mul_le_mul_of_nonneg_right hd (sq_nonneg V)
  unfold arcError at h₁ h₂
  rw [show kinetic (arcDuration s (profileBoundary σ a b)) x x = 0 by simp [kinetic]] at h₂
  exact abs_le.mpr ⟨by linarith only [hy',ht,hk,h₁,ho],
    by linarith only [h₂,hf,mul_nonneg hu.le (sq_nonneg V)]⟩

theorem DirectedProfile.boundary_diff (h : DirectedProfile X σ a b f V M)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hM : 1 ≤ M)
    (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b) (ht : t ∈ Icc a b)
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (ht' : |(t:ℝ)| ≤ B)
    (hH : 1 ≤ H) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H)
    (hu : 0 < u) (hR : M * pathScale H (max B (3*u)) ≤ R)
    (hd : arcDuration s (profileBoundary σ a b) ≤ 3*u)
    (hd' : arcDuration t (profileBoundary σ a b) ≤ 3*u) :
    f s x - f t y ≤ V * dist x y + 3*u*V^2 +
      2 * (localErrorBound L (B+3*u) R * shellTime (3*u)) := by
  have h₁ := (abs_le.mp (h.boundary_price hc hL hM ha hb hs hB hs' hH hx hu hR hd)).2
  have h₂ := (abs_le.mp (h.boundary_price hc hL hM ha hb ht hB ht' hH hy hu hR hd')).1
  have h₃ := (abs_le.mp (h.1 x y)).2
  linarith only [h₁,h₂,h₃]

end FPP3
