module

public import FPP3.Slow.SlowSubstep
public import FPP3.Braids.ConfinedTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Crossings on a smaller interval and the lower tail at unit time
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

theorem slow_crossing (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ B c p D γ : ℝ, 0 < B ∧ 0 < c ∧ 0 < p ∧ 0 < D ∧ 0 < γ ∧
      ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
      ∀ v : ℝ, 0 < v → v ≤ 1 → v*B^2 ≤ 1 →
      ∃ a : ℚ, 0 < a ∧ v^γ/D ≤ (a:ℝ) ∧ (a:ℝ) ≤ v ∧
        p ≤ (ν : Measure RationalField).real (ballCrossing 0 a 1 (-c*(a:ℝ)^β)) := by
  obtain ⟨K,p,B,hK,hp,hB,hh⟩ := record_crossing (half_pos hρ) (by linarith only [hr])
  obtain ⟨c,D,γ,hc,hD,hγ,hg⟩ := slow_substep hρ hr hβ
  refine ⟨B,K*c,p,D,γ,hB,mul_pos hK hc,hp,hD,hγ,?_⟩
  intro ν hν v hv hv' hvB
  obtain ⟨u,hu,W,Q,hW,hQ,hl,hr',he,hh',hw,hm⟩ := hg ν hν v hv hv'
  refine ⟨u,hu,hl,hr',(hh _ hm).trans (stretch_crossing_prob hν.1 hu hW hQ hw ?_ ?_)⟩
  · have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
    refine le_of_sq_le_sq ?_ zero_le_one
    rw [mul_pow,hw,one_pow]
    exact (mul_le_mul_of_nonneg_right ((mul_le_of_le_one_right hu'.le hh').trans hr')
      (sq_nonneg _)).trans hvB
  linarith only [mul_le_mul_of_nonneg_left he hK.le]

theorem slow_confined_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ K α : ℝ, 0 < K ∧ 0 < α ∧ ∀ᶠ H : ℝ in atTop,
      ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
        exp (-K*H^α) ≤ (ν : Measure RationalField).real (ballCrossing 0 1 1 (-H)) := by
  obtain ⟨B,K,p,D,γ,hB,hK,hp,hD,hγ,hh⟩ :=
    slow_crossing hρ hr (show (1:ℝ)/2 < 2/3 by norm_num)
  obtain ⟨C,δ,hC,hδ,hshort⟩ := uniform_short_crossing hρ (by linarith only [hr])
  let A := D/(K/4)^(3*γ)
  have hA : 0 < A := by unfold A; positivity
  refine ⟨A*|log p|+1,3*γ,by positivity,by positivity,?_⟩
  have he := targetDuration_tendsto K
  have hf : Tendsto (fun H => targetDuration K H * B^2) atTop (𝓝 0) := by
    simpa only [zero_mul] using he.mul_const (B^2)
  filter_upwards [eventually_gt_atTop (0:ℝ),eventually_ge_atTop C,eventually_ge_atTop (1:ℝ),
    he.eventually (gt_mem_nhds hδ),he.eventually (gt_mem_nhds zero_lt_one),
    hf.eventually (gt_mem_nhds zero_lt_one)] with H hH hC' h₀ h₁ h₂ h₃
  intro ν hν
  obtain ⟨a,ha,h₄,h₅,h₆⟩ :=
    hh ν hν _ (targetDuration_pos hK hH) (le_of_lt h₂) (le_of_lt h₃)
  have ha' : 0 < (a:ℝ) := by exact_mod_cast ha
  obtain ⟨n,hn,hp'⟩ := packed_crossing hν.1 hC (hshort _ hν.1) ha (h₅.trans (le_of_lt h₂))
    (h₅.trans (le_of_lt h₁)) hp.le h₆ (targetDuration_cost hK hH hC' ha' h₅) hH.le
  exact (power_prob_floor hp hA h₀ (by positivity : 0 < 3*γ)
    (targetDuration_count hK hH hD h₄ hn)).trans hp'

end FPP3
