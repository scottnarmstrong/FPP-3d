module

public import FPP3.Braids.ShellAllowance
public import FPP3.Braids.ShellCoordinateChange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Correction for every chord contained in one signed shell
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


def LocalShellControl (X : RationalField) (r : ℚ) (L : ℝ) : Prop :=
  ∀ (j : ℕ) (σ : Bool) (a b : ℚ), OnShell r j σ a b →
  ∀ (R : ℝ), 1 ≤ R → ∀ x y : BraidSpace, ‖x‖ ≤ R → ‖y‖ ≤ R →
    |rationalError X a b x y| ≤ L * shellPower (shellRadius r j) *
      (min 1 ((b:ℝ)-a))^((1:ℝ)/10) * R^((1:ℝ)/100)

theorem ShellRegular.local (h : ShellRegular ν (1/5) C Z t z k X) (hν : MomentLimit ν)
    (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hC : 0 ≤ C) (hZ : 1 ≤ Z) (hK : 1 ≤ K) (hr : 0 < r)
    (hu : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) :
    LocalShellControl (localField ν hr t z X) r (shellFactor C Z K) := by
  intro j σ a b hs R hR x y hx hy
  obtain ⟨ha,hab,hb⟩ := hs.normalize hr
  have hr' : (r:ℝ) ≤ 1 := hu.2.trans (dyadicSize_le k)
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hd := dyadicSize_pos j
  have hd' := dyadicSize_le j
  have hq := localGauge_pos hν hp hr'
  have hq' := localGauge_pos hν hd hd'
  have hV := (div_pos hq' hq).le
  have ht := (sub_pos.mpr (show (a:ℝ) < b by exact_mod_cast hs.2.1)).le
  have hw := localWidth_pos hν hp hr'
  have hw' := localWidth_pos hν hd hd'
  have hW := localWidth_ratio hν hg hK hp hr' hd hd'
  have hB := one_le_mul_of_one_le_of_one_le hK (le_max_left 1 (dyadicSize j/(r:ℝ))⁻¹)
  have he (v : BraidSpace) (hv : ‖v‖ ≤ R) :
      ‖(localWidth ν r / localWidth ν (dyadicSize j)) • v‖ ≤
        K * max 1 (dyadicSize j/(r:ℝ))⁻¹ * R := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (div_pos hw hw')]
    exact mul_le_mul hW hv (norm_nonneg _) (zero_le_one.trans hB)
  have hh := h.holder hC hZ j ha hab hb
    (one_le_mul_of_one_le_of_one_le hB hR) (he x hx) (he y hy)
  rw [shellRadius_duration] at hh
  rw [localField_shell_error hν hr hr' _ _ _ j hs.2.1,abs_mul,abs_of_nonneg hV,
    shellRadius_cast]
  exact (mul_le_mul_of_nonneg_left hh hV).trans (shell_allowance hC (zero_le_one.trans hZ)
    hK hR (div_pos hd hp) ht (hs.duration hr) hV
    (shell_inflation_ratio hu j) (shell_price_loss hν hg hK hp hr' hd hd'))

end FPP3
