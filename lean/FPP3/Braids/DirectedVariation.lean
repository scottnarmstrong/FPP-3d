module

public import FPP3.Braids.ProfileBoundaryCut
public import FPP3.Braids.KineticVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic modulus and oscillation estimate at an arbitrary cut distance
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
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


noncomputable def profileVariation (L V B R u δ : ℝ) :=
  max (V*δ + 3*u*V^2) (min (2*R^2/u) (kineticSlope R u*δ)) +
    2 * (localErrorBound L (B+3*u) R * shellTime (3*u))

theorem DirectedProfile.diff (h : DirectedProfile X σ a b f V M)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hM : 1 ≤ M)
    (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b) (ht : t ∈ Icc a b)
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (ht' : |(t:ℝ)| ≤ B)
    (hH : 1 ≤ H) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H)
    (hu : 0 < u) (hR : M * pathScale H (max B (3*u)) ≤ R)
    (hV : 0 ≤ V) (he : arcDuration s t ≤ u)
    (hd : arcDuration s t ≤ δ) (hd' : dist x y ≤ δ) :
    f s x - f t y ≤ profileVariation L V B R u δ := by
  unfold profileVariation
  rcases profile_cut_toward hs ht hu he σ with ⟨hl,hr⟩ | ⟨m,hm,hl,hr,h₁,h₂⟩
  · have hh := h.boundary_diff hc hL hM ha hb hs ht hB hs' ht' hH hx hy hu hR hl hr
    exact hh.trans (add_le_add ((add_le_add (mul_le_mul_of_nonneg_left hd' hV)
      le_rfl).trans (le_max_left _ _)) le_rfl)
  obtain ⟨z,hz,hz'⟩ := h.cut hc hL hM ha hb hs ht hB hs' ht' hH hx hy hu hR hm hl hr
    h₁.2 h₂.2
  have hh := profile_radius hM hB hH hR
  have h₃ := kinetic_window hu h₁.1 (hx.trans hh) hz
  have h₄ := kinetic_duration_nonneg t m y z
  have h₅ := (abs_le.mp (kinetic_variation hu h₁.1 h₂.1 (hx.trans hh) (hy.trans hh)
    hz ((arcDuration_variation s t m).trans hd) hd')).2
  exact hz'.trans (add_le_add ((le_min ((sub_le_self _ h₄).trans h₃) h₅).trans
    (le_max_right _ _)) le_rfl)

theorem DirectedProfile.variation (h : DirectedProfile X σ a b f V M)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hM : 1 ≤ M)
    (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b) (ht : t ∈ Icc a b)
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (ht' : |(t:ℝ)| ≤ B)
    (hH : 1 ≤ H) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H)
    (hu : 0 < u) (hR : M * pathScale H (max B (3*u)) ≤ R)
    (hV : 0 ≤ V) (he : arcDuration s t ≤ u)
    (hd : arcDuration s t ≤ δ) (hd' : dist x y ≤ δ) :
    |f s x - f t y| ≤ profileVariation L V B R u δ := by
  have ht₀ := h.diff hc hL hM ha hb hs ht hB hs' ht' hH hx hy hu hR hV he hd hd'
  rw [arcDuration_comm] at hd he
  rw [dist_comm] at hd'
  have hs₀ := h.diff hc hL hM ha hb ht hs hB ht' hs' hH hy hx hu hR hV he hd hd'
  exact abs_le.mpr ⟨by linarith only [hs₀],ht₀⟩

end FPP3
