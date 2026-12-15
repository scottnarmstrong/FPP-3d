module

public import FPP3.Braids.CrossingHeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Concatenating a polynomial number of confined crossings
-/

public section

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

theorem packed_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ p A α : ℝ, 0 < p ∧ 0 < A ∧ 0 < α ∧ ∀ᶠ H : ℝ in atTop,
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → ∃ n : ℕ, (n:ℝ) ≤ A*H^α ∧
        p^n/2 ≤ (scaleLaw ν ρ i : Measure RationalField).real (ballCrossing 0 1 1 (-H)) := by
  obtain ⟨B,K,p,D,γ,hB,hK,hp,hD,hγ,hh⟩ :=
    subrecord_crossing hρ hr (show (1:ℝ)/2 < 2/3 by norm_num)
  obtain ⟨C,δ,hC,hδ,hshort⟩ := uniform_short_crossing hρ (by linarith)
  refine ⟨p,D/(K/4)^(3*γ),3*γ,hp,by positivity,by positivity,?_⟩
  have he := targetDuration_tendsto K
  have hf : Tendsto (fun H => targetDuration K H * B^2) atTop (𝓝 0) := by
    simpa only [zero_mul] using he.mul_const (B^2)
  filter_upwards [eventually_gt_atTop (0:ℝ),eventually_ge_atTop C,
    he.eventually (gt_mem_nhds hδ),he.eventually (gt_mem_nhds zero_lt_one),
    hf.eventually (gt_mem_nhds zero_lt_one)] with H hH hC' h₁ h₂ h₃
  intro ν hν i hi
  have hs := scale_model_step hν hr hi.1
  obtain ⟨a,ha,h₄,h₅,h₆⟩ :=
    hh ν hν i hi _ (targetDuration_pos hK hH) (le_of_lt h₂) (le_of_lt h₃)
  have ha' : 0 < (a:ℝ) := by exact_mod_cast ha
  obtain ⟨n,hn,hp'⟩ := packed_crossing hs hC (hshort _ hs) ha (h₅.trans (le_of_lt h₂))
    (h₅.trans (le_of_lt h₁)) hp.le h₆ (targetDuration_cost hK hH hC' ha' h₅) hH.le
  exact ⟨n,targetDuration_count hK hH hD h₄ hn,hp'⟩

end FPP3
