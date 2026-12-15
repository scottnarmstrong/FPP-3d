module

public import FPP3.Braids.ReliableChange
public import FPP3.Braids.StrengthHistory
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Predictable local changes on disjoint boxes in a common exterior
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


def LoweringOffer (ν : ProbabilityMeasure RationalField) (s t : ℝ) (E₃ : Set BraidSpace)
    (u v : ℝ) (E E₂ : Set BraidSpace) (A B : Set RationalField) (p q : ℝ) : Prop :=
  p ≤ (ν : Measure RationalField).real A ∧
  (ν : Measure RationalField).real B ≤ q * (ν : Measure RationalField).real A ∧
  (∃ R, LocalLowering ν A u v E R) ∧
  (∃ E₁, MeasurableSet[interiorInfo u v E₁] A ∧ MeasurableSet[interiorInfo u v E₁] B ∧
    ∃ δ > 0, ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) ∧
  IsClosed E₂ ∧ exteriorInfo s t E₃ ≤ exteriorInfo u v E₂ ∧
  exteriorInfo u v E₂ ≤ exteriorInfo u v E

def OfferedLowerings (ν : ProbabilityMeasure RationalField) (s t : ℝ) (E₃ : Set BraidSpace)
    (N : ℕ) (a b : ℕ → ℝ) (V W : ℕ → Set BraidSpace) (U : ℕ → Set RationalField)
    (A₀ B₀ : ℕ → Bool → Set RationalField) (p q : ℝ) : Prop :=
  (∀ i < N, ∀ l, LoweringOffer ν s t E₃ (a i) (b i) (V i) (W i) (A₀ i l) (B₀ i l) p q) ∧
  (∀ i j, i ≤ j → j < N → MeasurableSet[exteriorInfo (a j) (b j) (W j)] (U i)) ∧
  (∀ i j, i < j → j < N → ∀ l, MeasurableSet[exteriorInfo (a j) (b j) (W j)] (A₀ i l))

def offeredPath (N : ℕ) (a b : ℕ → ℝ) (V : ℕ → Set BraidSpace)
    (U : ℕ → Set RationalField) (A₀ B₀ : ℕ → Bool → Set RationalField) :
    RationalField → RationalField → Prop :=
  StrengthPath (fun j => chooseStrength (U j)
    (fun l => ReliableChange (A₀ j l) (B₀ j l) (a j) (b j) (V j))) 0 N

theorem OfferedLowerings.bound (h : OfferedLowerings ν s t E₃ N a b V W U A₀ B₀ p q)
    (hν : MomentLimit ν) (hp : 0 < p) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      let Q := renewal (ν : Measure RationalField) (exteriorInfo_le s t E₃) X
      ∀ F G, (∀ Y ∈ F, ∀ Z, offeredPath N a b V U A₀ B₀ Y Z → Z ∈ G) →
        Q.real F ≤ N*q + (2/p)^N * Q.real G := by
  let M := fun j => exteriorInfo (a j) (b j) (W j)
  let J := fun j l => ReliableChange (A₀ j l) (B₀ j l) (a j) (b j) (V j)
  let κ := renewal (ν : Measure RationalField) (exteriorInfo_le s t E₃)
  have he : AdaptiveSequence (ν : Measure RationalField) κ (strengthHistory M N) N U A₀ J p q := by
    refine adaptive_of_history (fun i _ => exteriorInfo_le _ _ _) h.2.1 h.2.2 ?_
    intro i hi l D hD
    obtain ⟨hl,hf,⟨R,hR⟩,⟨E₁,hA,hB,δ,hδ,hd⟩,hE,ho,ht⟩ := h.1 i hi l
    exact hR.predictable hν hp hl hf hA hB hδ hd hE ho ht hD
  exact he.bound hp

end FPP3
