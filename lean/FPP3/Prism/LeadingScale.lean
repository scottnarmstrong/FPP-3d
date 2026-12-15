module

public import FPP3.Prism.LargeLeadingCosine
public import FPP3.Prism.SubpowerRegret
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Smallness and dyadic margins for the price comparison
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}
open Filter IsotropicVariance.Paper.Proofs
open scoped Topology

theorem leading_small {z : ℕ → ℝ} (hz : Tendsto z atTop (𝓝 0)) (E τ R : ℝ)
    (hε : 0 < ε) :
    ∀ᶠ j in atTop,
      (π/2)^2 * ((44800000*z j) * (24*(16*τ^2*(leadingSize E)))) ≤ 1 / 12 ∧
      R * √(44800000*z j) ≤ ε := by
  have he := ((hz.const_mul 44800000).mul_const (24*(16*τ^2*(leadingSize E)))).const_mul ((π/2)^2)
  have ht := (hz.const_mul 44800000).sqrt.const_mul R
  rw [mul_zero,zero_mul,mul_zero] at he
  rw [mul_zero,sqrt_zero,mul_zero] at ht
  exact (he.eventually_le_const (by norm_num : (0:ℝ) < 1 / 12)).and
    (ht.eventually_le_const hε)

theorem leading_scales {V : ℝ → ℝ} (hV : 0 ≤ V n) (hn : exp 2 ≤ n)
    (hL : 2048 ≤ log n) (hBn : (recordBudget V n)^11000 ≤ n)
    (hη' : terminalRatio V n ≤ 1) :
    lastRow n (recordBudget V n) (terminalRatio V n) + youngLevel n ≤ scaleCount n ∧
    ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k := by
  have hp := (exp_pos _).trans_le hn
  obtain ⟨_,hlog,_,_⟩ := recordBudget_dominates hV hn
  obtain ⟨_,_,hB,hLB,_⟩ := row_scale_bounds hp hL hlog hBn
  have hη := terminal_cutoff hp hL hB hLB (terminalRatio_pos hV hn) hη' (terminalRatio_fourth hV hn)
  exact earlier_scales hp hL hB hη hη' hBn

end FPP3
