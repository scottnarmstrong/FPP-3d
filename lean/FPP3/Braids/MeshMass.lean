module

public import FPP3.Braids.SiteCostSum
public import FPP3.Braids.RivalLocalization
public import FPP3.Braids.MeasuredSite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed and absolute mass on the finite set of mesh sites
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}
variable {ι κ : Type*} {y₂ : MarkCenter} {K₀ : ℝ} {ν₀ : Measure Ω}
variable {μ : Measure Ω} [IsProbabilityMeasure μ] {f : Ω → ℝ} {D₀ : Set Ω}
variable {g₀ : ι → Ω → ℝ} {A₀ : ι → Set Ω} {J₂ : κ → ι → Set Ω} {S₀ : Finset κ}
variable {P₀ P₁ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
variable {o₀ : MeshSite ν (1/5) n}


noncomputable def meshSigned (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ)
    (p e₀ : BraidSpace) (d B : ℝ) (P₀ P₁ : RationalField → RationalTrajectory)
    (o : MeshSite ν (1/5) n) (X : RationalField) : ℝ :=
  siteIntegral (2^n) (o.1.val+1) ℓ 0 p e₀ ((2^n:ℕ):ℝ) d B (motionWidth ν (1/5) n)
    (P₀ X) (P₁ X) X o.2.val

noncomputable def meshMass (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ)
    (p e₀ : BraidSpace) (d B : ℝ) (P₀ P₁ : RationalField → RationalTrajectory)
    (o : MeshSite ν (1/5) n) (X : RationalField) : ℝ :=
  siteMass (2^n) (o.1.val+1) ℓ 0 p e₀ ((2^n:ℕ):ℝ) d B (motionWidth ν (1/5) n)
    (P₀ X) (P₁ X) X o.2.val

noncomputable def massCeiling (n : ℕ) (d B : ℝ) := 6*((2^n:ℕ):ℝ)*d*B

theorem massCeiling_nonneg (hd : 0 ≤ d) (hB : 0 ≤ B) (n : ℕ) : 0 ≤ massCeiling n d B := by
  unfold massCeiling
  positivity

theorem meshMass_bound (hd : 0 ≤ d) (hB : 0 ≤ B) (ℓ : ℝ) (p e₀ : BraidSpace)
    (P₀ P₁ : RationalField → RationalTrajectory) (o : MeshSite ν (1/5) n) (X : RationalField) :
    |meshSigned ν n ℓ p e₀ d B P₀ P₁ o X| ≤ meshMass ν n ℓ p e₀ d B P₀ P₁ o X ∧
      meshMass ν n ℓ p e₀ d B P₀ P₁ o X ≤ massCeiling n d B :=
  siteIntegral_bound hd hB _ _ _ _ _ _ _ _ _ _ _ _

theorem meshMass_integrable (hw : Measurable P₀) (hw' : Measurable P₁)
    (hd : 0 ≤ d) (hB : 0 ≤ B) (ℓ : ℝ) (p e₀ : BraidSpace) (o : MeshSite ν (1/5) n) :
    Integrable (meshSigned ν n ℓ p e₀ d B P₀ P₁ o) (ν : Measure RationalField) ∧
    Integrable (meshMass ν n ℓ p e₀ d B P₀ P₁ o) (ν : Measure RationalField) :=
  site_integrable hw hw' hd hB _ _ _ _ _ _ _ _ _ _

theorem meshMass_active (h : LocalizedSites X n ℓ p e₀ (motionWidth ν (1/5) n) d B H
    (P₀ X) (P₁ X)) (hw : 0 < meshMass ν n ℓ p e₀ d B P₀ P₁ o₀ X) :
    H < (meshSiteTime o₀:ℝ) ∧
      RivalPrefixes X ℓ 0 p (meshSiteTime o₀) (meshSitePoint o₀) (2*d) (4*B) := by
  apply h (o₀.1.val+1) o₀.1.isLt (Nat.succ_pos _) o₀.2.val
  simpa only [meshMass,Nat.cast_pow,Nat.cast_ofNat] using hw

end FPP3
