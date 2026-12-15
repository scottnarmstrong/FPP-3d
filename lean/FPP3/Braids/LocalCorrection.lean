module

public import FPP3.Braids.ShellExcursion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A correction bound uniform over every chord in local units
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}


noncomputable def localFactor (L : ℝ) :=
  shellAmplitude L * (shellExcursion L)^((1:ℝ)/100)

theorem localFactor_nonneg (hL : 0 ≤ L) : 0 ≤ localFactor L :=
  mul_nonneg (shellAmplitude_nonneg hL)
    (Real.rpow_nonneg (zero_le_one.trans (shellExcursion_one _)) _)

theorem shellBudget_local (L u : ℝ) (hD : 1 ≤ D) (hR : 1 ≤ R) :
    shellBudget L D u (shellExcursion L * (R*D)) =
      localFactor L * D^((58:ℝ)/100) * shellTime u * R^((1:ℝ)/100) := by
  have hp := zero_le_one.trans hD
  have hq := zero_le_one.trans hR
  have he := zero_le_one.trans (shellExcursion_one L)
  rw [shellBudget,Real.mul_rpow he (by positivity),Real.mul_rpow hq hp,
    show (58:ℝ)/100 = 57/100+1/100 by norm_num,Real.rpow_add (zero_lt_one.trans_le hD)]
  unfold localFactor shellAmplitude
  ring

def LocalCorrection (X : RationalField) (r : ℚ) (L : ℝ) : Prop :=
  ∀ (a b : ℚ) (D : ℝ), LocalHorizon r a b D → a < b →
  ∀ R : ℝ, 1 ≤ R → ∀ x y : BraidSpace, ‖x‖ ≤ R → ‖y‖ ≤ R →
    |rationalError X a b x y| ≤ L * D^((58:ℝ)/100) * shellTime ((b:ℝ)-a) * R^((1:ℝ)/100)

theorem LocalShellControl.correction (h : LocalShellControl X r L)
    (hL : 0 ≤ L) (hr : 0 < r) (hX : RegularField X) :
    LocalCorrection X r (localFactor L) := by
  intro a b D hh hab R hR x y hx hy
  have hd := le_mul_of_one_le_left (zero_le_one.trans hh.1) hR
  have he := le_mul_of_one_le_right (zero_le_one.trans hR) hh.1
  exact (h.abs_error hL hr hX hh hab hd (hx.trans he) (hy.trans he)).trans_eq
    (shellBudget_local L _ hh.1 hR)

theorem ShellRegular.correction (h : ShellRegular ν (1/5) C Z t z k X) (hν : MomentLimit ν)
    (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hC : 0 ≤ C) (hZ : 1 ≤ Z) (hK : 1 ≤ K) (hr : 0 < r)
    (hu : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (hX : RegularField (localField ν hr t z X)) :
    LocalCorrection (localField ν hr t z X) r (localFactor (shellFactor C Z K)) :=
  (h.local hν hg hC hZ hK hr hu).correction
    (shellFactor_nonneg hC (zero_le_one.trans hZ) (zero_le_one.trans hK)) hr hX

end FPP3
