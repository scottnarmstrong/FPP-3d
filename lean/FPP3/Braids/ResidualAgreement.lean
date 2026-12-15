module

public import FPP3.Braids.TimeMeshCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending a finite family of slope comparisons to the whole interval
-/

public section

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
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


theorem holder_mesh_agreement (hab : a < b) (hN : 0 < N)
    (hT : (b:ℝ)-a ≤ T) (hR : 0 ≤ R) (he : 2*R*√(T/N)+κ ≤ δ)
    (hw : TrackHolder a b R w) (hz : TrackHolder a b R w')
    (hh : ∀ i : Fin (N+1), dist (w (timeNet a b N i)) (w' (timeNet a b N i)) ≤ κ)
    (hl : l ∈ Icc a b) :
    dist (w l) (w' l) ≤ δ := by
  obtain ⟨i,hi⟩ := timeNet_cover hab hN hl
  have hm := timeNet_mem hab hN i
  have hk := hi.trans (div_le_div_of_nonneg_right hT (Nat.cast_nonneg _))
  have hs := mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hk) hR
  have h₁ := (hw l hl _ hm).trans hs
  have h₂ := (hz l hl _ hm).trans hs
  have hp := dist_triangle (w l) (w (timeNet a b N i)) (w' l)
  have hq := dist_triangle (w (timeNet a b N i)) (w' (timeNet a b N i)) (w' l)
  rw [dist_comm (w' (timeNet a b N i))] at hq
  linarith only [h₁,h₂,hh i,he,hp,hq]

theorem residual_agreement (hab : a < b) (hs : 0 < s) (hL : s ≤ (b:ℝ)-a)
    (hT : (b:ℝ)-a ≤ T) (hB : 0 ≤ B) (hR : 0 ≤ R) (hN : 0 < N)
    (he : 2*(R+(2*B/s)*√T)*√(T/N) ≤ δ/2)
    (hX : X ∉ residualSpread a b G₀ B D τ₀ (δ/2) (timeNet a b N))
    (hw : NearPrice X a b (endpointPrice a b G₀) B D τ₀ w)
    (hz : NearPrice X a b (endpointPrice a b G₀) B D τ₀ w')
    (hm : TrackHolder a b R w) (hm' : TrackHolder a b R w') :
    AffineClose a b δ w w' := by
  intro ε hε
  let x := w a-w' a
  let y := w b-w' b
  refine ⟨x-(a:ℝ) • affineSpeed a b x y,affineSpeed a b x y,?_⟩
  intro l hl
  have h := holder_mesh_agreement hab hN hT (show 0 ≤ R+(2*B/s)*√T by positivity)
    (show 2*(R+(2*B/s)*√T)*√(T/N)+δ/2 ≤ δ by linarith)
    (residual_holder hab hs hL hT hw.1 hm) (residual_holder hab hs hL hT hz.1 hm')
    (residual_mesh_agreement hX hw hz) hl
  rw [dist_eq_norm,residual_affine_difference] at h
  exact h.trans hε.le

end FPP3
