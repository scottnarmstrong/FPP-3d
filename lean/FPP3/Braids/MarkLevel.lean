module

public import FPP3.Braids.RouteSaving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform margins in the savings and contact inequalities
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
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


def MarkLevel (L H ε ζ θ : ℝ) : Prop :=
  8 ≤ H ∧ 0 < θ ∧ 2*θ ≤ ε ∧ ε < 1 ∧ ζ ∈ Icc (0:ℝ) 1 ∧ ζ ≤ θ/2 ∧
    markError L H ≤ H ∧ markReach L 1 1 ≤ 2*H^3 ∧
    8*markError L H + (markReach L 1 1)^2 + 1 ≤ θ*H/2

theorem markLevel_eventually (L : ℝ) (hθ : 0 < θ) (he : 2*θ ≤ ε) (hε : ε < 1)
    (hζ : ζ ∈ Icc (0:ℝ) 1) (hz : ζ ≤ θ/2) :
    ∀ᶠ H : ℝ in atTop, MarkLevel L H ε ζ θ := by
  filter_upwards [eventually_ge_atTop (8:ℝ),eventually_ge_atTop (markReach L 1 1),
    eventually_ge_atTop (4*((markReach L 1 1)^2+1)/θ),
    markError_small L (show 0 < θ/32 by positivity)] with H hH hB h₀ h₁
  rw [div_le_iff₀ hθ] at h₀
  refine ⟨hH,hθ,he,hε,hζ,hz,?_,?_,?_⟩
  · have hh : θ/32 ≤ 1 := by linarith only [he,hε]
    have hp : 0 ≤ H := by linarith only [hH]
    exact h₁.trans (by simpa only [one_mul] using mul_le_mul_of_nonneg_right hh hp)
  · linarith only [hH,hB,cube_gap (show 2 ≤ H by linarith only [hH])]
  linarith only [h₀,h₁]

noncomputable def markSaving (L H Q : ℝ) :=
  (-H + 5*markError L H + (markReach L 1 1)^2 + 1)*Q

theorem MarkLevel.relative (h : MarkLevel L₀ H ε ζ θ) (hQ : 0 < Q) :
    markSaving L₀ H Q + ((1+ζ)*H*Q + markError L₀ H*Q) + 2*markError L₀ H*Q ≤
      θ*H*Q := by
  obtain ⟨hH,_,_,_,_,hz,_,_,he⟩ := h
  have hp : 0 ≤ H := by linarith only [hH]
  unfold markSaving
  linarith only [mul_le_mul_of_nonneg_right he hQ.le,
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hz hp) hQ.le]

theorem MarkLevel.contact (h : MarkLevel L₀ H ε ζ θ) (hQ : 0 < Q) :
    markSaving L₀ H Q + θ*H*Q + (1-ε)*H*Q + markError L₀ H*Q + 2*markError L₀ H*Q ≤ 0 := by
  obtain ⟨hH,hθ,he,_,_,_,_,_,hh⟩ := h
  have hp : 0 ≤ H := by linarith only [hH]
  have hl : θ/2+θ ≤ ε := by linarith only [hθ,he]
  unfold markSaving
  linarith only [mul_le_mul_of_nonneg_right hh hQ.le,
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hl hp) hQ.le]

theorem MarkLevel.return_price (h : MarkLevel L₀ H ε ζ θ) (hQ : 0 < Q) (hM : H ≤ M) :
    (1+ζ)*H*Q - (1-ε)*H*Q ≤ 2*M*Q := by
  have hp : 0 ≤ H := by linarith only [h.1]
  have he : ζ+ε ≤ 2 := by linarith only [h.2.2.2.1,h.2.2.2.2.1.2]
  linarith only [mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right he hp) hQ.le,
    mul_le_mul_of_nonneg_right hM hQ.le]

end FPP3
