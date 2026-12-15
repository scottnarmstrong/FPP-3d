module

public import FPP3.Braids.DyadicSubadditivity
public import FPP3.Braids.KineticWindow
public import FPP3.Braids.PathPartition
public import FPP3.Braids.RationalGeodesic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Subadditivity of action costs and straight comparison paths
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {w : RationalTrajectory} {g : BudgetPath} {u : ℚ}

theorem kinetic_triangle (hs : 0 < s) (ht : 0 < t) (x y z : BraidSpace) :
    kinetic (s+t) x z ≤ kinetic s x y + kinetic t y z := by
  unfold kinetic
  have he := pow_le_pow_left₀ dist_nonneg (dist_triangle x y z) 2
  refine (div_le_div_of_nonneg_right he (by positivity : 0 ≤ 2*(s+t))).trans ?_
  have hst := add_pos hs ht
  field_simp
  nlinarith only [sq_nonneg (t*dist x y - s*dist y z)]

noncomputable def kineticLink (w : RationalTrajectory) (s t : ℚ) : ℝ :=
  kinetic ((t:ℝ)-(s:ℝ)) (w s) (w t)

theorem kineticLink_self (w : RationalTrajectory) (s : ℚ) : kineticLink w s s = 0 := by
  simp [kineticLink,kinetic]

theorem linkCost_self (X : RationalField) (w : RationalTrajectory) (s : ℚ) :
    linkCost X w s s = 0 := by
  simp [linkCost]

theorem kineticLink_triangle (hla : l ≤ a) (hab : a ≤ b) (w : RationalTrajectory) :
    kineticLink w l b ≤ kineticLink w l a + kineticLink w a b := by
  rcases hla.eq_or_lt with rfl | hla
  · rw [kineticLink_self,zero_add]
  rcases hab.eq_or_lt with rfl | hab
  · rw [kineticLink_self,add_zero]
  have hs : 0 < (a:ℝ)-(l:ℝ) := sub_pos.mpr (by exact_mod_cast hla)
  have ht : 0 < (b:ℝ)-(a:ℝ) := sub_pos.mpr (by exact_mod_cast hab)
  have hh := kinetic_triangle hs ht (w l) (w a) (w b)
  rw [show (a:ℝ)-(l:ℝ) + ((b:ℝ)-(a:ℝ)) = (b:ℝ) - (l:ℝ) by ring] at hh
  exact hh

theorem linkCost_triangle (hX : RationalComposes X) (hla : l ≤ a) (hab : a ≤ b)
    (w : RationalTrajectory) :
    linkCost X w l b ≤ linkCost X w l a + linkCost X w a b := by
  rcases hla.eq_or_lt with rfl | hla
  · rw [linkCost_self,zero_add]
  rcases hab.eq_or_lt with rfl | hab
  · rw [linkCost_self,add_zero]
  simp only [linkCost_strict X w (hla.trans hab),linkCost_strict X w hla,linkCost_strict X w hab]
  exact (hX l a b hla hab _ _).1 _

theorem geodesic_cost (hg : RationalGeodesic X g a b)
    (hl : a ≤ l) (hlu : l ≤ u) (hu : u ≤ b) :
    linkCost X (fun t => (g t).1) l u = (g u).2 - (g l).2 := by
  rcases hlu.eq_or_lt with rfl | hlu
  · rw [linkCost_self,sub_self]
  rw [linkCost_strict _ _ hlu]
  exact hg l ⟨hl,hlu.le.trans hu⟩ u ⟨hl.trans hlu.le,hu⟩ hlu

noncomputable def linePath (x z : BraidSpace) (a t : ℚ) : BraidSpace :=
  x + ((t:ℝ)-(a:ℝ)) • z

theorem linePath_left (x z : BraidSpace) (a : ℚ) : linePath x z a a = x := by
  simp [linePath]

theorem linePath_cost (x z : BraidSpace) (o a b : ℚ) :
    kineticLink (linePath x z o) a b = ((b:ℝ)-(a:ℝ))*‖z‖^2/2 := by
  have he : linePath x z o a - linePath x z o b = ((a:ℝ)-(b:ℝ)) • z := by
    unfold linePath
    rw [add_sub_add_left_eq_sub,← sub_smul]
    ring_nf
  unfold kineticLink kinetic
  rw [dist_eq_norm,he,norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]
  by_cases hh : (b:ℝ) - a = 0
  · rw [hh]
    simp
  field_simp
  ring

theorem bounded_chord (hab : a < b) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    ∃ z, linePath x z a b = y ∧ ∀ t ∈ Icc a b, ‖linePath x z a t‖ ≤ R := by
  have h : 0 < (b:ℝ) - a := sub_pos.mpr (by exact_mod_cast hab)
  refine ⟨((b:ℝ) - a)⁻¹ • (y-x),?_,?_⟩
  · rw [linePath,smul_inv_smul₀ h.ne']
    abel
  intro t ht
  let c := ((t:ℝ) - a) / ((b:ℝ) - a)
  have hc : 0 ≤ c := div_nonneg (sub_nonneg.mpr (by exact_mod_cast ht.1)) h.le
  have hc' : c ≤ 1 := (div_le_one h).mpr (sub_le_sub (by exact_mod_cast ht.2) le_rfl)
  have he : linePath x (((b:ℝ) - a)⁻¹ • (y-x)) a t = (1-c) • x + c • y := by
    rw [linePath,smul_smul,← div_eq_mul_inv]
    change x + c • (y-x) = _
    rw [smul_sub,sub_smul,one_smul]
    abel
  rw [he]
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul,norm_smul,Real.norm_of_nonneg (sub_nonneg.mpr hc'),Real.norm_of_nonneg hc]
  exact (add_le_add (mul_le_mul_of_nonneg_left hx (sub_nonneg.mpr hc'))
    (mul_le_mul_of_nonneg_left hy hc)).trans_eq (by ring)

end FPP3
