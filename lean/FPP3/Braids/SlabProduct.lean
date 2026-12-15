module

public import FPP3.Braids.LocalHatAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separated action codes have the conditional product law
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}


theorem slabCode_independent (hν : RationalSpatialIndependence ν) (hab : a < b)
    (h₁ : IsClosed E₁) (h₂ : IsClosed E₂) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    IndepFun (slabCode a b E₁) (slabCode a b E₂) (ν : Measure RationalField) := by
  refine indepFun_iff_measure_inter_preimage_eq_mul.mpr fun A B ha hb => ?_
  exact ((indep_iff_forall_indepSet _).mp (hν E₁ E₂ δ hδ hd) _ _
    (slabCode_spatial hab h₁ ha) (slabCode_spatial hab h₂ hb)).measure_inter_eq_mul

noncomputable def hatCopies (ν : ProbabilityMeasure RationalField) (N j : ℕ) :
    Measure (RationalField × RationalField) :=
  sharedLaw (ν : Measure RationalField) (hatExterior_measurable N j)

instance hatCopies_probability (ν : ProbabilityMeasure RationalField) (N j : ℕ) :
    IsProbabilityMeasure (hatCopies ν N j) := by
  unfold hatCopies
  infer_instance

abbrev HatPanel := (RationalField × RationalField) × SlabCode × SlabCode

noncomputable def splitPanel (N j : ℕ) (E₁ E₂ : Set BraidSpace)
    (z : RationalField × RationalField) : HatPanel :=
  (hatExterior N j z.1,slabCode (hatTime N (j-1)) (hatTime N (j+1)) E₁ z.1,
    slabCode (hatTime N (j-1)) (hatTime N (j+1)) E₂ z.2)

noncomputable def jointPanel (N j : ℕ) (E₁ E₂ : Set BraidSpace) (X : RationalField) : HatPanel :=
  splitPanel N j E₁ E₂ (X,X)

theorem splitPanel_measurable (hN : 0 < N) (hj : j ≤ N) (h₁ : IsClosed E₁) (h₂ : IsClosed E₂) :
    Measurable (splitPanel N j E₁ E₂) := by
  have ht := (hatTime_cut hN hj).2.2
  exact ((hatExterior_measurable N j).comp measurable_fst).prodMk
    (((slabCode_measurable ht h₁).comp measurable_fst).prodMk
      ((slabCode_measurable ht h₂).comp measurable_snd))

theorem jointPanel_measurable (hN : 0 < N) (hj : j ≤ N) (h₁ : IsClosed E₁) (h₂ : IsClosed E₂) :
    Measurable (jointPanel N j E₁ E₂) :=
  (splitPanel_measurable hN hj h₁ h₂).comp (measurable_id.prodMk measurable_id)

theorem slab_product (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (h₁ : IsClosed E₁) (h₂ : IsClosed E₂) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    (ν : Measure RationalField).map (jointPanel N j E₁ E₂) =
      (hatCopies ν N j).map (splitPanel N j E₁ E₂) := by
  have ht := (hatTime_cut hN hj).2.2
  have hm := slabCode_measurable ht h₁
  have hn := slabCode_measurable ht h₂
  exact sharedLaw_observations (hatExterior_measurable N j) hm hn
    (hatExterior_observations hν.1.2.2.2.2.2.1 hN hj (hm.prodMk hn)
      (fun X => Prod.ext (slabCode_restrict _ _ _ X) (slabCode_restrict _ _ _ X)))
    (slabCode_independent hν.2.1 ht h₁ h₂ hδ hd)

end FPP3
