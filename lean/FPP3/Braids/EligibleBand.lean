module

public import FPP3.Braids.IncomingFace
public import FPP3.Braids.BandExhaustion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional connection chances on one chosen band
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}


noncomputable def bandRenewal (ν : ProbabilityMeasure RationalField) (a b : ℚ)
    (z : BraidSpace) (R : ℝ) :=
  renewal (ν : Measure RationalField) (exteriorInfo_le a b (ball z R)ᶜ)

def EligibleBand (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (r a b : ℚ) (z : BraidSpace) (R σ D₄ M H D δ η ε p₀ : ℝ) : Prop :=
  let W := localWidth ν r
  let Q := localGauge ν r
  ∃ S₀, D*Q ≤ S₀ ∧
    ∀ x₀ y₀, SpacedPair z (R*W) (σ*W) x₀ → SpacedPair z (R*W) (σ*W) y₀ →
    ∀ π₀ : Equiv.Perm Bool, ∀ ω : Bool → ℝ, (∀ p, |ω p| ≤ D*Q) →
      BandSuccess (bandRenewal ν a b z (D₄*W) X) p₀ X a b z (D₄*W) r M Q
        x₀ (y₀ ∘ π₀) S₀ (H*Q) (δ*(r:ℝ)) (η*W) (ε*Q) ω

theorem BandConnections.alarm
    (h : BandConnections ν r a b z R σ D₄ M H D δ η ε p₀ ξ) :
    ∃ A : Set RationalField, MeasurableSet[bandInfo a b] A ∧
      (ν : Measure RationalField).real A ≤ ξ ∧
      ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A →
        EligibleBand ν X r a b z R σ D₄ M H D δ η ε p₀ := by
  obtain ⟨A,hA,hp,S,hS,hh⟩ := h
  exact ⟨A,hA,hp,hh.mono fun _ hx hX => ⟨S,hS,hx hX⟩⟩

def EligibleShell (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (r t : ℚ) (z : BraidSpace) (k N : ℕ) (R σ D₄ M H D δ η ε p₀ : ℝ) : Prop :=
  ∀ i : Fin N, EligibleBand ν X r (incomingFace r t k N i.val)
    (incomingFace r t k N (i.val+1)) z R σ D₄ M H D δ η ε p₀

theorem eligible_shell_alarm (hN : 0 < N) (hr : 0 < r)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k))
    (h : ∀ i : Fin N, BandConnections ν r (incomingFace r t k N i.val)
      (incomingFace r t k N (i.val+1)) z R σ D₄ M H D δ η ε p₀ (ξ/N)) :
    ∃ A : Set RationalField,
      MeasurableSet[bandInfo (shellStart t true k) (shellStop t true k)] A ∧
      (ν : Measure RationalField).real A ≤ ξ ∧
      ∀ᵐ X ∂(ν : Measure RationalField), X ∉ A →
        EligibleShell ν X r t z k N R σ D₄ M H D δ η ε p₀ := by
  choose A hA hp he using fun i => (h i).alarm
  refine ⟨⋃ i, A i,MeasurableSet.iUnion fun i => ?_,?_,?_⟩
  · exact bandInfo_mono (incomingFace_shell hr hk t hN i.isLt.le).1
      (incomingFace_shell hr hk t hN i.isLt).2 _ (hA i)
  · refine (finite_failure_union Subset.rfl hp).trans_eq ?_
    rw [Fintype.card_fin,mul_div_cancel₀ _ (by positivity)]
  filter_upwards [ae_all_iff.mpr he] with X hx
  exact fun hX i => hx i (fun hi => hX (mem_iUnion.mpr ⟨i,hi⟩))

end FPP3
