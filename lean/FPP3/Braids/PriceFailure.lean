module

public import FPP3.Braids.PriceSeparation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A measurable representative of the simultaneous stability failure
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
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}
variable {Z₁ : Ω → RationalField} {Z₂ : Ω → BraidSlice}
variable {g₀ : BraidSlice} {z₀ z₁ : PriceTrial}
variable {C₀ : Set (RationalTrajectory × RationalTrajectory)}


abbrev MissedInterval (a b : ℚ) (ℓ : ℝ) :=
  {z : ℚ × ℚ × ℚ // a ≤ z.1 ∧ z.2.1 ≤ b ∧ ℓ ≤ (z.2.1:ℝ)-z.1 ∧ 0 < z.2.2}

def priceFailure (a b : ℚ) (B D H τ₀ δ ℓ : ℝ) (X : RationalField)
    (g₀ : BraidSlice) : Prop :=
  (∃ i : Icc a b, pricePair a b B D H τ₀ (pointApart i.val δ) X g₀) ∨
  (∃ i : MissedInterval a b ℓ, pricePair a b B D H τ₀
    {z | RationalGraphGap i.val.1 i.val.2.1 i.val.1 i.val.2.1 i.val.2.2 z.1 z.2} X g₀)

theorem priceFailure_measurable (hab : a < b) (hB : B ≤ D) (H τ₀ δ ℓ : ℝ)
    (h₁ : ∀ A : Set RationalField, MeasurableSet[interiorInfo a b (closedBall 0 D)] A →
      MeasurableSet (Z₁ ⁻¹' A)) (h₂ : Measurable Z₂) :
    MeasurableSet {ω | priceFailure a b B D H τ₀ δ ℓ (Z₁ ω) (Z₂ ω)} := by
  unfold priceFailure
  rw [ofPred_or,ofPred_exists,ofPred_exists]
  exact (MeasurableSet.iUnion fun _ =>
    pricePair_measurable hab hB H τ₀ (pointApart_closed _ _) h₁ h₂).union
      (MeasurableSet.iUnion fun _ =>
        pricePair_measurable hab hB H τ₀ (rationalGraphGap_closed _ _ _ _ _) h₁ h₂)

theorem priceFailure_iff (hg : GlobalEnvelope X) (hab : a ≤ b) (hℓ : 0 < ℓ) :
    priceFailure a b B D H τ₀ δ ℓ X g₀ ↔ ¬ PriceStable X a b g₀ B D H τ₀ δ ℓ := by
  constructor
  · intro h hs
    rcases h with ⟨i,hi⟩|⟨⟨⟨c,d,q⟩,hc,hd,ht,hq⟩,hi⟩
    · obtain ⟨w,z,hw,hz,h₁,h₂,he⟩ := (pointApart_iff hg hab i.property).mp hi
      exact he.not_gt ((hs w z hw hz h₁ h₂).1 i i.property)
    obtain ⟨w,z,hw,hz,h₁,h₂,he⟩ := (graphApart_iff hg hab hc hd).mp hi
    exact (hs w z hw hz h₁ h₂).2 c d hc hd ht (he.disjoint (by exact_mod_cast hq))
  intro h
  by_contra hf
  apply h
  intro w z hw hz h₁ h₂
  constructor
  · intro l hl
    by_contra! hh
    exact hf (.inl ⟨⟨l,hl⟩,(pointApart_iff hg hab hl).mpr ⟨w,z,hw,hz,h₁,h₂,hh⟩⟩)
  intro c d hc hd ht he
  have hcd : c ≤ d := by exact_mod_cast sub_nonneg.mp (hℓ.le.trans ht)
  have hh := Icc_subset_Icc hc hd
  have hw' : TracksIn c d B w := fun _ hl => hw.1 _ (hh hl)
  have hz' : TracksIn c d B z := fun _ hl => hz.1 _ (hh hl)
  obtain ⟨η,hη,hg'⟩ := disjoint_graph_gap hcd hcd hw' hz' he
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn hη
  refine hf (.inr ⟨⟨(c,d,q),hc,hd,ht,by exact_mod_cast hq⟩,?_⟩)
  exact (graphApart_iff hg hab hc hd).mpr ⟨w,z,hw,hz,h₁,h₂,hg'.mono hq'.le⟩

end FPP3
