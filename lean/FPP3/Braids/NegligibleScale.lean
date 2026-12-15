module

public import FPP3.Braids.CriticalSlabLogs
public import FPP3.Braids.FiniteProbability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A vanishing comparison scale gives convergence in probability
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {X : Setting 2} {θ : ℝ} {Y : ℕ → Ω → ℝ}
open IsotropicVariance.Infra.Slab

theorem negligible_scale [IsProbabilityMeasure P]
    (h : ∀ δ : ℝ, 0 < δ → ∀ᶠ j in atTop, ∃ (Q θ : ℝ) (U : Ω → ℝ),
      0 < Q ∧ 0 < θ ∧ θ ≤ δ * Q ∧ IsOs P 1 θ U ∧
        ∀ᵐ ω ∂P, |Y j ω| * Q ≤ U ω) :
    TendstoInMeasure P Y atTop (fun _ => 0) := by
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  rw [Metric.tendsto_nhds]
  intro η hη
  have he := tendsto_exp_neg_atTop_nhds_zero.const_mul 2
  rw [mul_zero] at he
  obtain ⟨H,hH,hη'⟩ := ((eventually_gt_atTop 0).and
    (he.eventually (gt_mem_nhds hη))).exists
  filter_upwards [h (ε/H) (div_pos hε hH)] with j hj
  obtain ⟨Q,θ,U,hQ,hθ,hs,hU,hy⟩ := hj
  have hh := measure_ge_le_of_isOs hU zero_lt_one hθ hH.le
  rw [rpow_one] at hh
  rw [Real.dist_eq,sub_zero,abs_of_nonneg measureReal_nonneg]
  refine lt_of_le_of_lt ?_ hη'
  refine (ENNReal.toReal_mono ENNReal.ofReal_ne_top ((measure_mono_ae ?_).trans hh)).trans_eq
    (ENNReal.toReal_ofReal (by positivity))
  filter_upwards [hy] with ω hω h₀
  simp only [sub_zero,Real.norm_eq_abs] at h₀
  apply le_trans _ hω
  rw [div_mul_eq_mul_div] at hs
  exact ((le_div_iff₀ hH).mp hs).trans (mul_le_mul_of_nonneg_right h₀ hQ.le)

end FPP3
