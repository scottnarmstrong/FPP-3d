module

public import FPP3.Braids.BraidPoint
public import IsotropicVariance.Paper.Proofs.Profiles.CubeGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rectangular boxes on the transverse planes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {m : ℕ} {v p : Pt m} {w : ℝ}

def fiberBox (p : Pt m) (w : ℝ) : Set (Pt m) :=
  {v | Pt.lon (v-p) = 0 ∧ ∀ i, |Pt.tr (v-p) i| ≤ w}

theorem fiberBox_rect (p : Pt m) (hw : 0 ≤ w) :
    IsRectBox (fiberBox p w) p := by
  refine ⟨AffineIsometryEquiv.constVAdd ℝ (Pt m) p,0,fun _ => w,le_rfl,fun _ => hw,
    by simp,?_⟩
  ext v
  simp only [fiberBox,AffineIsometryEquiv.coe_constVAdd,vadd_eq_add,
    mem_image,mem_ofPred_eq,abs_nonpos_iff]
  constructor
  · intro hv
    exact ⟨v-p,hv,by abel⟩
  · rintro ⟨y,hy,rfl⟩
    rwa [add_sub_cancel_left]

theorem fiberBox_radius (hw : 0 ≤ w) (hv : v ∈ fiberBox p w) :
    dist v p ≤ √m*w := by
  rw [dist_eq_norm]
  exact norm_le_of_lon_zero hw hv.1 hv.2

theorem fiberBox_mem (hl : Pt.lon v = Pt.lon p) (hd : dist v p ≤ w) :
    v ∈ fiberBox p w := by
  rw [dist_eq_norm] at hd
  exact ⟨by rw [Pt.lon_sub,hl,sub_self],fun i => (abs_tr_apply_le_norm _ i).trans hd⟩

theorem braidPoint_fiberBox (hW : 0 ≤ W) (L t : ℝ) {x y : BraidSpace}
    (hxy : dist x y ≤ B) :
    braidPoint L W t x ∈ fiberBox (braidPoint L W t y) (B*W) := by
  refine fiberBox_mem ?_ ?_
  · rfl
  rw [braidPoint_dist_fiber hW,mul_comm B]
  exact mul_le_mul_of_nonneg_left hxy hW

end FPP3
