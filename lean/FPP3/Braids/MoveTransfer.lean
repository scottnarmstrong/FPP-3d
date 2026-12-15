module

public import FPP3.Braids.LoweredBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two-sided transfer under a successful change at a mark
-/

public section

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
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


theorem ControlledMove.lowered (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hH : 8 ≤ H) (hM : H ≤ M)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hε : ε ≤ 1) (hζ : ζ ≤ 1) (he : markError L₀ H ≤ H) :
    let W := localWidth ν r
    let Q := localGauge ν r
    let y := markCenter r W t z
    LoweredBand Y Z₀ (innerStart r y) (innerStop r y) (centerPosition W y)
      (H/2*W) (replacementBall ν r L₀ M y) (markError L₀ H*Q)
      ((1+ζ)*H*Q) ((1-ε)*H*Q) (H*Q) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hH' : 2 ≤ H := by linarith only [hH]
  have hu := h.2.2.markErrorControl hν hr' hL ht hH'
  obtain ⟨hl,hr₀⟩ := mark_crossing_interval hr hy
  have hg := (h.2.2.mark_geodesics hν hr' hL ht hH' hM).mono hl hr₀
    (mul_le_mul_of_nonneg_right (show H/2 ≤ 2*H^3 by linarith only [hH,cube_gap hH']) hW.le)
    (Subset.refl _)
  exact ⟨h.1.1,h.1.2.1,h.1.inner hW (by linarith only [hH]),hg,hu.inner hr hW hH' hy,
    h.1.layer hν hr' hH hε hζ hy he hu,h.1.2.2.2.2.1.1,h.1.crossing hQ⟩

theorem RenewedBand.compare (h : RenewedBand X Y a b U C)
    (hl : LoweredBand Y Z₀ d' e' z R U V F J P₀)
    (ha : a ≤ d') (hb : e' ≤ b) (hF : 0 ≤ F+V) (hM : F+V+C ≤ M) :
    PassageTransfer X Z₀ a b U M ∧ PassageTransfer Z₀ X a b U M := by
  have he := hl.forward.mono ha hb (Subset.refl _) le_rfl
  have hu := (hl.backward hF).mono ha hb (Subset.refl _) le_rfl
  exact ⟨(h.2.2.2.1.trans he).mono le_rfl le_rfl (Subset.refl _) (by linarith only [hF,hM]),
    (hu.trans h.2.2.2.2).mono le_rfl le_rfl (Subset.refl _) hM⟩

theorem ControlledMove.transfer (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hH : 8 ≤ H) (hM : H ≤ M)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hε : ε ≤ 1) (hζ : ζ ∈ Icc (0:ℝ) 1) (he : markError L₀ H ≤ H)
    (hx : TypicalField X) :
    let y := markCenter r (localWidth ν r) t z
    let U := replacementBall ν r L₀ M y
    let C := 5*M*localGauge ν r
    PassageTransfer X Z₀ (markStart r y) (markStop r y) U C ∧
    PassageTransfer Z₀ X (markStart r y) (markStop r y) U C := by
  have hh : 2 ≤ H := by linarith only [hH]
  have hp : 0 ≤ H := by linarith only [hH]
  have hQ := localGauge_pos hν (by exact_mod_cast hr) hr'
  have h₁ := h.renewed hν hr' hL ht hh hM hy hx
  have h₂ := h.lowered hν hr' hL ht hH hM hy hε hζ.2 he
  obtain ⟨hl,hu⟩ := mark_crossing_interval hr hy
  have h₃ := markError_nonneg hL hp
  have h₄ := hζ.1
  apply h₁.compare h₂ hl hu (by positivity)
  have hh' := mul_le_mul_of_nonneg_right hζ.2 hp
  linarith only [mul_le_mul_of_nonneg_right hh' hQ.le,
    mul_le_mul_of_nonneg_right he hQ.le,mul_le_mul_of_nonneg_right hM hQ.le]

end FPP3
