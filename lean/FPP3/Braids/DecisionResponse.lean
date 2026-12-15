module

public import FPP3.Braids.DecisionScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise site identities on successful pairs of conditional samples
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
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}
variable {κ L' : Kernel RationalField RationalField} {F : RationalField → ProfilePair}
    {D'₀ B'₀ : Set RationalField} {W' T' : ℝ}
variable {P₃ P₄ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
    {o₀ : MeshSite ν (1/5) n}


theorem DecisionScale.swap_response (h : DecisionScale ν C Z ℓ s (meshSiteTime o₀) (meshSitePoint o₀) k W R T B D)
    (hν : MomentLimit ν) (ha : InShell (meshSiteTime o₀) k a b) (hB : 0 ≤ B)
    (p e₀ : BraidSpace) (d R₀ : ℝ) (P₃ P₄ : RationalField → RationalTrajectory) :
    let t := meshSiteTime o₀
    let z := meshSitePoint o₀
    let κ := bandRenewal ν a b z R₀
    let F := profileCode ℓ p s z R
    let A := decisionInput ν C Z t z k
    let U := decisionGood ν C Z ℓ p s t z k W R T
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ᵐ Y ∂(κ X),
      ((X,Y) ∈ swapRelation F A U ↔ (Y,X) ∈ swapRelation F A U) ∧
      ((X,Y) ∈ swapRelation F A U →
        MeshWinner ν n ℓ p d B P₃ P₄ o₀ X → MeshWinner ν n ℓ p d B P₃ P₄ o₀ Y →
        meshSigned ν n ℓ p e₀ d B P₃ P₄ o₀ X = -meshSigned ν n ℓ p e₀ d B P₃ P₄ o₀ Y) := by
  have hh := h.cuts hν p
  obtain ⟨hC,hZ,hℓ,hs,hst,_,hd,_,hR,_,_,_⟩ := h
  have he := ha.2.trans hd
  let z := meshSitePoint o₀
  let F := profileCode ℓ p s z R
  let E := (ball z R₀)ᶜ
  have hv := exterior_renewal hν a b (isOpen_ball (x:=z) (ε:=R₀)).isClosed_compl
  filter_upwards [hh,hv,renewal_lift (exteriorInfo_le a b E) hh] with X hx hu hu'
  filter_upwards [hu,hu'] with Y ht hy
  have h₁ := ha.reversible (ν:=ν) ht.2.1 hC hZ F ℓ p z s W R T
  refine ⟨h₁,?_⟩
  intro H hX hY
  have h₂ := (h₁.mp H).1.1
  have h₃ := (profileCode_shift hX.regular hY.regular (zero_le_one.trans hℓ)
    (p₁:=p) (s:=s) (z:=z) (π₀:=swapPerm) hR).mpr H.2.2.symm
  exact h₃.site_swap hX hY hℓ hB hs hst.le (ht.2.1.future he)
    (hx H.1.1 H.1.2) (hy h₂ H.2.1) e₀

theorem DecisionScale.copy_response (h : DecisionScale ν C Z ℓ s (meshSiteTime o₀) (meshSitePoint o₀) k W R T B D)
    (hν : MomentLimit ν) (ha : InShell (meshSiteTime o₀) k a b) (hB : 0 ≤ B)
    (p e₀ : BraidSpace) (d R₀ : ℝ) (P₃ P₄ : RationalField → RationalTrajectory) :
    let t := meshSiteTime o₀
    let z := meshSitePoint o₀
    let κ := bandRenewal ν a b z R₀
    let F := profileCode ℓ p s z R
    let A := decisionInput ν C Z t z k
    let U := decisionGood ν C Z ℓ p s t z k W R T
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ᵐ Y ∂(κ X),
      (X,Y) ∈ copyRelation F A U → Y ∈ A ∧ κ X = κ Y ∧
      (MeshWinner ν n ℓ p d B P₃ P₄ o₀ X → MeshWinner ν n ℓ p d B P₃ P₄ o₀ Y →
        (∀ i, ThroughSite X ℓ (familyCenter p i) t z (30*B) D) →
        meshMass ν n ℓ p e₀ d B P₃ P₄ o₀ X = meshMass ν n ℓ p e₀ d B P₃ P₄ o₀ Y) := by
  have hh := h.cuts hν p
  obtain ⟨hC,hZ,hℓ,hs,hst,_,hd,_,hR,_,_,hg⟩ := h
  have he := ha.2.trans hd
  let z := meshSitePoint o₀
  let F := profileCode ℓ p s z R
  let E := (ball z R₀)ᶜ
  have hv := exterior_renewal hν a b (isOpen_ball (x:=z) (ε:=R₀)).isClosed_compl
  filter_upwards [hν.1.unit_budget,hv,renewal_lift (exteriorInfo_le a b E) hh,
    renewal_law (ν : Measure RationalField) (exteriorInfo_le a b E)] with X hx hu hu' hm
  filter_upwards [hu,hu',hm] with Y ht hy hm' H
  have h₂ := ha.replacement ht.2.1 hC hZ H.1 H.2.1
  refine ⟨h₂,hm',?_⟩
  intro hX hY hD
  have h₃ := (profileCode_shift hX.regular hY.regular (zero_le_one.trans hℓ)
    (p₁:=p) (s:=s) (z:=z) (π₀:=directPerm) hR).mpr H.2.2.symm
  have h₄ := (hg X ⟨hX.regular,hx⟩ H.1).2
  exact h₃.site_copy hX hY hℓ hB hs hst.le (ht.2.1.future he)
    (fun i => h₄ _ (hD i)) (hy h₂ H.2.1) e₀

end FPP3
