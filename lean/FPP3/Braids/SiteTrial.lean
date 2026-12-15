module

public import FPP3.Braids.DecisionResponse
public import FPP3.Braids.WeightedTrial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The actual signed site mass and the two matching weights satisfy the trial estimates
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
variable {Rel : RationalField → RationalField → Prop} {U' V' : Set RationalField}


theorem meshObservables_measurable (hw : Measurable P₃) (hw' : Measurable P₄)
    (ℓ : ℝ) (p e₀ : BraidSpace) (d B : ℝ) (o : MeshSite ν (1/5) n) :
    Measurable (meshSigned ν n ℓ p e₀ d B P₃ P₄ o) ∧
    Measurable (meshMass ν n ℓ p e₀ d B P₃ P₄ o) :=
  site_measurable measurable_id hw hw' _ _ _ _ _ _ _ _ _ _ _

theorem DecisionScale.trial (h : DecisionScale ν C Z ℓ s (meshSiteTime o₀) (meshSitePoint o₀) k W R T B D)
    (hν : MomentLimit ν) (ha : InShell (meshSiteTime o₀) k a b) (hB : 0 ≤ B)
    (hd : 0 ≤ d) (hw : Measurable P₃) (hw' : Measurable P₄)
    (hU : MeasurableSet U') (hV : MeasurableSet V')
    (hh : ∀ X, X ∉ U' → MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ X)
    (hv : ∀ X, X ∉ V' → 0 < meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X →
      ∀ i, ThroughSite X ℓ (familyCenter p₁ i) (meshSiteTime o₀) (meshSitePoint o₀) (30*B) D)
    (hUV : U' ⊆ V')
    (hR : ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(bandRenewal ν a b (meshSitePoint o₀) R₀ X),
      X ∈ ownShell ν C Z (meshSiteTime o₀) (meshSitePoint o₀) k →
      Y ∈ ownShell ν C Z (meshSiteTime o₀) (meshSitePoint o₀) k → Rel X Y) :
    let t := meshSiteTime o₀
    let z := meshSitePoint o₀
    let κ := bandRenewal ν a b z R₀
    let F := profileCode ℓ p₁ s z R
    let A := decisionInput ν C Z t z k
    let U := decisionGood ν C Z ℓ p₁ s t z k W R T
    let f := meshSigned ν n ℓ p₁ e₀ d B P₃ P₄ o₀
    let g := meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀
    let e := (∫ X in V', g X ∂(ν : Measure RationalField)) +
      2*massCeiling n d B*(ν : Measure RationalField).real U'
    WeightedTrial (ν : Measure RationalField) f g e Rel
      (swapChance κ F A U) (copyChance κ F A U) := by
  let t := meshSiteTime o₀
  let z := meshSitePoint o₀
  let κ := bandRenewal ν a b z R₀
  have he : ExchangeableKernel (ν : Measure RationalField) κ :=
    renewal_swap (ν : Measure RationalField) (exteriorInfo_le a b (ball z R₀)ᶜ)
  obtain ⟨hf,hg⟩ := meshObservables_measurable hw hw' ℓ p₁ e₀ d B o₀
  have hb := meshMass_bound hd hB ℓ p₁ e₀ P₃ P₄ o₀
  refine he.trial (profileCode_measurable _ _ _ _ _) (decisionInput_measurable _ _ _ _ _ _)
    (decisionGood_measurable _ _ _ _ _ _ _ _ _ _ _ _) hf hg hU hV
    (fun x => (hb x).1.trans (hb x).2) (fun x => ⟨(abs_nonneg _).trans (hb x).1,(hb x).2⟩)
    (massCeiling_nonneg hd hB n) ?_ ?_ ?_
  · filter_upwards [h.swap_response hν ha hB p₁ e₀ d R₀ P₃ P₄] with X hx
    filter_upwards [hx] with Y hy
    exact ⟨hy.1,fun hs hx' hy' => hy.2 hs (hh X hx') (hh Y hy')⟩
  · filter_upwards [h.copy_response hν ha hB p₁ e₀ d R₀ P₃ P₄] with X hx
    filter_upwards [hx] with Y hy hs
    obtain ⟨h₁,h₂,h₃⟩ := hy hs
    exact ⟨h₁,h₂,fun hx' hp hy' => h₃ (hh X (fun h => hx' (hUV h))) (hh Y hy') (hv X hx' hp)⟩
  filter_upwards [hR] with X hx
  filter_upwards [hx] with Y hy hA hY
  exact hy (decisionInput_own hA) hY.1

end FPP3
