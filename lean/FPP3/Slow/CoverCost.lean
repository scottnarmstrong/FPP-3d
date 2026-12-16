module

public import FPP3.Slow.SlowCover
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A lower bound for every admissible scale in the record law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

theorem slow_cover_cost (hρ : 0 < ρ) (hr : ρ ≤ 1) (hη : 0 < η) (he : η ≤ ρ)
    (hβ : 1/2 < β) (hb : η < β) :
    ∃ c : ℝ, 0 < c ∧ ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
      ∀ v A : ℝ, 0 < v → v ≤ 1 → 0 < A → SlowCover ν η v A → c*v^(β-η) ≤ A := by
  obtain ⟨K,hK,hl⟩ := record_variance_lower hρ hr
  obtain ⟨D,hD,hu⟩ := long_variance hη (he.trans hr) hβ
  refine ⟨√(K/D)/(2:ℝ)^(β-η),by positivity,?_⟩
  intro ν hν v A hv hv' hA h
  obtain ⟨u,hu₁,hu₂⟩ := exists_rat_btwn (half_lt_self hv)
  have he' := (half_pos hv).trans hu₁
  have hp : 0 < u := by exact_mod_cast he'
  let Q := A*(u:ℝ)^η
  have hQ : 0 < Q := by unfold Q; positivity
  have hW := mul_pos he' hQ
  have hk := h.stretch hν.1 hA hp hu₂.le (Real.sqrt_pos.mpr hW) (Real.sq_sqrt hW.le)
  have ht : stepSize (stretchStep (inv_pos.mpr hp) unitStep) = (u:ℝ)⁻¹ := by
    rw [stretchStep_size,unitStep_size,mul_one,Rat.cast_inv]
  have hw : 1 ≤ (u:ℝ)⁻¹ := one_le_inv₀ he' |>.mpr (hu₂.le.trans hv')
  have hh := hu _ hk _ (hw.trans_eq ht.symm)
  rw [stretch_variance,ht,Real.inv_rpow he'.le] at hh
  have ht' := (hl _ hν).trans ((div_le_iff₀ (sq_pos_of_pos hQ)).mp hh)
  have h₂ : √(K/D) ≤ A*(u:ℝ)^η / (u:ℝ)^β := by
    refine le_of_sq_le_sq ?_ (by positivity)
    rw [Real.sq_sqrt (by positivity : 0 ≤ K/D),div_le_iff₀ hD,div_eq_inv_mul,mul_pow]
    exact ht'.trans_eq (by unfold Q; ring)
  have h₃ : √(K/D)*(u:ℝ)^(β-η) ≤ A := by
    rw [Real.rpow_sub he',← mul_div_assoc,div_le_iff₀ (by positivity)]
    exact (le_div_iff₀ (by positivity)).mp h₂
  rw [div_mul_eq_mul_div,mul_div_assoc,← Real.div_rpow hv.le (by norm_num)]
  exact (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow (by positivity) hu₁.le
    (sub_nonneg.mpr hb.le)) (by positivity)).trans h₃

theorem slow_cover_minimum (hν : ScaledModel ν ρ) (he : η ≤ ρ) (hv : v ≤ 1)
    (hc : 0 < c) (hl : ∀ A : ℝ, 0 < A → SlowCover ν η v A → c ≤ A) :
    ∃ A : ℝ, 0 < A ∧ A ≤ 1 ∧ c ≤ A ∧ SlowCover ν η v A ∧ ¬SlowCover ν η v (A/2) := by
  let S := {A : ℝ | 0 < A ∧ A ≤ 1 ∧ SlowCover ν η v A}
  have hn : S.Nonempty := ⟨1,zero_lt_one,le_rfl,hν.slow_cover hv he⟩
  have hb : c ≤ sInf S := le_csInf hn (fun A h => hl A h.1 h.2.2)
  have hp := hc.trans_le hb
  obtain ⟨A,hA,hA'⟩ := exists_lt_of_csInf_lt hn (by linarith only [hp] : sInf S < 2*sInf S)
  refine ⟨A,hA.1,hA.2.1,hl A hA.1 hA.2.2,hA.2.2,?_⟩
  intro hh
  have hd : BddBelow S := ⟨0,fun _ h => h.1.le⟩
  have hu : A/2 ∈ S := ⟨half_pos hA.1,by linarith only [hA.2.1],hh⟩
  linarith only [hA',csInf_le hd hu]

end FPP3
