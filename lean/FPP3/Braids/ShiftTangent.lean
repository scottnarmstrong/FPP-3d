module

public import FPP3.Braids.PriceSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tangent inequalities for a common path perturbation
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
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}


noncomputable def tiltedPrice (a u b : ℚ) (q₁ q₂ : BraidSpace)
    (w₀ : RationalTrajectory) (G : RationalTrajectory → ℝ)
    (w : RationalTrajectory) (θ : ℝ) : ℝ :=
  G (w+θ • w₀) + cutVariation a u b q₁ q₂ w θ

def ShiftTangent (a u b : ℚ) (q₁ q₂ : BraidSpace) (w₀ : RationalTrajectory)
    (G L₀ : RationalTrajectory → ℝ) (Λ : ℝ) : Prop :=
  ∀ (w : RationalTrajectory) (θ φ : ℝ),
    tiltedPrice a u b q₁ q₂ w₀ G w φ ≤ tiltedPrice a u b q₁ q₂ w₀ G w θ +
      (φ-θ)*L₀ (w+θ • w₀) + Λ*(φ-θ)^2/2

theorem shift_tracks (hw : TracksIn a b B (w+θ • w₀))
    (h₀ : TracksIn a b H w₀) (hD : B+d₀*H ≤ D)
    (hθ : θ ∈ Icc 0 d₀) (hφ : φ ∈ Icc 0 d₀) :
    TracksIn a b D (w+φ • w₀) := by
  have hh : |φ-θ| ≤ d₀ := abs_le.mpr ⟨by linarith [hφ.1,hθ.2],by linarith [hφ.2,hθ.1]⟩
  have he : w+φ • w₀ = w+θ • w₀+(φ-θ) • w₀ := by
    rw [sub_smul]
    abel
  rw [he]
  intro l hl
  rw [Pi.add_apply,Pi.smul_apply]
  refine (norm_add_le _ _).trans ((add_le_add (hw l hl) ?_).trans hD)
  rw [norm_smul,Real.norm_eq_abs]
  exact mul_le_mul hh (h₀ l hl) (norm_nonneg _) (hθ.1.trans hθ.2)

theorem shifted_competitor (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (h : CutAction (velocityShift a u b p₁ q₁ p₂ q₂ θ V) a u b (w+θ • w₀) H)
    (φ : ℝ) :
    CutAction (velocityShift a u b p₁ q₁ p₂ q₂ φ V) a u b (w+φ • w₀)
      (H-cutVariation a u b q₁ q₂ w θ+cutVariation a u b q₁ q₂ w φ) := by
  rw [cutAction_shift ha hb h₁ h₂,add_sub_cancel_right]
  exact (cutAction_shift ha hb h₁ h₂ _ _ _ _).mp h

theorem tangent_slope {c d c' d' x y : ℝ}
    (hc : c ≤ d+τ₀) (hd : d' ≤ c'+τ₀)
    (he : c' ≤ c+(φ-θ)*x+Λ*(φ-θ)^2/2)
    (hf : d ≤ d'+(θ-φ)*y+Λ*(θ-φ)^2/2) :
    (φ-θ)*((y-Λ*φ)-(x-Λ*θ)) ≤ 2*τ₀ := by
  linarith

end FPP3
