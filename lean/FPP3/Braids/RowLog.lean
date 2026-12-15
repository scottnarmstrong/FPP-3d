module

public import FPP3.Braids.RowRank
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Logarithmic change of the optimal row price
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
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}

noncomputable def rowAmplitude (A : ℝ) : ℝ := (2*A+1)*(100+128*A)

theorem rowAmplitude_pos (hA : 0 ≤ A) : 0 < rowAmplitude A := by
  unfold rowAmplitude
  positivity

theorem rowLog_rank (hA : 0 ≤ A) (hv : 0 ≤ v) (hN : 0 < N)
    (hm : (m:ℝ) ≤ 6*log N + 8*(A*(v+log N+32)) + 3) :
    2*A*(v+log N+16+16*(m:ℝ)) ≤ rowAmplitude A*(log N+32)*(1+v) := by
  have hn := log_nonneg (by exact_mod_cast hN : (1:ℝ) ≤ N)
  have he : v+log N+16+16*(m:ℝ) ≤ (100+128*A)*(v+log N+32) := by
    linarith only [hm,hn,hv]
  have hg := mul_le_mul (le_add_of_nonneg_right zero_le_one) he
    (by positivity) (by positivity : 0 ≤ 2*A+1)
  have hh : v+log N+32 ≤ (log N+32)*(1+v) := by linarith only [mul_nonneg hn hv,hv]
  unfold rowAmplitude
  rw [mul_assoc ((2*A+1)*(100+128*A)),mul_assoc (2*A+1)]
  exact hg.trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hh
    (by positivity : 0 ≤ 100+128*A)) (by positivity))

theorem rowPrice_log (h : RowControl τ F A (v+log N))
    (h' : RowControl τ G A (v+log N)) (hτ : UnitSteps τ N) (hA : 0 ≤ A) (hv : 0 ≤ v)
    (i : Fin N) (he : ∀ j, j ≠ i → F j = G j) :
    |rowPrice τ F - rowPrice τ G| ≤ rowAmplitude A*(log N+32)*(1+v) := by
  have hN := Nat.zero_lt_of_lt i.isLt
  have hn := log_nonneg (by exact_mod_cast hN : (1:ℝ) ≤ N)
  have ht := add_nonneg hv hn
  obtain ⟨m,hm,hm'⟩ := row_rank (by positivity : 0 ≤ A*(v+log N+32)) hN
  have hg := rowLog_rank hA hv hN hm'
  have hl := (rowPrice_replace h h' hτ hA ht i he hm).trans hg
  have hr := (rowPrice_replace h' h hτ hA ht i (fun j hj => (he j hj).symm) hm).trans hg
  exact abs_le.mpr ⟨by linarith only [hl],hr⟩

end FPP3
