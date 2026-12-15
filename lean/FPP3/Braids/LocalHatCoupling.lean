module

public import FPP3.Braids.SlabProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common-exterior coupling preserving two separated families of actions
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


abbrev FieldTriple := RationalField × RationalField × RationalField

def LocalPair (ν : ProbabilityMeasure RationalField) (N j : ℕ) (Q : Measure FieldTriple) : Prop :=
  MeasurePreserving Prod.fst Q (ν : Measure RationalField) ∧
  MeasurePreserving Prod.snd Q (hatCopies ν N j)

theorem LocalPair.left {Q : Measure FieldTriple} (h : LocalPair ν N j Q) :
    MeasurePreserving (fun z => z.2.1) Q (ν : Measure RationalField) :=
  (sharedLaw_first (ν : Measure RationalField) (hatExterior_measurable N j)).comp h.2

theorem LocalPair.right {Q : Measure FieldTriple} (h : LocalPair ν N j Q) :
    MeasurePreserving (fun z => z.2.2) Q (ν : Measure RationalField) :=
  (sharedLaw_second (ν : Measure RationalField) (hatExterior_measurable N j)).comp h.2

theorem LocalPair.agreement {Q : Measure FieldTriple} (h : LocalPair ν N j Q) :
    ∀ᵐ z ∂Q, hatExterior N j z.2.1 = hatExterior N j z.2.2 :=
  h.2.quasiMeasurePreserving.ae
    (sharedLaw_agreement (ν : Measure RationalField) (hatExterior_measurable N j))

theorem local_hat_coupling (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (h₁ : IsClosed E₁) (h₂ : IsClosed E₂) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    ∃ Q : Measure FieldTriple, LocalPair ν N j Q ∧
      ∀ᵐ z ∂Q, SameLocalHat N j E₁ z.1 z.2.1 ∧ SameLocalHat N j E₂ z.1 z.2.2 := by
  obtain ⟨Q,hq,hr,he⟩ := projected_coupling (jointPanel_measurable hN hj h₁ h₂)
    (splitPanel_measurable hN hj h₁ h₂) (slab_product hν hN hj h₁ h₂ hδ hd)
  have hm : LocalPair ν N j Q := ⟨hq,hr⟩
  refine ⟨Q,hm,?_⟩
  filter_upwards [he,hm.agreement] with z hz ht
  have ha : hatExterior N j z.1 = hatExterior N j z.2.1 := congrArg Prod.fst hz
  exact ⟨⟨ha,congrArg Prod.fst (congrArg Prod.snd hz)⟩,
    ⟨ha.trans ht,congrArg Prod.snd (congrArg Prod.snd hz)⟩⟩

end FPP3
