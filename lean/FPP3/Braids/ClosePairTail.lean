module

public import FPP3.Braids.PairMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A close pair of bounded-action tracks costs more than every power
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


theorem power_parameter {R : ℝ} (hr : 0 < r) (Z : ℝ) :
    ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), 0 < δ ∧
      ∃ s : ℝ, 0 < s ∧ Z ≤ s ∧ δ = 1/s^r ∧ 1/s^(r*R) = δ^R := by
  let U := max Z 1
  have hu : 0 < U := zero_lt_one.trans_le (le_max_right _ _)
  have he : 0 < 1/U^r := by positivity
  filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (gt_mem_nhds he)]
    with δ hδ hδ'
  change 0 < δ at hδ
  change δ < 1/U^r at hδ'
  let s := (1/δ)^r⁻¹
  have hs : 0 < s := by unfold s; positivity
  have hs' : s^r = 1/δ := Real.rpow_inv_rpow (by positivity) hr.ne'
  have hu' : U^r ≤ 1/δ := by
    rw [le_div_iff₀ hδ,mul_comm]
    exact (le_div_iff₀ (by positivity)).mp hδ'.le
  have hU : U ≤ s := by
    have hh := Real.rpow_le_rpow (by positivity) hu' (inv_pos.mpr hr).le
    rwa [Real.rpow_rpow_inv hu.le hr.ne'] at hh
  refine ⟨hδ,s,hs,(le_max_left _ _).trans hU,?_,?_⟩
  · rw [hs',one_div_one_div]
  rw [Real.rpow_mul hs.le,hs',one_div,one_div,
    Real.inv_rpow hδ.le,inv_inv]

theorem closePair_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hab : a < b)
    (hB : 0 ≤ B) (D : ℝ) (hR : 0 ≤ R) :
    ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), ∀ ν : ProbabilityMeasure RationalField,
      RecordLaw ν ρ → (fieldPairLaw ν).real (closePair a b B D δ) ≤ δ^R := by
  obtain ⟨r,hr',hh⟩ := record_pair_power hρ hr hab hB D
  obtain ⟨Z,hZ⟩ := eventually_atTop.mp (hh (r*R) (by positivity))
  filter_upwards [power_parameter (R := R) hr' Z] with δ h
  obtain ⟨hδ,s,_,hs,he,he'⟩ := h
  intro ν hν
  exact (hZ s hs δ hδ.le he.le ν hν).trans_eq he'

end FPP3
