module

public import FPP3.Braids.ConditionalCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exterior observations of a marked cylinder and their order under inclusion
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


theorem exteriorInfo_mono (ha : u ≤ U) (hb : V ≤ v) (he : E₁ ⊆ E₂) :
    exteriorInfo u v E₁ ≤ exteriorInfo U V E₂ := by
  refine sup_le_sup (MeasurableSpace.generateFrom_mono ?_) (spatialActionInfo_mono he)
  rintro A ⟨i,hd,B,hh,rfl⟩
  exact ⟨i,hd.mono_left (Ioo_subset_Ioo ha hb),B,hh,rfl⟩

def markStart (r : ℚ) (y : MarkCenter) := max 0 (centerTime r y-12*r)
def markStop (r : ℚ) (y : MarkCenter) := min 1 (centerTime r y+12*r)

def markOutside (W H : ℝ) (y : MarkCenter) := (ball (centerPosition W y) (H^3*W))ᶜ

@[instance_reducible]
def markExterior (r : ℚ) (W H : ℝ) (y : MarkCenter) : MeasurableSpace RationalField :=
  exteriorInfo (markStart r y) (markStop r y) (markOutside W H y)

theorem markExterior_le (r : ℚ) (W H : ℝ) (y : MarkCenter) :
    markExterior r W H y ≤ inferInstanceAs (MeasurableSpace RationalField) :=
  exteriorInfo_le _ _ _

def CylinderInside (r : ℚ) (W H : ℝ) (y : MarkCenter)
    (r' : ℚ) (W' H' : ℝ) (y' : MarkCenter) : Prop :=
  markStart r' y' ≤ markStart r y ∧ markStop r y ≤ markStop r' y' ∧
    markOutside W' H' y' ⊆ markOutside W H y

theorem CylinderInside.exterior (h : CylinderInside r W H y₀ r' W' H' y₁) :
    markExterior r' W' H' y₁ ≤ markExterior r W H y₀ :=
  exteriorInfo_mono (by exact_mod_cast h.1) (by exact_mod_cast h.2.1) h.2.2

end FPP3
