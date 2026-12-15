module

public import FPP3.Braids.PointSlabError
public import FPP3.Braids.NegligibleScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slab-restricted and original record observations agree asymptotically
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {X : Setting 2} {θ : ℝ} {Y : ℕ → Ω → ℝ}
open IsotropicVariance.Infra.Slab

theorem slab_comparison_limit (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : CriticalRecords P F M L) (htu : t < u) (x y : BraidSpace) :
    TendstoInMeasure X.P (fun j ω =>
      (X.slabTime b (scaledSlab (L j) t u) ω (recordPoint L M j t x) (recordPoint L M j u y) -
        (u-t)*L j)/recordScale M j (L j) -
      (X.passTime ω (recordPoint L M j t x) (recordPoint L M j u y) -
        (u-t)*L j)/recordScale M j (L j)) atTop (fun _ => 0) := by
  obtain ⟨C,hC,hh⟩ := point_slab_error hX hb
  apply negligible_scale
  intro δ hδ
  filter_upwards [record_slab_pair h htu x y,
    critical_slab_logs h hC (sub_pos.mpr htu) hδ] with j hj hs
  obtain ⟨U,hU,hu⟩ := hh _ _ _ hj.1 hj.2
  have hp := recordScale_pos h.1 j (critical_length_pos h j)
  have hl := log_pos (by linarith only [hj.1] : 1 < 2 + (scaledSlab (L j) t u).width)
  refine ⟨_,_,U,hp,mul_pos hC (sq_pos_of_pos hl),hs,hU,ae_of_all _ ?_⟩
  intro ω
  rw [scaled_slab_abs _ _ _ _ hp]
  exact hu ω

end FPP3
