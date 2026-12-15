module

public import FPP3.Braids.SlopeSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantitative diameter bound for a one-parameter family of minimization problems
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}


theorem perturbation_count (hd : 0 < d₀) (hκ : 0 < κ)
    (hτ : 0 < τ₀) (ht : 8*τ₀ ≤ d₀*κ) :
    ∃ N : ℕ, 0 < N ∧ 4*τ₀*N ≤ d₀*κ ∧ d₀*κ ≤ 8*τ₀*N := by
  let N := ⌊d₀*κ/(4*τ₀)⌋₊
  have hn : (N:ℝ) ≤ d₀*κ/(4*τ₀) := Nat.floor_le (by positivity)
  have he : d₀*κ/(4*τ₀) < (N:ℝ)+1 := Nat.lt_floor_add_one _
  rw [div_lt_iff₀' (by positivity)] at he
  rw [le_div_iff₀' (by positivity)] at hn
  have hk : 1 ≤ (N:ℝ) := by
    apply le_of_mul_le_mul_left _ (show 0 < 4*τ₀ by positivity)
    linarith
  refine ⟨N,by exact_mod_cast hk,hn,?_⟩
  linarith only [he,mul_le_mul_of_nonneg_left hk hτ.le]

theorem perturbation_bound [IsProbabilityMeasure P] {A : Set Ω₀} (hA : MeasurableSet A)
    {F : ℝ → Ω → Ω₀} (hf : ∀ θ ∈ Icc 0 d₀, MeasurePreserving (F θ) P P₀)
    {S : Ω → ℝ → ℝ → Prop} (hd : 0 < d₀) (hκ : 0 < κ) (hR : 0 ≤ R)
    (hτ : 0 < τ₀) (ht : 8*τ₀ ≤ d₀*κ)
    (h : ∀ ω θ, θ ∈ Icc 0 d₀ → F θ ω ∈ A → SlopeSpread (S ω θ) κ)
    (hs : ∀ ω θ φ, θ ∈ Icc 0 d₀ → φ ∈ Icc 0 d₀ → θ < φ →
      ∀ x y, S ω θ x → S ω φ y → (φ-θ)*(y-x) ≤ 2*τ₀)
    (hb : ∀ ω θ, θ ∈ Icc 0 d₀ → ∀ x, S ω θ x → |x| ≤ R) :
    P₀.real A ≤ 32*R*τ₀/(d₀*κ^2) := by
  obtain ⟨N,hN,hn,hu⟩ := perturbation_count hd hκ hτ ht
  have hN' : (0:ℝ) < N := by exact_mod_cast hN
  have hm := perturbationTime_mem (N := N) hd
  have ho : (N:ℝ)*P₀.real A ≤ 4*R/κ := by
    refine slope_probability hA (fun i => hf _ (hm i))
      (S := fun ω i => S ω (perturbationTime d₀ i)) hκ hR
      (fun ω i => h ω _ (hm i)) ?_ (fun ω i => hb ω _ (hm i))
    intro ω i j hij x y hx hy
    have hg := perturbationTime_gap hd hij
    have hp := sub_pos.mp ((show 0 < d₀/N by positivity).trans_le hg)
    exact perturbation_slope_comparison hN hd hκ hn hg (hs ω _ _ (hm i) (hm j) hp x y hx hy)
  rw [le_div_iff₀ (by positivity)]
  have he := mul_le_mul_of_nonneg_right hu
    (mul_nonneg hκ.le (measureReal_nonneg (μ := P₀) (s := A)))
  rw [le_div_iff₀ hκ] at ho
  linarith only [he,mul_le_mul_of_nonneg_left ho hτ.le]

end FPP3
