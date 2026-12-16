module

public import FPP3.Orbit.FollowsScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A bounded observation from finitely many joining sites
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

variable {E : Type*} [TopologicalSpace E] [SeparableSpace E] [Nonempty E]
    {test : E → RealField → ℝ} {X : RealField} {k j : ℕ}

noncomputable def bestTest (test : E → RealField → ℝ) (k : ℕ) (X : RealField) : ℝ :=
  min (k:ℝ) (max 0 ((Finset.range (k+1)).sup' (Finset.nonempty_range_iff.mpr (by simp))
    fun i => test (denseSeq E i) X))

theorem bestTest_continuous (hf : ∀ z, Continuous (test z)) (k : ℕ) :
    Continuous (bestTest test k) := by
  apply Continuous.min continuous_const
  apply Continuous.max continuous_const
  exact Continuous.finset_sup'_apply _ (f := fun i => test (denseSeq E i)) (fun _ _ => hf _)

theorem bestTest_nonneg (test : E → RealField → ℝ) (k : ℕ) (X : RealField) :
    0 ≤ bestTest test k X := le_min (Nat.cast_nonneg _) (le_max_left _ _)

theorem bestTest_bound (test : E → RealField → ℝ) (k : ℕ) (X : RealField) :
    ‖bestTest test k X‖ ≤ (k:ℝ) := by
  rw [Real.norm_eq_abs,abs_of_nonneg (bestTest_nonneg _ _ _)]
  exact min_le_left _ _

theorem bestTest_mono (test : E → RealField → ℝ) (hkj : k ≤ j) (X : RealField) :
    bestTest test k X ≤ bestTest test j X := by
  apply min_le_min (Nat.cast_le.mpr hkj)
  apply max_le_max le_rfl
  apply Finset.sup'_le
  intro i hi
  exact Finset.le_sup' (fun i => test (denseSeq E i) X) (Finset.range_mono (Nat.succ_le_succ hkj) hi)

theorem bestTest_le {r : ℝ} (hr : 0 ≤ r) (hu : ∀ z, test z X ≤ r) :
    bestTest test k X ≤ r := by
  refine min_le_of_right_le (max_le hr ?_)
  exact Finset.sup'_le _ _ fun _ _ => hu _

theorem bestTest_tendsto {r : ℝ} (hr : 0 ≤ r) (hc : Continuous (fun z => test z X))
    (hu : ∀ z, test z X ≤ r) (he : ∃ z, test z X = r) :
    Tendsto (fun k => bestTest test k X) atTop (𝓝 r) := by
  refine tendsto_order.mpr ⟨?_,fun a ha =>
    Eventually.of_forall fun _ => lt_of_le_of_lt (bestTest_le hr hu) ha⟩
  intro a ha
  have hh : ∃ i : ℕ, a < test (denseSeq E i) X := by
    by_contra! hbad
    obtain ⟨z,hz⟩ := he
    exact ha.not_ge (hz ▸ (denseRange_denseSeq E).induction_on z
      (isClosed_le hc (continuous_const (y := a))) hbad)
  obtain ⟨i,hi⟩ := hh
  filter_upwards [eventually_ge_atTop i,
    tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop a)] with k hk hk'
  exact lt_min hk' (lt_max_of_lt_right (hi.trans_le
    (Finset.le_sup' (fun i => test (denseSeq E i) X) (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)))))

end FPP3
