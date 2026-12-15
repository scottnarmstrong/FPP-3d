module

public import FPP3.Braids.UnstableEdge
public import FPP3.Braids.CoarseFailureMass
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Borel detection of failed chains on the fixed catalogue
-/

public section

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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}


theorem measurableSet_largeChain {Ω ι κ : Type*} [MeasurableSpace Ω]
    {f : ℕ → ι → κ} {H : ℕ → κ → Set Ω} {J : ℕ → κ → ℕ → κ → Set Ω}
    {V : ι → Set Ω} {o : ι} (hV : MeasurableSet (V o))
    (hH : ∀ i ∈ S, MeasurableSet (H i (f i o)))
    (hJ : ∀ i ∈ S, ∀ j ∈ S, i+Pₐ ≤ j → MeasurableSet (J i (f i o) j (f j o))) :
    MeasurableSet (largeChain f H J V S Pₐ n α o) := by
  have he : largeChain f H J V S Pₐ n α o =
      ⋃ T : Finset ℕ, ⋃ _ : T ⊆ S, ⋃ _ : α*(n:ℝ) ≤ T.card,
        V o ∩ ((⋂ i ∈ T, H i (f i o)) ∩
        (⋂ i ∈ T, ⋂ j ∈ T, ⋂ _ : i+Pₐ ≤ j, J i (f i o) j (f j o))) := by
    ext x
    simp only [largeChain,mem_ofPred_eq,ChainWitness,mem_iUnion,mem_inter_iff,mem_iInter]
    constructor
    · rintro ⟨T,ht,hh,hw⟩
      exact ⟨T,ht,hh,hw⟩
    rintro ⟨T,ht,hh,hw⟩
    exact ⟨T,ht,hh,hw⟩
  rw [he]
  refine MeasurableSet.iUnion fun T => MeasurableSet.iUnion fun ht =>
    MeasurableSet.iUnion fun _ => hV.inter (MeasurableSet.inter ?_ ?_)
  · exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun hi => hH i (ht hi)
  exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun hi =>
    MeasurableSet.iInter fun j => MeasurableSet.iInter fun hj =>
    MeasurableSet.iInter fun hij => hJ i (ht hi) j (ht hj) hij

theorem measurableSet_failedChain (hs : SmallFailures ν S r₀ H₀ M₁ ξ)
    (ℓ : ℝ) (p : BraidSpace) (B c : ℝ) (K₁ : ℕ → ℝ)
    (Pₐ : ℕ) (α R c₁ : ℝ) (r : ℚ) (H K : ℝ) (o : MeshSite ν (1/5) n) :
    MeasurableSet (failedChain ν n ℓ p B c r₀ H₀ K₁ M₁ S Pₐ α R c₁ r H K o) := by
  unfold failedChain
  refine measurableSet_largeChain ?_ ?_ ?_
  · exact markExterior_le _ _ _ _ _ (measurableSet_probableMark _ _ _ _ _ _ _ _ _ _ _)
  · intro i hi
    exact markExterior_le _ _ _ _ _ (measurableSet_probableMark _ _ _ _ _ _ _ _ _ _ _)
  intro i hi j hj hij
  exact markExterior_le _ _ _ _ _
    (measurableSet_probableJoint _ _ _ _ _ _ _ _ _ _ (hs _ hi _).1 _)

end FPP3
