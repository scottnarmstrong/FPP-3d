module

public import FPP3.Area.Antisymmetry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The expected area between two positions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

theorem cut_integrable_add {F G : RealField → ℝ}
    (hf : Integrable F (ν : Measure RealField)) (hg : Integrable G (ν : Measure RealField)) :
    Integrable (fun X => F X + G X) (ν : Measure RealField) := hf.add hg

theorem DirectedLaw.cutPoint_square (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < t) (ht : t < 1) (x : BraidSpace) : SquarePlanar ν (FPP3.cutPoint t x) := by
  intro i
  simp only [FPP3.cutPoint,PiLp.add_apply]
  exact (hd.cutOffset_coord hr hi hs ht x i).add (memLp_const _)

theorem DirectedLaw.cutPoint_cross (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < s) (hs' : s < 1) (ht : 0 < t) (ht' : t < 1) (x y : BraidSpace) :
    ∫ X, planarCross (FPP3.cutPoint s x X) (FPP3.cutPoint t y X)
      ∂(ν : Measure RealField) = (1-s) * (1-t) * planarCross x y := by
  have hf : SquarePlanar ν (cutOffset s x) := hd.cutOffset_coord hr hi hs hs' x
  have hg : SquarePlanar ν (cutOffset t y) := hd.cutOffset_coord hr hi ht ht' y
  have hx := SquarePlanar.fixed ν ((1-s) • x)
  have hy := SquarePlanar.fixed ν ((1-t) • y)
  have h₁ := hf.cross hg
  have h₂ := hf.cross hy
  have h₃ := hx.cross hg
  have h₄ := hx.cross hy
  simp only [FPP3.cutPoint,planarCross_shear]
  rw [integral_add (cut_integrable_add (cut_integrable_add h₁ h₂) h₃) h₄,integral_add (cut_integrable_add h₁ h₂) h₃,
    integral_add h₁ h₂,hd.cutOffset_cross hr hi hs hs' ht ht',
    hd.cutOffset_cross_fixed hr hi hs hs',integral_const]
  simp only [show ∀ X, planarCross ((1-s) • x) (cutOffset t y X) =
    -planarCross (cutOffset t y X) ((1-s) • x) from fun X => planarCross_flip _ _, integral_neg,
    hd.cutOffset_cross_fixed hr hi ht ht',probReal_univ,one_smul,neg_zero,zero_add]
  simp only [planarCross,PiLp.smul_apply,smul_eq_mul]
  ring

end FPP3
