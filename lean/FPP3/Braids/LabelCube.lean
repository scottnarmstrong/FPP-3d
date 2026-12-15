module

public import FPP3.Braids.IncrementSum
public import FPP3.Braids.CellMaximum
public import FPP3.Braids.WhiteMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Centered transverse cubes indexed by integer labels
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

noncomputable def labelPosition (r : ℝ) (k : BraidLabel) : BraidSpace :=
  WithLp.toLp 2 (fun i => r*(k i:ℝ))

def labelCube (r : ℝ) (k : BraidLabel) : Set BraidSpace :=
  {x | ∀ i, |x i - r*(k i:ℝ)| ≤ r/2}

def jumpCells (r : ℝ) (k : BraidLabel) : Set BraidPair :=
  labelCube r 0 ×ˢ labelCube r k

theorem labelPosition_apply (r : ℝ) (k : BraidLabel) (i : Fin 2) :
    labelPosition r k i = r*(k i:ℝ) := rfl

theorem labelCube_center (hr : 0 ≤ r) (k : BraidLabel) :
    labelPosition r k ∈ labelCube r k := by
  intro i
  rw [labelPosition_apply,sub_self,abs_zero]
  exact div_nonneg hr (by norm_num)

theorem labelCube_closed (r : ℝ) (k : BraidLabel) : IsClosed (labelCube r k) := by
  unfold labelCube
  rw [Set.ofPred_forall]
  refine isClosed_iInter fun i => ?_
  exact isClosed_le ((PiLp.continuous_apply 2 _ i).sub continuous_const).abs continuous_const

theorem labelCube_radius (hr : 0 ≤ r) (hx : x ∈ labelCube r k) :
    dist x (labelPosition r k) ≤ r := by
  refine le_of_sq_le_sq ?_ hr
  rw [dist_eq_norm,EuclideanSpace.real_norm_sq_eq,Fin.sum_univ_two]
  simp only [PiLp.sub_apply,labelPosition_apply]
  have h₀ := pow_le_pow_left₀ (abs_nonneg _) (hx 0) 2
  have h₁ := pow_le_pow_left₀ (abs_nonneg _) (hx 1) 2
  rw [sq_abs] at h₀ h₁
  linarith only [h₀,h₁,sq_nonneg r]

end FPP3
