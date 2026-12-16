module

public import FPP3.Directed.UniformCylinder
public import FPP3.Directed.RestoreDisk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A lower bound for near minimizers in a macroscopic cylinder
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

variable {A u v η τ δ C : ℝ} {ω : WhiteNoiseConfig (Pt 2)}

/-- The extra cost is uniform on the full cylinder around a prescribed cut. -/
def AxisGap (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (n A s d : ℝ) (ω : WhiteNoiseConfig (Pt 2)) : Prop :=
  let T := passageTime (convolutionDensity f σ ω)
  ∀ z : Pt 2, |Pt.lon z - s*n| ≤ d*n → ‖Pt.tr z‖ ≤ d*√(n*A) →
    T 0 (n • e₁) + d*A < T 0 z + T z (n • e₁)

theorem axisGap_of_slices (hn : 0 < n) (hA : 0 < A) (hd : d ≤ r)
    (hw : ∀ v : ℝ, |v-s| ≤ d → DiskGap f σ n v (1-v) A r ω) :
    AxisGap f σ n A s d ω := by
  intro z hz hz'
  let v := Pt.lon z / n
  have he : v*n = Pt.lon z := div_mul_cancel₀ _ hn.ne'
  have hv : |v-s| ≤ d := by
    refine le_of_mul_le_mul_right ?_ hn
    calc
      |v-s| * n = |(v-s)*n| := by rw [abs_mul,abs_of_pos hn]
      _ ≤ d*n := by rw [sub_mul,he]; exact hz
  have ht := hw v hv (Pt.tr z) (hz'.trans (mul_le_mul_of_nonneg_right hd (sqrt_nonneg _)))
  dsimp only at ht ⊢
  rw [show v+(1-v) = 1 by ring,one_mul,he] at ht
  exact lt_of_le_of_lt (add_le_add le_rfl (mul_le_mul_of_nonneg_right hd hA.le)) ht

theorem cylinder_interior (hs : s ∈ Icc τ (1-τ))
    (hv : |v-s| ≤ τ/2) : v ∈ Icc (τ/2) (1-τ/2) := by
  rw [abs_le] at hv
  constructor <;> linarith only [hs.1,hs.2,hv.1,hv.2]

theorem physical_cylinder (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hu : 0 < u)
    (hn : 0 < n) (hA : 0 < axisFluctuation μ id f σ n)
    (hs : s ∈ Icc τ (1-τ))
    (hη : τ/2 ∈ Ioo (0:ℝ) (1/2))
    (hh : realFluctuationField μ hf (hσ.div_const u) (response_bounds_div hb hu) n ω ∈
      CylinderGap hη s r) :
    AxisGap f σ n (axisFluctuation μ id f σ n) s (min (τ/2) (min r (r*√(u⁻¹)))) ω := by
  apply axisGap_of_slices hn hA (min_le_right _ _)
  intro v hv
  have hv' := cylinder_interior hs (hv.trans (min_le_left _ _))
  have hg := cylinderGap_cut hη hh hv'
    (hv.trans ((min_le_right _ _).trans (min_le_left _ _)))
  have ha' : 0 < axisFluctuation μ id f (fun x => σ x / u) n := by
    rw [axisFluctuation_div_response μ f σ hu]
    exact mul_pos (inv_pos.mpr hu) hA
  have hd := (detour_iff_diskGap hf (hσ.div_const u) (response_bounds_div hb hu)
    _ _ hn ha' ω r).mp hg
  rw [axisFluctuation_div_response μ f σ hu] at hd
  exact DiskGap.restore hu hA hd

end FPP3
