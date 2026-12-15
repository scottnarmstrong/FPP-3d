module

public import FPP3.Braids.TiltGain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Decay of the total mesh budget for the delayed trials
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
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}
variable {a₀ s₀ t₀ b₀ p₂ q₂ θ₀ U₀ Z₀ F₀ : ℝ} {β₀ α₀ γ₀ : ℝ}


theorem TiltGain.small (h : TiltGain β a₀ ρ θ η) (hν : MomentLimit ν) (hγ : 0 ≤ γ)
    (hC : 0 < C) (hδ : 0 < δ) :
    ∀ᶠ n in atTop,
      let d := meshEntrance ν (1/5) γ n
      let B := meshPrice ν (1/5) (2*γ+1) n
      exp (-(a₀*θ/2*ρ)*(n:ℝ))*meshBill n d B η 0 C +
        ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ)))*(meshBill n d B η β C + meshBill n d B η 1 6) ≤ δ := by
  obtain ⟨⟨ht,_⟩,_,hh,hk,hl⟩ := h
  have hr : (1:ℝ)/5 ≤ 1/3 := by norm_num
  have he : 0 < δ/3 := by positivity
  filter_upwards [meshBill_small hν hr hγ hC.le hh he,meshBill_small hν hr hγ
    (by positivity : 0 ≤ (2/θ+3)*C) hk he,meshBill_small hν hr hγ
    (by positivity : 0 ≤ (2/θ+3)*6) hl he,eventually_ge_atTop 1] with n hu hv hw hn
  intro d B
  have hd : 0 < d := meshEntrance_pos hν hr γ n
  have hB : 0 < B := meshPrice_pos hν hr (2*γ+1) n
  have hi := (meshBill_tilt ht hd hB hC hn η β).trans hv
  have hj := (meshBill_tilt ht hd hB (by norm_num : (0:ℝ) < 6) hn η 1).trans hw
  rw [meshBill_exp,zero_add,mul_add]
  exact (add_le_add hu (add_le_add hi hj)).trans_eq (by ring)

end FPP3
