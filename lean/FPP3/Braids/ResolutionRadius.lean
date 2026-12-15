module

public import FPP3.Braids.HolderCutoff
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confining the comparison paths at an explicit resolution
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
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}

noncomputable def comparisonRadius (K B D : ℝ) : ℝ :=
  B + confinementRadius 1 K B (2*B^2*(2*D) + K*(1+2*B))

theorem comparisonRadius_ge (hK : 0 ≤ K) (hB : 0 ≤ B) (D : ℝ) :
    B ≤ comparisonRadius K B D :=
  le_add_of_nonneg_right (confinementRadius_nonneg zero_le_one hK hB _)

theorem comparison_minima (hc : RationalComposes X)
    (hl : LinearEnvelope X o (o+1) K) (hK : 0 ≤ K) (hB : 0 ≤ B) (hD : 0 < D) :
    CompactMinima X o (o+1) (1/(2*D)) B (comparisonRadius K B D) := by
  intro d e hd hde he ht x y hx hy
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hc hde x y _).mp le_rfl
  refine ⟨w,hw,hw',?_,ha⟩
  have hh := hl.upper_cost hK (show 0 < 1/(2*D) by positivity) hd hde he ht hx hy
  rw [div_div_eq_mul_div,div_one] at hh
  have hb : (e:ℝ)-(d:ℝ) ≤ 1 := by exact_mod_cast (show e-d ≤ 1 by linarith)
  intro i hi
  refine le_trans ?_ (le_add_of_nonneg_left hB)
  exact action_confinement (hl.restrict hd he) hK zero_le_one hb hi (by rwa [hw])
    (fun L hL => (ha L hL).trans hh)

noncomputable def comparisonResolution (D E : ℝ) : ℝ := 8*D + 3*E

theorem comparisonResolution_pos (hD : 0 < D) (hE : 0 < s) : 0 < comparisonResolution D s := by
  unfold comparisonResolution
  positivity

theorem comparisonResolution_bounds (hD : 0 < D) (hE : 0 < s) :
    4*(1/comparisonResolution D s) ≤ 1/(2*D) ∧
    3*(1/comparisonResolution D s) ≤ 1/s := by
  unfold comparisonResolution
  constructor <;> field_simp <;> linarith

end FPP3
