module

public import FPP3.Braids.RecordAssociation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial data in a slab are independent of the joint exterior
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}


def interiorEvents (s t : ℝ) (E : Set BraidSpace) : Set (Set RationalField) :=
  {A | MeasurableSet[spatialActionInfo E] A ∧ restrictRational s t ⁻¹' A = A ∧ LowerField A}

abbrev interiorInfo (s t : ℝ) (E : Set BraidSpace) : MeasurableSpace RationalField :=
  MeasurableSpace.generateFrom (interiorEvents s t E)

theorem interiorInfo_spatial (s t : ℝ) (E : Set BraidSpace) :
    interiorInfo s t E ≤ spatialActionInfo E :=
  MeasurableSpace.generateFrom_le fun _ h => h.1

theorem interiorInfo_le (s t : ℝ) (E : Set BraidSpace) :
    interiorInfo s t E ≤ inferInstanceAs (MeasurableSpace RationalField) :=
  (interiorInfo_spatial s t E).trans (spatialActionInfo_le E)

theorem interiorEvents_pi (s t : ℝ) (E : Set BraidSpace) :
    IsPiSystem (interiorEvents s t E) := by
  rintro A ⟨hA,ha,hl⟩ B ⟨hB,hb,hm⟩ _
  exact ⟨hA.inter hB,by rw [preimage_inter,ha,hb],
    fun X Y h h' => ⟨hl X Y h h'.1,hm X Y h h'.2⟩⟩

theorem interior_independence (hν : RationalAssociated ν) (hi : RationalIndependent ν)
    (hsp : RationalSpatialIndependence ν) (s t : ℝ) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂) :
    Indep (interiorInfo s t E₁) (exteriorInfo s t E₂) (ν : Measure RationalField) := by
  refine IndepSets.indep (interiorInfo_le _ _ _) (exteriorInfo_le _ _ _)
    (interiorEvents_pi s t E₁) (@MeasurableSpace.isPiSystem_measurableSet _ (exteriorInfo s t E₂))
    rfl (@MeasurableSpace.generateFrom_measurableSet _ (exteriorInfo s t E₂)).symm ?_
  apply (IndepSets_iff _ _ _).mpr
  rintro A B ⟨hA,ha,hl⟩ hB
  by_cases hp : (ν : Measure RationalField) A = 0
  · rw [measure_mono_null inter_subset_left hp,hp,zero_mul]
  obtain ⟨R,hR⟩ := local_lowering hν hi hsp hδ hd hE hA ha hl hp
  exact hR.exterior_independent hB (spatialActionInfo_le _ _ hA)

theorem RecordLaw.interior (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3) (s t : ℝ)
    (hδ : 0 < δ) (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂) :
    Indep (interiorInfo s t E₁) (exteriorInfo s t E₂) (ν : Measure RationalField) :=
  interior_independence (hν.associated hr) (hν.scaled hr).2.2.2.1 (hν.spatial hr)
    s t hδ hd hE

end FPP3
