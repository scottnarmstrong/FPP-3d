module

public import FPP3.Braids.ShrinkClosePair
public import FPP3.Braids.EndpointDiscount
public import FPP3.Braids.OuterGrid
public import FPP3.Braids.UniformPairComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison of two close trajectories after rescaling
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


noncomputable def pairError (k N : ℕ) (H t Q K : ℝ) : ℝ :=
  opportunityError H N + 2*(N*(5000*exp (-t))) +
    2^k*(2*(K * exp (Q*blockDiscount k N)))

theorem UniformPairComparison.on_grid (h : UniformPairComparison ρ k ε)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hab : a < b)
    (hν : RecordLaw (stretchLaw ν hu W Q) ρ)
    (hK : CellBound ν (rationalStep a b hab) B 1 K)
    (hτ : LargeBlocks (uniformTimes (a/u) (b/u) N) N) (hN : 0 < N)
    (hδ : 0 ≤ δ) (hD : 16*D ≤ gainFraction k*((N:ℝ)*Q))
    (hm : ∀ o : ℚ, (stretchLaw ν hu W Q : Measure RationalField).real
      {X | ¬ RationalModulus X o (o+1) (1/(k:ℝ)) (B/W) (δ/W) ε} ≤ 5000*exp (-t)) :
    (fieldPairLaw ν).real (closePair a b B D δ) ≤ pairError k N (B/W) t Q K := by
  have hd : 16*(D/Q) ≤ gainFraction k*(N:ℝ) := by
    rw [← mul_div_assoc,div_le_iff₀ hQ,mul_assoc]
    exact hD
  have h₀ := h _ hν _ N hτ hN (B/W) (D/Q) (δ/W) (5000*exp (-t))
    (div_nonneg hδ hW.le) hd hm
  rw [uniformTimes_zero,uniformTimes_end _ _ hN] at h₀
  refine (shrink_closePair ν hu hW hQ hab.le B D δ).trans (h₀.trans ?_)
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left (stretched_discount_tail hu hW hQ hab hK _)
      (by norm_num)) (by positivity))

theorem indexed_budget (k : ℕ) (hcharge : s*t ≤ (N:ℝ)*Q)
    (hD : 16*D ≤ gainFraction k*s*t) :
    16*D ≤ gainFraction k*((N:ℝ)*Q) := by
  rw [mul_assoc] at hD
  exact hD.trans (mul_le_mul_of_nonneg_left hcharge (gainFraction_pos k).le)

theorem indexed_discount (k : ℕ) (hcharge : s*t ≤ (N:ℝ)*Q) :
    Q*blockDiscount k N ≤ -(gainFraction k*s/4)*t := by
  unfold blockDiscount
  have h := mul_le_mul_of_nonneg_left hcharge (gainFraction_pos k).le
  linarith

end FPP3
