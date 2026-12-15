module

public import FPP3.Braids.BraidMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The first radius where the exponential moment reaches two
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {F : ℝ → Ω → ℝ} {M C A χ U L Q s t u : ℝ}

theorem continuous_first_crossing {g : ℝ → ℝ} (hU : 1 ≤ U)
    (hc : ContinuousOn g (Icc 1 U)) (h₁ : g 1 ≤ 2) (h₂ : 2 ≤ g U) :
    ∃ L, 1 ≤ L ∧ L ≤ U ∧ g L = 2 ∧ ∀ t ∈ Icc 1 L, g t ≤ 2 := by
  let S := Icc 1 U ∩ g ⁻¹' ({2} : Set ℝ)
  have hc' : IsClosed S := hc.preimage_isClosed_of_isClosed isClosed_Icc isClosed_singleton
  have he : S.Nonempty := by
    obtain ⟨x,hx,hgx⟩ := intermediate_value_Icc hU hc (show 2 ∈ Icc (g 1) (g U) from ⟨h₁,h₂⟩)
    exact ⟨x,hx,hgx⟩
  have hL := hc'.isLeast_csInf he ⟨1,fun _ hx => hx.1.1⟩
  refine ⟨sInf S,hL.1.1.1,hL.1.1.2,hL.1.2,?_⟩
  intro t ht
  by_contra! h
  have htu := ht.2.trans hL.1.1.2
  obtain ⟨x,hx,hgx⟩ := intermediate_value_Icc ht.1 (hc.mono (Icc_subset_Icc le_rfl htu))
    (show 2 ∈ Icc (g 1) (g t) from ⟨h₁,h.le⟩)
  have hle : sInf S ≤ x := hL.2 (show x ∈ S from ⟨⟨hx.1,hx.2.trans htu⟩,hgx⟩)
  exact (ne_of_gt h) (by rwa [← le_antisymm hx.2 (ht.2.trans hle)])

theorem continuousOn_braidMoment (hm : ∀ t, AEMeasurable (F t) P)
    (hc : ∀ ω, Continuous (fun t => F t ω)) (hM : 0 < M)
    (hb : ∀ t, 1 ≤ t → ∀ ω, |F t ω| ≤ M*t)
    (hA : 0 < A) (hχ : 0 ≤ χ) (U : ℝ) :
    ContinuousOn (fun t => braidMoment P (F t) (A * t^χ)) (Icc 1 U) := by
  refine continuousOn_of_dominated (F := fun t ω => exp (|F t ω| / (A * t^χ)))
    (bound := fun _ => exp (M*U/A)) ?_ ?_ (integrable_const _) ?_
  · intro t ht
    exact (integrable_braidMoment (hm t) (hb t ht.1)
      (mul_pos hA (rpow_pos_of_pos (zero_lt_one.trans_le ht.1) χ))).aestronglyMeasurable
  · intro t ht
    refine ae_of_all _ fun ω => ?_
    rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
    refine exp_le_exp.mpr ((div_le_div_of_nonneg_left (abs_nonneg _) hA ?_).trans
      (div_le_div_of_nonneg_right ((hb t ht.1 ω).trans (mul_le_mul_of_nonneg_left ht.2 hM.le)) hA.le))
    exact le_mul_of_one_le_right hA.le (one_le_rpow ht.1 hχ)
  · refine ae_of_all _ fun ω => ?_
    exact Real.continuous_exp.comp_continuousOn ((hc ω).abs.continuousOn.div
      (continuousOn_const.mul (continuousOn_id.rpow_const (fun _ _ => Or.inr hχ)))
      fun t ht => (mul_pos hA (rpow_pos_of_pos (zero_lt_one.trans_le ht.1) χ)).ne')

def FirstCrossing (P : Measure Ω) (F : ℝ → Ω → ℝ) (A χ L : ℝ) : Prop :=
  1 ≤ L ∧ braidMoment P (F L) (A * L^χ) = 2 ∧
  ∀ t ∈ Icc 1 L, braidMoment P (F t) (A * t^χ) ≤ 2

theorem first_crossing (hm : ∀ t, AEMeasurable (F t) P)
    (hc : ∀ ω, Continuous (fun t => F t ω)) (hM : 0 < M)
    (hb : ∀ t, 1 ≤ t → ∀ ω, |F t ω| ≤ M*t)
    (hA : 2*M ≤ A) (hχ : 0 ≤ χ) (hU : 1 ≤ U)
    (he : 2 ≤ braidMoment P (F U) (A * U^χ)) :
    ∃ L, FirstCrossing P F A χ L := by
  have hp : 0 < A := by linarith
  have h₁ : braidMoment P (F 1) (A * (1:ℝ)^χ) ≤ 2 := by
    rw [one_rpow,mul_one]
    calc
      _ ≤ ∫ _ω, (2:ℝ) ∂P := by
        refine integral_mono (integrable_braidMoment (hm _) (hb 1 le_rfl) hp)
          (integrable_const _) (fun ω => ?_)
        have hw : |F 1 ω|/A ≤ 1/2 := by
          rw [div_le_iff₀ hp]
          linarith only [hb 1 le_rfl ω,hA]
        refine (exp_le_exp.mpr hw).trans ?_
        have h := exp_bound_div_one_sub_of_interval (by norm_num : (0:ℝ) ≤ 1/2)
          (by norm_num)
        norm_num at h
        exact h
      _ = _ := by simp
  obtain ⟨L,hL,_,h,h'⟩ := continuous_first_crossing hU
    (continuousOn_braidMoment hm hc hM hb hp hχ U) h₁ he
  exact ⟨L,hL,h,h'⟩

end FPP3
