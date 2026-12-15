module

public import FPP3.Braids.LoweringOffers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional probability of reaching a target by predictable changes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {ν : ProbabilityMeasure RationalField} {R : ProbabilityMeasure (RationalField × RationalField)}
    {A B D G F : Set RationalField} {δ p q s t u v : ℝ} {E E₁ E₂ E₃ : Set BraidSpace}
    {X Y Z : RationalField}
variable {N i : ℕ} {a b : ℕ → ℝ} {U : ℕ → Set RationalField}
    {A₀ B₀ : ℕ → Bool → Set RationalField} {V W : ℕ → Set BraidSpace}


noncomputable def loweringMass (p : ℝ) (N : ℕ) : ℝ := 4/5 * (p/2)^N

theorem loweringMass_pos (hp : 0 < p) (N : ℕ) : 0 < loweringMass p N := by
  unfold loweringMass
  positivity

theorem lower_after_change {a c d : ℝ} (hp : 0 < p)
    (hx : 1 ≤ a+d) (ha : a ≤ 1/10) (hq : N*q ≤ 1/10)
    (he : d ≤ N*q + (2/p)^N * c) : loweringMass p N ≤ c := by
  have ht : 4/5 ≤ (2/p)^N * c := by linarith
  unfold loweringMass
  rw [← inv_div (2:ℝ) p,inv_pow,← div_eq_mul_inv,div_le_iff₀ (by positivity),mul_comm c]
  exact ht

def OffersForce (ν : ProbabilityMeasure RationalField) (s t : ℝ) (E : Set BraidSpace)
    (L : RationalField → RationalField → Prop) (p : ℝ) (X : RationalField) : Prop :=
  let Q := renewal (ν : Measure RationalField) (exteriorInfo_le s t E) X
  ∀ C G, Q.real C ≤ 1/10 →
    (∀ Y Z, Y ∉ C → TypicalField Y →
      SameTimeExterior s t X Y → SameSpatialActions E X Y → L Y Z → Z ∈ G) →
    p ≤ Q.real G

theorem OfferedLowerings.force (h : OfferedLowerings ν s t E₃ N a b V W U A₀ B₀ p q)
    (hν : MomentLimit ν) (hp : 0 < p) (hq : N*q ≤ 1/10) (hE : IsClosed E₃) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      OffersForce ν s t E₃ (offeredPath N a b V U A₀ B₀) (loweringMass p N) X := by
  have hu : ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le s t E₃) X),
        TypicalField Y := by
    refine Measure.ae_ae_of_ae_comp ?_
    rw [renewal_stationary]
    exact hν.1.regular.and hν.1.unit_budget
  filter_upwards [h.bound hν hp,exterior_renewal hν s t hE,hu] with X hb hx ht
  intro C G hc hg
  let Q := renewal (ν : Measure RationalField) (exteriorInfo_le s t E₃) X
  let T := {Y | Y ∉ C ∧ TypicalField Y ∧ SameTimeExterior s t X Y ∧ SameSpatialActions E₃ X Y}
  have hw : C ∪ T =ᵐ[Q] univ := by
    filter_upwards [hx,ht] with Y hy hy'
    exact propext ⟨fun _ => trivial,fun _ => or_iff_not_imp_left.mpr
      fun hm => ⟨hm,hy',hy.2⟩⟩
  have hl : 1 ≤ Q.real C + Q.real T :=
    le_trans (le_of_eq (probReal_univ.symm.trans (measureReal_congr hw).symm))
      (measureReal_union_le _ _)
  exact lower_after_change hp hl hc hq
    (hb T G (fun Y hY Z hZ => hg Y Z hY.1 hY.2.1 hY.2.2.1 hY.2.2.2 hZ))

end FPP3
