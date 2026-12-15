module

public import FPP3.Braids.RecordCompose
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint continuity in the spatial coordinates and both times
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {E : Type*} [TopologicalSpace E] {τ υ : E → ℝ} {ξ η : E → BraidSpace}

theorem braidPoint_continuous (L W : ℝ) (hτ : Continuous τ) (hξ : Continuous ξ) :
    Continuous fun e => braidPoint L W (τ e) (ξ e) :=
  (WithLp.prod_continuous_toLp 2 ℝ BraidSpace).comp
    ((hτ.mul continuous_const).prodMk ((continuous_const (y := W)).smul hξ))

theorem directedCost_continuous {ρ : Pt 2 → ℝ} (hρ : Measurable ρ)
    (hb : ∀ z, ρ z ≤ b) (L Q W : ℝ)
    (hτ : Continuous τ) (hυ : Continuous υ) (hξ : Continuous ξ) (hη : Continuous η) :
    Continuous fun e => directedCost ρ L Q W (τ e) (υ e) (ξ e) (η e) :=
  (((continuous_passageTime hρ hb).comp
    ((braidPoint_continuous L W hτ hξ).prodMk (braidPoint_continuous L W hυ hη))).sub
      ((hυ.sub hτ).mul continuous_const)).div_const Q

theorem recordField_continuous (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, σ z ≤ b) (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2))
    (hτ : Continuous τ) (hυ : Continuous υ) (hξ : Continuous ξ) (hη : Continuous η) :
    Continuous fun e => recordField f σ L M j ω (τ e) (υ e) (ξ e) (η e) := by
  have hm : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  exact directedCost_continuous hm (fun _ => hb _) _ _ _ hτ hυ hξ hη

theorem kinetic_continuous (hτ : Continuous τ) (hξ : Continuous ξ) (hη : Continuous η)
    (h : ∀ e, τ e ≠ 0) : Continuous fun e => kinetic (τ e) (ξ e) (η e) :=
  ((hξ.dist hη).pow 2).div (continuous_const.mul hτ) (fun e => mul_ne_zero (by norm_num) (h e))

end FPP3
