module

public import FPP3.Area.Disk
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A test at one cut for the frequency of three paths
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- A proposed upper bound for a single time h from the end. The
parameter a controls the starting area. The choice a = 0 admits a fixed
unit triangle. At a = 1 its side lengths may have order √(h q(h)).
The estimate must apply to every measurable event of qualifying triples.
It suffices to find one good set and one triangle. -/
def FewTriples (ν : ProbabilityMeasure RealField) (a j δ h : ℝ) : Prop :=
  let q := limitAmplitude ν h
  ∃ (x y z p : BraidSpace) (R : ℝ) (G : Set RealField),
    (h*q)^a ≤ planarArea x y z ∧ 8 * R^2 ≤ h^(1-δ) * q ∧
    MeasurableSet G ∧ (∀ X ∈ G, CutsInDisk (1-h) x y z p R X) ∧
    (∫ X in Gᶜ, cutArea (1-h) x y z X ∂(ν : Measure RealField)) ≤ h^2 * planarArea x y z / 4 ∧
    ∀ E : Set RealField, MeasurableSet E → E ⊆ G →
      (∀ X ∈ E, h^2 * planarArea x y z / 4 < cutArea (1-h) x y z X ∧
        ThreeSeparate (1-h) x y z X) →
      (ν : Measure RealField).real E ≤ h^(-δ) * q^j

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField} {T K ρ j δ : ℝ}

theorem SpaceTimeLimits.cut_test (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) (hr : Reversible ν)
    (hs : 0 < h) (ht : h < 1) (hf : FewTriples ν a j δ h) :
    h^2 * (h * limitAmplitude ν h)^a ≤
      h^(1-δ) * limitAmplitude ν h * (h^(-δ) * limitAmplitude ν h^j) := by
  obtain ⟨x,y,z,p,R,G,ha,hR,hg,hd,he,hf⟩ := hf
  have hq := (hl.profile hν).positive hs
  have ha' := lt_of_lt_of_le (Real.rpow_pos_of_pos (mul_pos hs hq) a) ha
  have ht' : 1-h < 1 := sub_lt_self 1 hs
  have hu : 1-(1-h) = h := sub_sub_cancel _ _
  obtain ⟨E,hm,hw,hf',hp⟩ := hl.disjoint_in_disk hK hν hr (sub_pos.mpr ht) ht' ha' hg hd
    (by rwa [hu])
  rw [hu] at hp hf'
  exact (mul_le_mul_of_nonneg_left ha (sq_nonneg _)).trans (hp.trans
    (mul_le_mul hR (hf E hm hw hf') measureReal_nonneg (by positivity)))

theorem cut_test_log {q : ℝ} (hs : 0 < h) (ht : h < 1) (hq : 0 < q)
    (he : h^2 * (h*q)^a ≤ h^(1-δ) * q * (h^(-δ) * q^j)) :
    (j+1-a) * (log q / log h) ≤ 1+a+2*δ := by
  have hh := Real.log_le_log (by positivity) he
  rw [Real.log_mul (by positivity) (by positivity),Real.log_pow,
    Real.log_rpow (mul_pos hs hq),Real.log_mul hs.ne' hq.ne',
    Real.log_mul (by positivity) (by positivity),Real.log_mul (by positivity) hq.ne',
    Real.log_mul (by positivity) (by positivity),Real.log_rpow hs,
    Real.log_rpow hs,Real.log_rpow hq] at hh
  rw [← mul_div_assoc,div_le_iff_of_neg (Real.log_neg hs ht)]
  push_cast at hh
  linarith only [hh]

end FPP3
