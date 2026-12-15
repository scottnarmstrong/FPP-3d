module

public import FPP3.Braids.JumpReward
public import FPP3.Braids.DirectedSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translating the scaled reference pair into a physical row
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
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}

noncomputable def gridPlacement (D W t u r : ℝ) (n : ℕ) (k : BraidLabel) :
    Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  AffineIsometryEquiv.constVAdd ℝ (Pt 2)
    (gridCubeCenter ((u-t)*D) (r*W) 0 n k - braidPoint D W t 0)

theorem gridPlacement_lon (D W t u r : ℝ) (n : ℕ) (k : BraidLabel) (z : Pt 2) :
    Pt.lon (gridPlacement D W t u r n k z) =
      (n:ℝ) * ((u-t)*D) - t*D + Pt.lon z := by
  simp only [gridPlacement,AffineIsometryEquiv.coe_constVAdd,vadd_eq_add,
    Pt.lon_add,Pt.lon_sub,lon_gridCubeCenter,braidPoint_lon]

theorem gridPlacement_tr (D W t u r : ℝ) (n : ℕ) (k : BraidLabel)
    (a : ℝ) (x : BraidSpace) (l : Fin 2) :
    Pt.tr (gridPlacement D W t u r n k (braidPoint D W a x)) l =
      r*W*((k l:ℝ)+1/2) + W*x l := by
  simp only [gridPlacement,AffineIsometryEquiv.coe_constVAdd,vadd_eq_add,
    Pt.tr_add,Pt.tr_sub,braidPoint_tr,braidPoint_tr,smul_zero,sub_zero,
    PiLp.add_apply,tr_gridCubeCenter_apply,PiLp.smul_apply,smul_eq_mul]

end FPP3
