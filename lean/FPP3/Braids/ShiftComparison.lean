module

public import FPP3.Braids.ShiftTangent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing near minimizers at two perturbation parameters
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


def ShiftSlope (a u b : ℚ) (p₁ q₁ p₂ q₂ : BraidSpace) (G L₀ : RationalTrajectory → ℝ)
    (B D τ₀ Λ : ℝ) (V : RationalField × RationalField) (θ v : ℝ) : Prop :=
  ∃ w, CutWinner (velocityShift a u b p₁ q₁ p₂ q₂ θ V) a u b G B D τ₀ w ∧
    v = L₀ w - Λ*θ

theorem shiftSlope_spread (h : velocityShift a u b p₁ q₁ p₂ q₂ θ V ∈
    cutSpread a u b G L₀ B D τ₀ κ) (Λ : ℝ) :
    SlopeSpread (ShiftSlope a u b p₁ q₁ p₂ q₂ G L₀ B D τ₀ Λ V θ) κ := by
  obtain ⟨w,z,hw,hz,hk⟩ := cutSpread_winners h
  exact ⟨_,_,⟨w,hw,rfl⟩,⟨z,hz,rfl⟩,by linarith⟩

theorem shiftSlope_bound (h : ShiftSlope a u b p₁ q₁ p₂ q₂ G L₀ B D τ₀ Λ V θ v)
    (hθ : θ ∈ Icc 0 d₀) (hL : ∀ w, TracksIn a b B w → |L₀ w| ≤ R) :
    |v| ≤ R+|Λ| * d₀ := by
  obtain ⟨w,hw,rfl⟩ := h
  refine (abs_sub _ _).trans (add_le_add (hL _ hw.2.1) ?_)
  rw [abs_mul,abs_of_nonneg hθ.1]
  exact mul_le_mul_of_nonneg_left hθ.2 (abs_nonneg _)

theorem shiftSlope_comparison (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (hw₀ : RegularTrack a b w₀) (h₀ : TracksIn a b H w₀) (hD : B+d₀*H ≤ D)
    (ht : ShiftTangent a u b q₁ q₂ w₀ G L₀ Λ)
    (hθ : θ ∈ Icc 0 d₀) (hφ : φ ∈ Icc 0 d₀)
    (hw : ShiftSlope a u b p₁ q₁ p₂ q₂ G L₀ B D τ₀ Λ V θ v)
    (hz : ShiftSlope a u b p₁ q₁ p₂ q₂ G L₀ B D τ₀ Λ V φ s) :
    (φ-θ)*(s-v) ≤ 2*τ₀ := by
  obtain ⟨w,⟨hw,hb₁,c,hc,hc'⟩,rfl⟩ := hw
  obtain ⟨z,⟨hz,hb₂,d,hd,hd'⟩,rfl⟩ := hz
  let x := w-θ • w₀
  let y := z-φ • w₀
  have hx : x+θ • w₀ = w := sub_add_cancel _ _
  have hy : y+φ • w₀ = z := sub_add_cancel _ _
  rw [← hx] at hc hb₁ hc' ⊢
  rw [← hy] at hd hb₂ hd' ⊢
  have he := hc' _ ((hz.sub (hw₀.smul φ)).add (hw₀.smul θ))
    (shift_tracks hb₂ h₀ hD hφ hθ) _ (shifted_competitor ha hb h₁ h₂ hd θ)
  have hf := hd' _ ((hw.sub (hw₀.smul θ)).add (hw₀.smul φ))
    (shift_tracks hb₁ h₀ hD hθ hφ) _ (shifted_competitor ha hb h₁ h₂ hc φ)
  let C := c-cutVariation a u b q₁ q₂ x θ
  let D' := d-cutVariation a u b q₁ q₂ y φ
  let T := tiltedPrice a u b q₁ q₂ w₀ G
  refine tangent_slope (c := C+T x θ) (c' := C+T x φ)
    (d := D'+T y θ) (d' := D'+T y φ) ?_ ?_ ?_ ?_
  · unfold C D' T tiltedPrice
    linarith only [he]
  · unfold C D' T tiltedPrice
    linarith only [hf]
  · unfold T
    linarith only [ht x θ φ]
  unfold T
  linarith only [ht y φ θ]

end FPP3
