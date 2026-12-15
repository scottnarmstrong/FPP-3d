module

public import FPP3.Braids.ActiveAnnulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A linearly growing function whose increases mark occupied annuli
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
variable {η : ℝ} {i₀ : RationalStep}
variable {A : ℕ → Prop} {F : ℕ → ℝ} {a₀ b₀ p₀ q₀ : ℝ}

def LinearActivity (A : ℕ → Prop) (F : ℕ → ℝ) (s C D : ℝ) : Prop :=
  (∀ j : ℕ, s*j-D ≤ F j ∧ F j ≤ C*j+D) ∧
  (∀ j : ℕ, F (j+1) - F j ≤ C) ∧ (∀ j : ℕ, F j < F (j+1) → A j)

theorem gaugeHeight_increment (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hC : 1 ≤ C) (h : GaugeRatioControl ν ρ 1 C) (j : ℕ) :
    gaugeHeight ν ρ (j+1) - gaugeHeight ν ρ j ≤ (1-ρ)*log 2 + log C := by
  have hp := dyadicSize_pos j
  have hq := dyadicSize_pos (j+1)
  have hc := zero_lt_one.trans_le hC
  have hs : dyadicSize (j+1) ≤ dyadicSize j := by rw [dyadicSize_half]; linarith
  have hg := gaugeEnvelope_pos hν hr hp (dyadicSize_le j)
  have hh := gaugeEnvelope_pos hν hr hq (dyadicSize_le _)
  have he := Real.log_le_log hg (h _ _ hq hs (dyadicSize_le _)).2
  rw [Real.rpow_one,Real.log_mul hc.ne' (by positivity),
    Real.log_mul (by positivity) hh.ne',Real.log_div hp.ne' hq.ne',
    log_dyadicSize,log_dyadicSize] at he
  rw [gaugeHeight_eq hν hr,gaugeHeight_eq hν hr,log_dyadicSize,log_dyadicSize]
  push_cast at he ⊢
  linarith only [he]

theorem gaugeHeight_growth (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hC : 1 ≤ C) (hD : 0 < D) (j : ℕ)
    (h : (dyadicSize j)^((1:ℝ))/C ≤ gaugeEnvelope ν ρ (dyadicSize j) ∧
      gaugeEnvelope ν ρ (dyadicSize j) ≤ D * (dyadicSize j)^((1:ℝ)/3)) :
    (1/3-ρ)*log 2*j-log D ≤ gaugeHeight ν ρ j ∧
    gaugeHeight ν ρ j ≤ (1-ρ)*log 2*j+log C := by
  have ht := dyadicSize_pos j
  have hg := gaugeEnvelope_pos hν hr ht (dyadicSize_le j)
  have hc := zero_lt_one.trans_le hC
  have hl := Real.log_le_log (by positivity) h.1
  have hu := Real.log_le_log hg h.2
  rw [Real.rpow_one,Real.log_div ht.ne' hc.ne',log_dyadicSize] at hl
  rw [Real.log_mul hD.ne' (by positivity),Real.log_rpow ht,log_dyadicSize] at hu
  rw [gaugeHeight_eq hν hr,log_dyadicSize]
  constructor <;> linarith only [hl,hu]

theorem gaugeHeight_activity (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ < 1/3) :
    ∃ s C D : ℝ, 0 < s ∧ 0 < C ∧
      LinearActivity (ActiveAnnulus ν ρ) (gaugeHeight ν ρ) s C D := by
  obtain ⟨C,D,_,_,hC,hD,_,_,h,hh,_⟩ :=
    hν.gauge_estimates hρ hr.le (by norm_num : (1:ℝ)/2 < 1)
  have hp := Real.log_pos (by norm_num : (1:ℝ)<2)
  have hs : 0 < 1/3-ρ := sub_pos.mpr hr
  have ht : 0 < 1-ρ := by linarith
  have hc := Real.log_nonneg hC
  refine ⟨(1/3-ρ)*log 2,(1-ρ)*log 2+log C,max (log C) (log D),
    by positivity,by positivity,?_,gaugeHeight_increment hν hr.le hC h,
    fun _ => gaugeHeight_active hν hr.le⟩
  intro j
  have he := gaugeHeight_growth hν hr.le hC hD j (hh _ (dyadicSize_pos _) (dyadicSize_le _))
  constructor
  · exact (sub_le_sub_left (le_max_right _ _) _).trans he.1
  refine he.2.trans ?_
  linarith only [le_max_left (log C) (log D),mul_nonneg hc (Nat.cast_nonneg j)]

end FPP3
