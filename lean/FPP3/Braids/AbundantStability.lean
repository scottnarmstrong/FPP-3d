module

public import FPP3.Braids.MeasurableFailures
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Missing stable radii force a long failed chain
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


def StableRadii (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (ε ζ θ L M ℓ δ : ℝ) (p : BraidSpace)
    (R K Λ τ₁ τ₂ δ₁ δ₂ : ℝ) (o : MeshSite ν (1/5) n) (X : RationalField) :=
  ∃ J ⊆ S, (1-2*δ)*(S.card:ℝ) < J.card ∧
  ∀ j ∈ J, ReadyRadius ν n r₀ H₀ ε ζ θ L M ℓ p j o X ∧
    BothStable ν X ℓ p R K Λ τ₁ τ₂ δ₁ δ₂ (r₀ j) (meshCenter ν (r₀ j) o)

theorem sparse_good_count {P : ℕ → Prop} (_ht : T₁ ⊆ S)
    (hδ : 0 ≤ δ) (hS : δ₀*(n:ℝ) ≤ S.card)
    (hn : (1-δ)*(S.card:ℝ) < T₁.card)
    (h : ∀ J ⊆ T₁, (∀ j ∈ J, P j) → (J.card:ℝ) ≤ (1-2*δ)*(S.card:ℝ)) :
    ∃ J ⊆ T₁, δ*δ₀*(n:ℝ) ≤ J.card ∧ ∀ j ∈ J, ¬ P j := by
  classical
  have he := h (T₁.filter P) (Finset.filter_subset _ _) (fun _ hi => (Finset.mem_filter.mp hi).2)
  have hc : ((T₁.filter P).card:ℝ)+((T₁.filter (fun j => ¬P j)).card:ℝ) = T₁.card :=
    by exact_mod_cast T₁.card_filter_add_card_filter_not P
  refine ⟨T₁.filter (fun j => ¬P j),Finset.filter_subset _ _,?_,
    fun _ hj => (Finset.mem_filter.mp hj).2⟩
  linarith only [mul_le_mul_of_nonneg_left hS hδ,he,hc,hn]

theorem ActiveMarks.unstable (h : ActiveMarks ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ o₀ X)
    (hδ : 0 ≤ δ) (hS : δ₀*(n:ℝ) ≤ S.card)
    (hf : ¬StableRadii ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ o₀ X) :
    ∃ J ⊆ S, δ*δ₀*(n:ℝ) ≤ J.card ∧
    ∀ j ∈ J, ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ j o₀ X ∧
      X ∈ rowMarks ν ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀) j
        (meshCenter ν (r₀ j) o₀) ∧
      ¬BothStable ν X ℓ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ (r₀ j) (meshCenter ν (r₀ j) o₀) := by
  obtain ⟨T,hT,hn,hh⟩ := h
  let P (j : ℕ) := BothStable ν X ℓ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ (r₀ j) (meshCenter ν (r₀ j) o₀)
  obtain ⟨J,hJ,hj,he⟩ := sparse_good_count (P:=P) hT hδ hS hn
    (fun I hi hp => le_of_not_gt fun hu =>
      hf ⟨I,hi.trans hT,hu,fun j he => ⟨(hh j (hi he)).1,hp j he⟩⟩)
  exact ⟨J,hJ.trans hT,hj,fun j hr =>
    ⟨(hh j (hJ hr)).1,(hh j (hJ hr)).2,he j hr⟩⟩

end FPP3
