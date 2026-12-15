module

public import FPP3.Braids.BraidSpace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Euclidean geometry of the space-time embedding
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}

theorem braidPoint_lon (L W t : ℝ) (x : BraidSpace) : Pt.lon (braidPoint L W t x) = t*L := rfl

theorem braidPoint_tr (L W t : ℝ) (x : BraidSpace) : Pt.tr (braidPoint L W t x) = W • x := rfl

theorem braidPoint_axis (L W t : ℝ) : braidPoint L W t 0 = (t*L) • e₁ := by
  simp [braidPoint,e₁]
  change WithLp.toLp 2 (t*L,(0:BraidSpace)) = WithLp.toLp 2 (t*L*1,(t*L) • (0:BraidSpace))
  simp

theorem braidPoint_dist_sq (L W t u : ℝ) (x y : BraidSpace) :
    dist (braidPoint L W t x) (braidPoint L W u y) ^ 2 = ((u-t)*L)^2 + W^2 * dist x y ^ 2 := by
  rw [dist_eq_norm,norm_sq_eq_lon_tr,Pt.lon_sub,Pt.tr_sub,
    braidPoint_lon,braidPoint_lon,braidPoint_tr,braidPoint_tr,← smul_sub,
    norm_smul,mul_pow,Real.norm_eq_abs,sq_abs,dist_eq_norm]
  ring

theorem braidPoint_dist_lower (L W t u : ℝ) (x y : BraidSpace) :
    (u-t)*L ≤ dist (braidPoint L W t x) (braidPoint L W u y) := by
  refine le_of_sq_le_sq ?_ dist_nonneg
  rw [braidPoint_dist_sq]
  exact le_add_of_nonneg_right (by positivity)

theorem braidPoint_dist_fiber (hW : 0 ≤ W) (L t : ℝ) (x y : BraidSpace) :
    dist (braidPoint L W t x) (braidPoint L W t y) = W * dist x y := by
  rw [dist_eq_norm,IsotropicVariance.Paper.Proofs.Localization.Pt.norm_eq_tr_of_lon_eq (by rw [braidPoint_lon,braidPoint_lon]),
    braidPoint_tr,braidPoint_tr,← smul_sub,norm_smul,Real.norm_of_nonneg hW,dist_eq_norm]

theorem braidPoint_dist_upper (hL : 0 ≤ L) (hW : 0 ≤ W) (htu : t ≤ u)
    (x y : BraidSpace) : dist (braidPoint L W t x) (braidPoint L W u y) ≤ (u-t)*L + W*dist x y := by
  have hp := mul_nonneg (sub_nonneg.mpr htu) hL
  have hq := mul_nonneg hW (dist_nonneg : 0 ≤ dist x y)
  refine le_of_sq_le_sq ?_ (add_nonneg hp hq)
  rw [braidPoint_dist_sq]
  linarith only [mul_nonneg hp hq]

end FPP3
