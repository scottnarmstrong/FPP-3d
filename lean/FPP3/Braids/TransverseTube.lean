module

public import FPP3.Braids.RegionalProxy
public import FPP3.Braids.SpaceTimeShift
public import FPP3.Braids.RecordTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# White-noise tubes around a translated longitudinal axis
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
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

def transverseTube (W H : ℝ) (v : BraidSpace) : Set (Pt 2) :=
  {z | dist (Pt.tr z) (W • v) ≤ H*W+1}

theorem transverseTube_clearance {z : Pt 2}
    (h : dist (Pt.tr z) (W • v) ≤ H*W) :
    closedBall z 1 ⊆ transverseTube W H v := by
  intro p hp
  have ht : dist (Pt.tr p) (Pt.tr z) ≤ dist p z := by
    rw [dist_eq_norm,dist_eq_norm,← Pt.tr_sub]
    exact norm_tr_le_norm _
  exact (dist_triangle _ (Pt.tr z) _).trans
    ((add_le_add (ht.trans (mem_closedBall.mp hp)) h).trans_eq (add_comm _ _))

theorem transverseTube_disjoint (hW : 1 ≤ W) (h : 2*H + 2 < dist v w) :
    Disjoint (transverseTube W H v) (transverseTube W H w) := by
  rw [Set.disjoint_left]
  intro z hv hw
  change dist (Pt.tr z) (W • v) ≤ H*W+1 at hv
  change dist (Pt.tr z) (W • w) ≤ H*W+1 at hw
  rw [dist_comm] at hv
  have hl := (dist_triangle _ (Pt.tr z) _).trans (add_le_add hv hw)
  have h₀ := zero_lt_one.trans_le hW
  rw [dist_eq_norm,← smul_sub,norm_smul,Real.norm_of_nonneg h₀.le,← dist_eq_norm] at hl
  linarith only [mul_lt_mul_of_pos_left h h₀,hl,hW]

end FPP3
