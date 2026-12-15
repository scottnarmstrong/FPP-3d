module

public import FPP3.Moments
public import FPP3.Isotropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential moments at a prescribed scale
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {F : ℝ → Ω → ℝ} {M C A χ U L Q s t u : ℝ}

noncomputable def braidMoment (P : Measure Ω) (X : Ω → ℝ) (s : ℝ) : ℝ :=
  ∫ ω, exp (|X ω| / s) ∂P

variable {X : Ω → ℝ}

theorem integrable_braidMoment (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M) (hs : 0 < s) :
    Integrable (fun ω => exp (|X ω| / s)) P := by
  refine (integrable_const (exp (M / s))).mono'
    (((continuous_abs.measurable).comp_aemeasurable hm).div_const s).exp.aestronglyMeasurable (ae_of_all _ fun ω => ?_)
  rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
  exact exp_le_exp.mpr (div_le_div_of_nonneg_right (hX ω) hs.le)

theorem braidMoment_le_iff (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M) (hs : 0 < s) :
    braidMoment P X s ≤ 2 ↔ (∫⁻ ω, ENNReal.ofReal (exp (|X ω| / s)) ∂P) ≤ 2 := by
  rw [← ofReal_integral_eq_lintegral_ofReal (integrable_braidMoment hm hX hs)
    (ae_of_all _ fun _ => (exp_pos _).le)]
  have he : ENNReal.ofReal 2 = 2 := by norm_num
  rw [← he,ENNReal.ofReal_le_ofReal_iff (by norm_num : (0 : ℝ) ≤ 2)]
  rfl

theorem braidMoment_mono (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M)
    (hs : 0 < s) (hst : s ≤ t) : braidMoment P X t ≤ braidMoment P X s := by
  refine integral_mono (integrable_braidMoment hm hX (hs.trans_le hst))
    (integrable_braidMoment hm hX hs) (fun ω => ?_)
  exact exp_le_exp.mpr (div_le_div_of_nonneg_left (abs_nonneg _) hs hst)

theorem braidMoment_scale_bound (hm : AEMeasurable X P) (hX : ∀ ω, |X ω| ≤ M)
    (hs : 0 < s) (h₁ : braidMoment P X s ≤ 2) (h₂ : braidMoment P X t = 2) :
    t ≤ 2*s := by
  by_contra! h
  have hp := mul_pos (by norm_num : (0:ℝ) < 2) hs
  have ha := integrable_braidMoment hm hX hp
  have hb := integrable_braidMoment hm hX hs
  have hc : braidMoment P X (2*s) ≤ (1 + braidMoment P X s) / 2 := by
    calc
      _ ≤ ∫ ω, (1 + exp (|X ω| / s)) / 2 ∂P := by
        refine integral_mono ha (((integrable_const (1:ℝ)).add hb).div_const _) (fun ω => ?_)
        change exp (|X ω| / (2*s)) ≤ (1 + exp (|X ω| / s)) / 2
        rw [show |X ω| / s = |X ω| / (2*s) + |X ω| / (2*s) by ring,exp_add]
        nlinarith only [sq_nonneg (exp (|X ω| / (2*s))-1)]
      _ = _ := by
        rw [integral_div,integral_add (integrable_const _) hb,integral_const,
          probReal_univ,one_smul]
        rfl
  linarith only [hc,h₁,h₂,braidMoment_mono hm hX hp h.le]

end FPP3
