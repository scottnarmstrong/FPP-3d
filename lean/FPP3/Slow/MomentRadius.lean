module

public import FPP3.Braids.TubeRadius
public import FPP3.Braids.BraidMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A continuous radius for exponential moments
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} {M M' s c : ℝ}

/-- We floor the moment radius at one to include observations that are zero almost surely.
At every record used below the floor is inactive. -/
noncomputable def momentRadius (P : Measure Ω) (X : Ω → ℝ) : ℝ :=
  sInf {s : ℝ | 1 ≤ s ∧ braidMoment P X s ≤ 2}

theorem radius_moment_os (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M) (hs : 0 < s) :
    braidMoment P X s ≤ 2 ↔ IsOs P 1 s (fun ω => |X ω|) := by
  rw [braidMoment_le_iff hm hX hs,IsOs,and_iff_right (show AEMeasurable (fun ω => |X ω|) P from continuous_abs.measurable.comp_aemeasurable hm)]
  simp only [show ∀ z : ℝ, max |z| 0 = |z| from fun z => max_eq_left (abs_nonneg z),Real.rpow_one]

theorem radius_moment_continuous (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M) :
    ContinuousOn (braidMoment P X) (Ici 1) := by
  refine continuousOn_of_dominated (F := fun s ω => exp (|X ω| / s))
    (bound := fun _ => exp M) ?_ ?_ (integrable_const _) ?_
  · intro s hs
    exact (integrable_braidMoment hm hX (zero_lt_one.trans_le hs)).aestronglyMeasurable
  · intro s hs
    refine ae_of_all _ fun ω => ?_
    rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
    exact exp_le_exp.mpr ((div_le_self (abs_nonneg _) hs).trans (hX ω))
  refine ae_of_all _ fun ω s hs => ?_
  exact (continuous_exp.continuousAt.comp (continuousAt_const.div continuousAt_id
    (zero_lt_one.trans_le hs).ne')).continuousWithinAt

theorem momentRadius_min (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M) :
    IsLeast {s : ℝ | 1 ≤ s ∧ braidMoment P X s ≤ 2} (momentRadius P X) := by
  have hc : IsClosed {s : ℝ | 1 ≤ s ∧ braidMoment P X s ≤ 2} :=
    (radius_moment_continuous hm hX).preimage_isClosed_of_isClosed isClosed_Ici isClosed_Iic
  refine hc.isLeast_csInf ?_ ⟨1,fun _ hs => hs.1⟩
  let s := max 1 (M/log 2)
  have hs : 1 ≤ s := le_max_left _ _
  have hs' := zero_lt_one.trans_le hs
  have ht := (div_le_iff₀ (Real.log_pos (by norm_num : (1:ℝ) < 2))).mp
    (show M/log 2 ≤ s from le_max_right _ _)
  exact ⟨s,hs,(radius_moment_os hm hX hs').mpr
    ((isOs_const hs' ht).mono zero_le_one hs'
      (continuous_abs.measurable.comp_aemeasurable hm) (ae_of_all _ hX))⟩

theorem momentRadius_le_iff (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M) :
    momentRadius P X ≤ s ↔ 1 ≤ s ∧ braidMoment P X s ≤ 2 := by
  have hh := momentRadius_min hm hX
  exact ⟨fun hs => ⟨hh.1.1.trans hs,(braidMoment_mono hm hX
    (zero_lt_one.trans_le hh.1.1) hs).trans hh.1.2⟩,fun hs => hh.2 hs⟩

theorem momentRadius_active (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M)
    (hp : 1 < momentRadius P X) : braidMoment P X (momentRadius P X) = 2 := by
  have hh := momentRadius_min hm hX
  refine le_antisymm hh.1.2 (le_of_not_gt fun h => ?_)
  have hc := (radius_moment_continuous hm hX).continuousAt (Ici_mem_nhds hp)
  have he : ∀ᶠ s in 𝓝[<] momentRadius P X, 1 < s ∧ braidMoment P X s < 2 :=
    mem_nhdsWithin_of_mem_nhds ((lt_mem_nhds hp).and (hc.eventually (gt_mem_nhds h)))
  obtain ⟨s,⟨hs,ht⟩,hs'⟩ := (he.and (show ∀ᶠ s in 𝓝[<] momentRadius P X,
    s < momentRadius P X from self_mem_nhdsWithin)).exists
  exact hs'.not_ge (hh.2 ⟨hs.le,ht.le⟩)

theorem momentRadius_compare (hm : AEMeasurable X P) (hm' : AEMeasurable Y P)
    (hX : ∀ ω, |X ω| ≤ M) (hY : ∀ ω, |Y ω| ≤ M')
    (hc : 0 ≤ c) (hd : ∀ ω, |Y ω| ≤ |X ω| + c) :
    momentRadius P Y ≤ momentRadius P X + c/log 2 := by
  obtain ⟨h₁,h₂⟩ := (momentRadius_min hm hX).1
  have hp := zero_lt_one.trans_le h₁
  have hl := Real.log_pos (by norm_num : (1:ℝ)<2)
  have ht := h₁.trans (le_add_of_nonneg_right (div_nonneg hc hl.le))
  refine (momentRadius_le_iff hm' hY).mpr ⟨ht,
    (radius_moment_os hm' hY (zero_lt_one.trans_le ht)).mpr ?_⟩
  have hh := (radius_moment_os hm hX hp).mp h₂
  rcases hc.eq_or_lt with rfl | hc
  · rw [zero_div,add_zero]
    exact hh.mono zero_le_one hp (continuous_abs.measurable.comp_aemeasurable hm')
      (ae_of_all _ fun ω => (hd ω).trans_eq (add_zero _))
  have hs := div_pos hc hl
  have he := isOs_const (P := P) hs (div_mul_cancel₀ c hl.ne').ge
  exact (isOs_add hh he hp hs).mono zero_le_one (add_pos hp hs)
    (continuous_abs.measurable.comp_aemeasurable hm') (ae_of_all _ hd)

end FPP3
