module

public import FPP3.Braids.RationalCell
public import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The maximum absolute correction on a pair of spatial cells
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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

noncomputable def cellMaximum (i : RationalStep) (p q : BraidSpace) (r : ℝ) (X : RationalField) : ℝ :=
  sSup ((fun v => |rationalCorrection i X v|) '' spatialCells p q r)

theorem cellMaximum_continuous (i : RationalStep) (p q : BraidSpace) (r : ℝ) :
    Continuous (cellMaximum i p q r) :=
  (spatialCells_compact p q r).continuous_sSup
    (f := fun X v => |rationalCorrection i X v|) (rationalCorrection_continuous i).abs

theorem cellMaximum_le (hr : 0 ≤ r)
    (h : ∀ x y, dist x p ≤ r → dist y q ≤ r → |rationalCorrection i X (x,y)| ≤ K) :
    cellMaximum i p q r X ≤ K := by
  refine csSup_le ((spatialCells_nonempty p q hr).image _) ?_
  rintro _ ⟨⟨x,y⟩,⟨hx,hy⟩,rfl⟩
  exact h x y hx hy

theorem le_cellMaximum (i : RationalStep) (X : RationalField)
    (hx : dist x p ≤ r) (hy : dist y q ≤ r) :
    |rationalCorrection i X (x,y)| ≤ cellMaximum i p q r X := by
  have hc : Continuous (fun v => |rationalCorrection i X v|) :=
    (rationalCorrection_continuous i).abs.comp (continuous_const.prodMk continuous_id)
  exact le_csSup ((spatialCells_compact p q r).image hc).bddAbove ⟨(x,y),⟨hx,hy⟩,rfl⟩

theorem cellMaximum_nonneg (i : RationalStep) (p q : BraidSpace) (hr : 0 ≤ r)
    (X : RationalField) : 0 ≤ cellMaximum i p q r X :=
  (abs_nonneg _).trans (le_cellMaximum i X ((dist_self p).le.trans hr) ((dist_self q).le.trans hr))

end FPP3
