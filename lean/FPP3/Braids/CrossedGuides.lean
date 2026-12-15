module

public import FPP3.Braids.TurningPair
public import FPP3.Braids.GuideCorner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separated connections in the transverse plane
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z x' y' : BraidSpace}
    {W Q η L₀ D₄ J σ : ℝ} {Φ : Bool → ℚ → BraidSpace} {x₀ y₀ z₀ : Bool → BraidSpace}


theorem guides_between (hab : a < b) (hR : 0 ≤ R)
    (hx : ∀ p, dist (x₀ p) z ≤ R) (hy : ∀ p, dist (y₀ p) z ≤ R)
    (h₁ : 4*J ≤ dist (x₀ true) (x₀ false))
    (h₂ : 4*J ≤ dist (y₀ true) (y₀ false))
    (hD : 2*R+J ≤ D) (hL : 6*R/((b:ℝ)-a) ≤ L₀) :
    ∃ Φ, TubeGuides Φ a b z D J L₀ ∧ (fun p => Φ p a) = x₀ ∧ (fun p => Φ p b) = y₀ := by
  obtain ⟨z₀,hz,h₃,hi,hj⟩ := turning_pair z hx h₁ y₀
  let d := (b:ℝ)-a
  let τ : ℚ → ℝ := fun s => ((s:ℝ)-a)/d
  let Φ := fun p s => guideCorner (x₀ p) (z₀ p) (y₀ p) (τ s)
  have hd : 0 < d := sub_pos.mpr (by exact_mod_cast hab)
  have hu (s : ℚ) (hs : s ∈ Icc a b) : 0 ≤ τ s ∧ τ s ≤ 1 :=
    ⟨div_nonneg (sub_nonneg.mpr (by exact_mod_cast hs.1)) hd.le,
      (div_le_one hd).mpr (sub_le_sub (by exact_mod_cast hs.2) le_rfl)⟩
  have he (s : ℚ) (hs : s ∈ Icc a b) : 2*J ≤ dist (Φ true s) (Φ false s) := by
    refine le_trans ?_ (guideCorner_separation h₁ h₃ h₂ hi hj (hu s hs).1 (hu s hs).2)
    linarith
  refine ⟨Φ,⟨?_,?_,?_⟩,?_,?_⟩
  · intro p t ht
    have hu' := hu t ht
    have h₀ : R ≤ 2*R := by linarith only [hR]
    exact (add_le_add (guideCorner_range ((hx p).trans h₀) (hz p) ((hy p).trans h₀)
      hu'.1 hu'.2) le_rfl).trans hD
  · intro p q hpq s hs
    cases p <;> cases q
    · contradiction
    · rw [dist_comm]; exact he _ hs
    · exact he _ hs
    contradiction
  · intro p s t _ hst _
    have hs : (s:ℝ) ≤ t := by exact_mod_cast hst
    have hv : τ s ≤ τ t := div_le_div_of_nonneg_right (sub_le_sub hs le_rfl) hd.le
    have hl : dist (x₀ p) (z₀ p) ≤ 3*R := by
      linarith only [dist_triangle_right (x₀ p) (z₀ p) z,hx p,hz p]
    have hr : dist (z₀ p) (y₀ p) ≤ 3*R := by
      linarith only [dist_triangle_right (z₀ p) (y₀ p) z,hz p,hy p]
    refine (guideCorner_speed hl hr hv).trans ?_
    refine le_trans ?_ (mul_le_mul_of_nonneg_right hL (sub_nonneg.mpr hs))
    dsimp only [τ,d]
    exact le_of_eq (by ring)
  · funext p
    have ha : τ a = 0 := by simp [τ]
    simp only [Φ,ha,guideCorner_zero]
  funext p
  have hb : τ b = 1 := div_self hd.ne'
  simp only [Φ,hb,guideCorner_one]

end FPP3
