module

public import FPP3.Braids.WinnerDefect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The centered and truncated one-sided response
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {Ω : Type*} [MeasurableSpace Ω] {G : Ω → RationalField} {F : Ω → ℝ}
    {U : Ω → RationalTrajectory}


theorem winnerDefect_measurable (hg : Measurable G) (hf : Measurable F) (hu : Measurable U)
    (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ) :
    Measurable (fun ω => winnerDefect N j ℓ p q e₀ R d₀ B (U ω) (G ω) (F ω)) := by
  have ht := ((freeMinimum_measurable ℓ p).sub (freeMinimum_measurable ℓ q)).comp hg
  have hh := ((hatDot_continuous N j ℓ p e₀).measurable.comp hu).neg
  exact Measurable.ite (measurableSet_lt ht hf)
    (hh.sub (gatedWinner_measurable hg hf N j ℓ p q e₀ R d₀ B)) measurable_const

noncomputable def centeredDefect (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ)
    (w : RationalTrajectory) (X : RationalField) (v : ℝ) : ℝ :=
  let T := 3*(N:ℝ)*d₀
  max (-T) (min T (winnerDefect N j ℓ p q e₀ R d₀ B w X
    (freeMinimum X ℓ p - freeMinimum X ℓ q + v)))

theorem centeredDefect_measurable (hg : Measurable G) (hf : Measurable F) (hu : Measurable U)
    (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace) (R d₀ B : ℝ) :
    Measurable (fun ω => centeredDefect N j ℓ p q e₀ R d₀ B (U ω) (G ω) (F ω)) := by
  have ht := ((freeMinimum_measurable ℓ p).sub (freeMinimum_measurable ℓ q)).comp hg
  exact measurable_const.max (measurable_const.min
    (winnerDefect_measurable hg (ht.add hf) hu N j ℓ p q e₀ R d₀ B))

theorem centeredDefect_abs (hd : 0 ≤ d₀) (N j : ℕ) (ℓ : ℝ) (p q e₀ : BraidSpace)
    (R B : ℝ) (w : RationalTrajectory) (X : RationalField) (v : ℝ) :
    |centeredDefect N j ℓ p q e₀ R d₀ B w X v| ≤ 3*(N:ℝ)*d₀ :=
  abs_le.mpr ⟨le_max_left _ _,max_le (neg_le_self (by positivity)) (min_le_left _ _)⟩

theorem WinnerWindow.centered_eq (hw : WinnerWindow X N j ℓ p R d₀ B w)
    (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (he : ‖e₀‖ = 1)
    (hd : 0 ≤ d₀) (q : BraidSpace) (v : ℝ) :
    centeredDefect N j ℓ p q e₀ R d₀ B w X v =
      winnerDefect N j ℓ p q e₀ R d₀ B w X (freeMinimum X ℓ p - freeMinimum X ℓ q + v) := by
  have ha := abs_le.mp (hw.defect_abs hℓ hN hj hj' he hd q (freeMinimum X ℓ p - freeMinimum X ℓ q + v))
  simp only [centeredDefect,min_eq_right ha.2,max_eq_right ha.1]

end FPP3
