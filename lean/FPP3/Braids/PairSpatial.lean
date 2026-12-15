module

public import FPP3.Braids.ExchangeLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial independence of all route tests in a pair of fields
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein

theorem doubled_info_le {M : MeasurableSpace Ω} [m : MeasurableSpace Ω]
    (hM : M ≤ m) : M.prod M ≤ m.prod m := by
  change @Prod.instMeasurableSpace Ω Ω M M ≤ _
  rw [← @generateFrom_prod Ω Ω M M]
  refine MeasurableSpace.generateFrom_le ?_
  rintro _ ⟨A,hA,B,hB,rfl⟩
  exact (hM _ hA).prod (hM _ hB)

theorem doubled_indep {M₁ M₂ : MeasurableSpace Ω} [m : MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] (h₁ : M₁ ≤ m) (h₂ : M₂ ≤ m)
    (h : Indep M₁ M₂ P) : Indep (M₁.prod M₁) (M₂.prod M₂) (P.prod P) := by
  refine IndepSets.indep (doubled_info_le h₁) (doubled_info_le h₂)
    (@isPiSystem_prod Ω Ω M₁ M₁) (@isPiSystem_prod Ω Ω M₂ M₂)
    (@generateFrom_prod Ω Ω M₁ M₁).symm (@generateFrom_prod Ω Ω M₂ M₂).symm ?_
  apply (IndepSets_iff _ _ _).mpr
  rintro _ _ ⟨A,hA,B,hB,rfl⟩ ⟨C,hC,D,hD,rfl⟩
  rw [prod_inter_prod,Measure.prod_prod,Measure.prod_prod,Measure.prod_prod,
    (Indep_iff _ _ _).mp h _ _ hA hC,(Indep_iff _ _ _).mp h _ _ hB hD]
  ac_rfl

abbrev pairSpatialInfo (E : Set BraidSpace) : MeasurableSpace (RationalField × RationalField) :=
  (spatialActionInfo E).prod (spatialActionInfo E)

theorem pairSpatialInfo_le (E : Set BraidSpace) :
    pairSpatialInfo E ≤ inferInstanceAs (MeasurableSpace (RationalField × RationalField)) :=
  doubled_info_le (spatialActionInfo_le E)

theorem pair_spatial_indep (hs : RationalSpatialIndependence ν) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    Indep (pairSpatialInfo E₁) (pairSpatialInfo E₂) (fieldPairLaw ν) :=
  doubled_indep (spatialActionInfo_le E₁) (spatialActionInfo_le E₂) (hs E₁ E₂ δ hδ hd)

theorem exchangeFields_spatial (E : Set BraidSpace) (S : Finset (Fin N)) (i : Fin N) :
    @Measurable _ _ (pairSpatialInfo E) (spatialActionInfo E) (fun V => exchangeFields S V i) := by
  let : MeasurableSpace RationalField := spatialActionInfo E
  by_cases hi : i ∈ S
  · simpa only [exchangeFields,ite_eq_left hi] using (measurable_snd (α := RationalField)
      (β := RationalField))
  simpa only [exchangeFields,ite_eq_right hi] using (measurable_fst (α := RationalField)
    (β := RationalField))

theorem exchangeRoute_spatial (hE : IsCompact E) (hL : IsClosed L)
    (hτ : StrictMono τ) (S : Finset (Fin N)) (D : ℝ) :
    MeasurableSet[pairSpatialInfo E] (exchangeRoute τ S E L D) := by
  let : MeasurableSpace (RationalField × RationalField) := pairSpatialInfo E
  exact rowRoute_measurable hE hL hτ (Y₀ := fun i V => exchangeFields S V i)
    (fun i _ h => exchangeFields_spatial E S i h) D

end FPP3
