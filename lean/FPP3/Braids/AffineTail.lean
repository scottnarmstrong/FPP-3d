module

public import FPP3.Braids.AffineCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform superpolynomial decay of affine coincidences on each rational interval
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


theorem affine_match_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hab : a < b)
    (hB : 0 ≤ B) (D : ℝ) (hM : 0 ≤ M) :
    ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), ∀ ν : ProbabilityMeasure RationalField,
      RecordLaw ν ρ →
      (fieldPairLaw ν).real (affineMatch a b B D δ) ≤ δ^M ∧
      (ν : Measure RationalField).real (affineClash a b B D δ) ≤ δ^M := by
  let m := ⌈2*B+1⌉₊
  have hm : 2*B+1 ≤ (m:ℝ) := Nat.le_ceil _
  have hh := fixed_affine_tail hρ hr hab hB D (show 0 ≤ (m:ℝ)+1 by positivity)
    (show 0 ≤ M+9 by positivity)
  filter_upwards [tendsto_match_radius.eventually hh,affine_count_small m M,
    self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds
      (gt_mem_nhds (show (0:ℝ) < 1/2 by norm_num))] with δ h hc hδ hd
  intro ν hν
  obtain ⟨k,hk,he,hk'⟩ := hc
  have hb := affine_net_bound hν hr hab hm hk hδ (show δ < 1/2 from hd).le he (h ν hν)
  exact ⟨hb.1.trans hk',hb.2.trans hk'⟩

theorem affine_clash_small (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hab : a < b)
    (hB : 0 ≤ B) (D : ℝ) (hε : 0 < ε) :
    ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), ∀ ν : ProbabilityMeasure RationalField,
      RecordLaw ν ρ → (ν : Measure RationalField).real (affineClash a b B D δ) ≤ ε := by
  filter_upwards [affine_match_tail hρ hr hab hB D zero_le_one,
    mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hε)] with δ h hd
  intro ν hν
  exact (h ν hν).2.trans ((Real.rpow_one _).trans_le (show δ < ε from hd).le)

end FPP3
