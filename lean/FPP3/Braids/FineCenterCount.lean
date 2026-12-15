module

public import FPP3.Braids.CenterFiber
public import FPP3.Braids.LocalWidthRatio
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovering the precise fine-scale power in two transverse dimensions
-/

public section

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
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {o₀ o₁ : MeshSite ν (1/5) n} {J₀ : Finset (MeshSite ν (1/5) n)}


theorem center_fiber_power (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (hh : dyadicSize n ≤ (r:ℝ))
    (hf : ∀ o ∈ J₀, meshCenter ν r o = y₀) :
    (J₀.card:ℝ) ≤ 507*K*((r:ℝ)/dyadicSize n)^((51:ℝ)/20) := by
  have hp := dyadicSize_pos n
  have hq := hp.trans_le hh
  have hd := div_pos hq hp
  have he := center_fiber_raw hν hr hr' hh hf
  let A := (r:ℝ)/dyadicSize n
  have hu : (localWidth ν r / motionWidth ν (1/5) n)^2 =
      A * (localGauge ν r / localGauge ν (dyadicSize n)) :=
    localWidth_div_sq hν hq hr' hp (dyadicSize_le n)
  rw [hu] at he
  have hv := localGauge_large hν hg hp hh hr'
  refine he.trans ((mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hv hd.le)
    (by positivity)).trans_eq ?_)
  rw [show (51:ℝ)/20 = 2+11/20 by norm_num,Real.rpow_add hd,Real.rpow_two]
  ring

theorem fine_center_count (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hr : 0 < r) (hh : dyadicSize n ≤ (r:ℝ)) (hβ : β ≤ 1)
    (hr' : (r:ℝ) ≤ (dyadicSize n)^(1-β)) (hf : ∀ o ∈ J₀, meshCenter ν r o = y₀) :
    (J₀.card:ℝ) ≤ 507*K*(dyadicSize n)^(-((51:ℝ)/20)*β) := by
  have hp := dyadicSize_pos n
  have hq := hp.trans_le hh
  have ht := hr'.trans (Real.rpow_le_one hp.le (dyadicSize_le n) (sub_nonneg.mpr hβ))
  have hs : (r:ℝ)/dyadicSize n ≤ (dyadicSize n)^(-β) := by
    rw [div_le_iff₀ hp]
    rwa [sub_eq_add_neg,Real.rpow_add hp,Real.rpow_one,mul_comm] at hr'
  have he := Real.rpow_le_rpow (div_pos hq hp).le hs (by norm_num : (0:ℝ) ≤ 51/20)
  rw [← Real.rpow_mul hp.le,show -β*((51:ℝ)/20) = -((51:ℝ)/20)*β by ring] at he
  have hk := zero_le_one.trans hK
  exact (center_fiber_power hν hg hr ht hh hf).trans
    (mul_le_mul_of_nonneg_left he (by positivity))

end FPP3
