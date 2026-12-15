module

public import FPP3.Braids.BraidPoint
public import IsotropicVariance.Infra.Measurability.MinimizerMeasurable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Physical slabs representing macroscopic time intervals
-/

@[expose] public section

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
variable {D : ℝ} {I : Type} {α β : I → ℝ}
open IsotropicVariance.Infra.Slab

noncomputable def scaledSlab (D t u : ℝ) : Slab 2 := e1Slab (t*D) ((u-t)*D)

theorem scaledSlab_width (D t u : ℝ) : (scaledSlab D t u).width = (u-t)*D := rfl

theorem mem_scaledSlab {z : Pt 2} :
    z ∈ (scaledSlab D t u).set ↔ t*D ≤ Pt.lon z ∧ Pt.lon z ≤ u*D := by
  rw [scaledSlab,e1Slab_set,mem_ofPred_eq,show t*D + (u-t)*D = u*D by ring]

theorem scaledSlab_mono (hD : 0 ≤ D) (hat : a ≤ t) (hub : u ≤ b) :
    (scaledSlab D t u).set ⊆ (scaledSlab D a b).set := by
  intro z hz
  rw [mem_scaledSlab] at hz ⊢
  exact ⟨le_trans (mul_le_mul_of_nonneg_right hat hD) hz.1,
    hz.2.trans (mul_le_mul_of_nonneg_right hub hD)⟩

theorem scaledSlab_coord (D t u : ℝ) (z : Pt 2) :
    slabCoord (scaledSlab D t u) z = Pt.lon z - t*D := by
  obtain ⟨p,rfl⟩ : ∃ p, z = (scaledSlab D t u).motion p :=
    ⟨_,(AffineIsometryEquiv.apply_symm_apply _ z).symm⟩
  rw [slabCoord,AffineIsometryEquiv.symm_apply_apply]
  simp [scaledSlab,e1Slab,Pt.lon_add,Pt.lon_smul]

theorem scaledSlab_interior (hD : 0 < D) {z : Pt 2}
    (hz : z ∈ interior (scaledSlab D t u).set) : Pt.lon z / D ∈ Ioo t u := by
  have hh := interior_slab_subset _ hz
  rw [mem_preimage,scaledSlab_coord,mem_Ioo,scaledSlab_width] at hh
  exact ⟨(lt_div_iff₀ hD).mpr (sub_pos.mp hh.1),
    (div_lt_iff₀ hD).mpr (by linarith only [hh.2])⟩

end FPP3
