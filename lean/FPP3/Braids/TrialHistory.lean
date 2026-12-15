module

public import FPP3.Braids.DecisionWeights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The site estimates hold for arbitrary functions of all sufficiently earlier decisions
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
variable {Pₐ : ℕ} {S₀' : Finset ℕ}


theorem DecisionSpacing.earlier (h : DecisionSpacing ν D₄ m Pₐ) (hν : MomentLimit ν)
    (hC : 0 ≤ C) (hZ : 0 ≤ Z)
    (hS : ∀ j ∈ S, (S' j:ℝ) ∈ Ioc (dyadicSize (j+1)) (dyadicSize j))
    (hk : k ∈ S) (i : Fin N) (t : ℚ) (z p₁ : BraidSpace) (ℓ J ε : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ᵐ Y ∂(incomingKernel ν (S' k) t z k N D₄ i X),
      X ∈ ownShell ν C Z t z k → Y ∈ ownShell ν C Z t z k →
      EarlierWeights (N:=N) (swapWeight ν C Z ℓ p₁ t z D₄ J ε m S')
        (copyWeight ν C Z ℓ p₁ t z D₄ J ε m S') S Pₐ k X Y := by
  have hh := nested_ae_all fun j : ℕ => nested_ae_all fun hj : j ∈ S =>
    nested_ae_all fun hj' : j+Pₐ ≤ k =>
      nested_ae_all fun l => h.prior hν hC hZ hj' (hS j hj) (hS k hk) l i t z p₁ ℓ J ε
  filter_upwards [hh] with X hx
  filter_upwards [hx] with Y hy h₁ h₂
  exact fun j hj hj' l => hy j hj hj' l h₁ h₂

theorem DecisionSpacing.trial (h : DecisionSpacing ν D₄ m Pₐ)
    (hν : MomentLimit ν) (hB : 0 ≤ B)
    (hd : 0 ≤ d) (hw : Measurable P₃) (hw' : Measurable P₄)
    (hU : MeasurableSet U') (hV : MeasurableSet V')
    (hh : ∀ X, X ∉ U' → MeshWinner ν n ℓ p₁ d B P₃ P₄ o₀ X)
    (hv : ∀ X, X ∉ V' → 0 < meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀ X →
      ∀ i, ThroughSite X ℓ (familyCenter p₁ i) (meshSiteTime o₀) (meshSitePoint o₀) (30*B) D)
    (hUV : U' ⊆ V')
    (hS : ∀ j ∈ S, (S' j:ℝ) ∈ Ioc (dyadicSize (j+1)) (dyadicSize j))
    (hk : k ∈ S) (hc : DecisionScale ν C Z ℓ (decisionCut (meshSiteTime o₀) k m) (meshSiteTime o₀)
      (meshSitePoint o₀) k (localWidth ν (S' k)) (J*localWidth ν (S' k))
      (ε*localGauge ν (S' k)) B D) (i : Fin N) :
    let f := meshSigned ν n ℓ p₁ e₀ d B P₃ P₄ o₀
    let g := meshMass ν n ℓ p₁ e₀ d B P₃ P₄ o₀
    let e := (∫ X in V', g X ∂(ν : Measure RationalField)) +
      2*massCeiling n d B*(ν : Measure RationalField).real U'
    let P := swapWeight (N:=N) ν C Z ℓ p₁ (meshSiteTime o₀) (meshSitePoint o₀) D₄ J ε m S'
    let Q := copyWeight (N:=N) ν C Z ℓ p₁ (meshSiteTime o₀) (meshSitePoint o₀) D₄ J ε m S'
    WeightedTrial (ν : Measure RationalField) f g e (EarlierWeights P Q S Pₐ k) (P k i) (Q k i) := by
  have hr : 0 < S' k := by exact_mod_cast (dyadicSize_pos _).trans (hS k hk).1
  have h₁ := h.earlier hν hc.1 hc.2.1 hS hk i (meshSiteTime o₀) (meshSitePoint o₀) p₁ ℓ J ε
  exact hc.trial hν (incoming_in_shell hr (hS k hk) _ i) hB hd hw hw' hU hV hh hv hUV h₁

end FPP3
