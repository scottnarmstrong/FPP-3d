module

public import FPP3.Braids.ProfileShortArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One-sided price comparisons along a bounded common cut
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


theorem profile_radius (hM : 1 ≤ M) (hB : 1 ≤ B) (hH : 1 ≤ H)
    (hR : M * pathScale H (max B (3*u)) ≤ R) : H ≤ R := by
  have hp := (zero_le_one.trans hB).trans (le_max_left B (3*u))
  exact ((pathScale_base H hp).trans (le_mul_of_one_le_left
    (zero_le_one.trans (pathScale_one hH hp)) hM)).trans hR

theorem profile_radius_cut (hM : 1 ≤ M) (hB : 1 ≤ B)
    (hR : M * pathScale H (max B (3*u)) ≤ R) (ht : arcDuration s t ≤ 3*u) :
    M * arcScale H B s t ≤ R := by
  have hp := (zero_le_one.trans hB).trans (le_max_left B (arcDuration s t))
  exact (mul_le_mul_of_nonneg_left (pathScale_mono H hp (max_le_max le_rfl ht))
    (zero_le_one.trans hM)).trans hR

theorem DirectedProfile.cut (h : DirectedProfile X σ a b f V M)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hM : 1 ≤ M)
    (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b) (ht : t ∈ Icc a b)
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (ht' : |(t:ℝ)| ≤ B)
    (hH : 1 ≤ H) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H)
    (hu : 0 < u) (hR : M * pathScale H (max B (3*u)) ≤ R)
    (hl : l ∈ Icc a b) (hs₀ : Towards σ s l) (ht₀ : Towards σ t l)
    (hd : arcDuration s l ≤ 3*u) (hd' : arcDuration t l ≤ 3*u) :
    ∃ z : BraidSpace, ‖z‖ ≤ R ∧ f s x - f t y ≤
      kinetic (arcDuration s l) x z - kinetic (arcDuration t l) y z +
      2 * (localErrorBound L (B+3*u) R * shellTime (3*u)) := by
  obtain ⟨z,hz,he⟩ := h.2.2 _ ht _ hl ht₀ H B hH hB ht' y hy
  have hr := profile_radius hM hB hH hR
  have hz' := hz.trans (profile_radius_cut hM hB hR hd')
  have hf := h.2.1 _ hs _ hl hs₀ x z
  have h₁ := (abs_le.mp (hc.short_arc hL ha hb hs hl hB hs' hu hd (hH.trans hr)
    (hx.trans hr) hz')).2
  have h₂ := (abs_le.mp (hc.short_arc hL ha hb ht hl hB ht' hu hd' (hH.trans hr)
    (hy.trans hr) hz')).1
  unfold arcError at h₁ h₂
  exact ⟨z,hz',by linarith only [hf,he,h₁,h₂]⟩

end FPP3
