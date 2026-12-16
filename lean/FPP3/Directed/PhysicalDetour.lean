module

public import FPP3.Directed.OpenLower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The obstruction in physical coordinates at a fixed intermediate plane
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

/-- Every passage through the indicated disk pays an additional cost.
Both the transverse radius and the cost gap are measured at scale n. -/
def DiskGap (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (n s t A r : ℝ) (ω : WhiteNoiseConfig (Pt 2)) : Prop :=
  let T := passageTime (convolutionDensity f σ ω)
  let y := ((s+t)*n) • (e₁ : Pt 2)
  ∀ z : BraidSpace, ‖z‖ ≤ r * √(n*A) →
    let w : Pt 2 := WithLp.toLp 2 (s*n,z)
    T 0 y + r*A < T 0 w + T w y

theorem detour_iff_diskGap (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hs : 0 < s) (ht : 0 < t)
    (hn : 0 < n) (hA : 0 < axisFluctuation μ id f σ n) (ω : WhiteNoiseConfig (Pt 2)) (r : ℝ) :
    realFluctuationField μ hf hσ hb n ω ∈ Detour hs ht r ↔
      DiskGap f σ n s t (axisFluctuation μ id f σ n) r ω := by
  let A := axisFluctuation μ id f σ n
  let W := √(n*A)
  have hw : 0 < W := sqrt_pos_of_pos (mul_pos hn hA)
  let X := realFluctuationField μ hf hσ hb n ω
  let T := passageTime (convolutionDensity f σ ω)
  let y := ((s+t)*n) • (e₁ : Pt 2)
  let w (z : BraidSpace) : Pt 2 := WithLp.toLp 2 (s*n,z)
  have he (z) : r < splitLoss hs ht X z ↔
      T 0 y + r*A < T 0 (w (W • z)) + T (w (W • z)) y := by
    unfold X splitLoss realOrigin
    rw [realFluctuationField_apply,realFluctuationField_apply,realFluctuationField_apply]
    simp only [braidPoint_axis,zero_mul,zero_smul,sub_zero,add_sub_cancel_left]
    rw [← add_div,← sub_div,lt_div_iff₀ hA]
    change r*A < T 0 (w (W • z)) - s*n + (T (w (W • z)) y - t*n) -
      (T 0 y - (s+t)*n) ↔ _
    constructor <;> intro hx <;> linarith only [hx]
  constructor
  · intro hx z hz
    have hu : ‖W⁻¹ • z‖ ≤ r := by
      rw [norm_smul,Real.norm_of_nonneg (by positivity),inv_mul_eq_div,div_le_iff₀ hw,mul_comm]
      exact hz.trans_eq (mul_comm _ _)
    have hh := (he _).mp (hx _ hu)
    rw [smul_inv_smul₀ hw.ne'] at hh
    exact hh
  intro hx z hz
  apply (he z).mpr
  apply hx
  rw [norm_smul,Real.norm_of_nonneg hw.le,mul_comm]
  exact mul_le_mul_of_nonneg_right hz hw.le

end FPP3
