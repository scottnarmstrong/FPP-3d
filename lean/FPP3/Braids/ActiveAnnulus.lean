module

public import FPP3.Braids.FastMeetingBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A near record in every annulus where the normalized envelope falls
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

def ActiveAnnulus (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (j : ℕ) : Prop :=
  ∃ i : RationalStep, NearRecord ν ρ i ∧ stepSize i ∈ Ioc (dyadicSize (j+1)) (dyadicSize j)

noncomputable def gaugeHeight (ν : ProbabilityMeasure RationalField) (ρ : ℝ) (j : ℕ) : ℝ :=
  -log (sSup (gaugeRange ν ρ (dyadicSize j)))

theorem gaugeSup_pos (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (ht : 0 < t) (ht' : t ≤ 1) :
    0 < sSup (gaugeRange ν ρ t) := by
  obtain ⟨i,hi⟩ := step_below ht
  exact (gaugeRatio_pos hν ρ i).trans_le (le_csSup (gaugeRange_bdd hν hr ht') ⟨i,hi,rfl⟩)

theorem gaugeRange_drop (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hs : s ≤ 1) (ht : 0 < t) (ht' : t ≤ 1)
    (h : sSup (gaugeRange ν ρ s) < sSup (gaugeRange ν ρ t)) :
    ∃ i : RationalStep, NearRecord ν ρ i ∧ stepSize i ∈ Ioc s t := by
  have hp := gaugeSup_pos hν hr ht ht'
  obtain ⟨_,⟨i,hi,rfl⟩,he⟩ := exists_lt_of_lt_csSup (gaugeRange_nonempty ν ρ ht)
    (max_lt h (half_lt_self hp))
  change stepSize i ≤ t at hi
  obtain ⟨hl,hu⟩ := max_lt_iff.mp he
  have hg := stepSize_pos i
  have hb : s < stepSize i := lt_of_not_ge fun hf =>
    hl.not_ge (le_csSup (gaugeRange_bdd hν hr hs) ⟨i,hf,rfl⟩)
  have hh := csSup_le_csSup (gaugeRange_bdd hν hr ht') (gaugeRange_nonempty ν ρ hg)
    (show gaugeRange ν ρ (stepSize i) ⊆ gaugeRange ν ρ t from
      image_mono (fun _ hx => le_trans hx hi))
  refine ⟨i,⟨hi.trans ht',?_⟩,hb,hi⟩
  have hf : sSup (gaugeRange ν ρ (stepSize i)) ≤ 2*gaugeRatio ν ρ i := by
    linarith only [hu,hh]
  refine (mul_le_mul_of_nonneg_left hf (show 0 ≤ (stepSize i)^ρ by positivity)).trans_eq ?_
  rw [gaugeRatio,mul_left_comm,mul_div_cancel₀ _ (by positivity)]

theorem gaugeHeight_active (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (h : gaugeHeight ν ρ j < gaugeHeight ν ρ (j+1)) :
    ActiveAnnulus ν ρ j := by
  refine gaugeRange_drop hν hr (dyadicSize_le _) (dyadicSize_pos _) (dyadicSize_le _) ?_
  rw [gaugeHeight,gaugeHeight,neg_lt_neg_iff] at h
  exact (Real.log_lt_log_iff (gaugeSup_pos hν hr (dyadicSize_pos _) (dyadicSize_le _))
    (gaugeSup_pos hν hr (dyadicSize_pos _) (dyadicSize_le _))).mp h

theorem gaugeHeight_eq (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (j : ℕ) :
    gaugeHeight ν ρ j =
      ρ*log (dyadicSize j)-log (gaugeEnvelope ν ρ (dyadicSize j)) := by
  have he := dyadicSize_pos j
  have hh := gaugeSup_pos hν hr he (dyadicSize_le j)
  rw [gaugeHeight,gaugeEnvelope,Real.log_mul (by positivity) hh.ne',Real.log_rpow he]
  ring

theorem log_dyadicSize (j : ℕ) : log (dyadicSize j) = -(j:ℝ)*log 2 := by
  rw [dyadicSize,Real.log_inv,Real.log_pow,neg_mul]

end FPP3
