module

public import FPP3.Braids.EntranceCatalogue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable exterior selection among countably many covers
-/

public section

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
variable {Ω : Type*} [MeasurableSpace Ω] {G : Ω → RationalField} {F V : Ω → ℝ}
variable {J : Ω → RationalTrajectory → Prop} {L : Set RationalTrajectory}


theorem measurable_entrance_subset {g : Ω → BraidSpace → ℝ} {F : Ω → ℝ}
    (hg : ∀ x, Measurable (fun ω => g ω x)) (hF : Measurable F) (R d₀ : ℝ)
    (hs : IsOpen S) : MeasurableSet {ω | entranceGate (g ω) (F ω) R d₀ ⊆ S} := by
  let L := closedBall (0:BraidSpace) R ∩ Sᶜ
  have he : {ω | entranceGate (g ω) (F ω) R d₀ ⊆ S} =
      {ω | ∃ x ∈ L, x ∈ entranceGate (g ω) (F ω) R d₀}ᶜ := by
    ext ω
    constructor
    · exact fun h ⟨_,hx,hh⟩ => hx.2 (h hh)
    intro h x hx
    by_contra hn
    exact h ⟨x,⟨by rw [mem_closedBall,dist_zero_right]; exact hx.1,hn⟩,hx⟩
  rw [he]
  exact ((entranceGate_observation hg hF R d₀ continuous_id L).measurable
    ((isCompact_closedBall _ _).inter_right hs.isClosed_compl)).compl

theorem familyGate_cover_exterior (N j : ℕ) (ℓ : ℝ) (p q : BraidSpace)
    (c₀ R d₀ : ℝ) (I : Finset ℕ) :
    MeasurableSet[hatExteriorInfo N j]
      {X | familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀ ⊆ innerCover d₀ I} :=
  @measurable_entrance_subset _ RationalField (hatExteriorInfo N j)
    (fun X => entranceDelay X ℓ p q (hatTime N (j-1))) (fun _ => c₀)
    (entranceDelay_exterior N j ℓ p q) measurable_const R d₀ (innerCover_open d₀ I)

theorem measurable_first_cover {A : ℕ → Set Ω} (ha : ∀ i, MeasurableSet (A i)) :
    ∃ k : Ω → ℕ, Measurable k ∧ ∀ x, (∃ i, x ∈ A i) → x ∈ A (k x) := by
  classical
  have hh : MeasurableSet {x | ∃ i, x ∈ A i} := by
    rw [Set.ofPred_exists]
    exact MeasurableSet.iUnion ha
  have he (x : Ω) : ∃ n : ℕ, x ∈ A n ∨ ¬∃ i, x ∈ A i := by
    by_cases h : ∃ i, x ∈ A i
    · obtain ⟨i,hi⟩ := h
      exact ⟨i,Or.inl hi⟩
    exact ⟨0,Or.inr h⟩
  exact ⟨fun x => Nat.find (he x),measurable_find he (fun i => (ha i).union hh.compl),
    fun x h => (Nat.find_spec (he x)).resolve_right (not_not.mpr h)⟩

end FPP3
