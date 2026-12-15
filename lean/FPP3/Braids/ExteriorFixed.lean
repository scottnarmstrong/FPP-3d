module

public import FPP3.Braids.FixedRenewal
public import FPP3.Braids.SplitRest
public import FPP3.Braids.BandIndependent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Earlier conditional laws of exterior observations survive a later update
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


theorem disjoint_band_info (hd : Disjoint (Ioo (s:ℝ) t) (Ioo (a:ℝ) b)) :
    bandInfo a b ≤ restInfo s t := (restInfo_restriction hd).comap_le

theorem exterior_fixed (hν : MomentLimit ν) (hab : a < b)
    (hd : Disjoint (Ioo (s:ℝ) t) (Ioo (a:ℝ) b))
    (hm : exteriorInfo s t E ≤ exteriorInfo u v E')
    (hA : MeasurableSet[exteriorInfo s t E] A) (E₁ : Set BraidSpace) :
    FixedConditional (ν : Measure RationalField)
      (renewal (ν : Measure RationalField) (exteriorInfo_le a b E₁))
      (renewal (ν : Measure RationalField) (exteriorInfo_le u v E')) A := by
  obtain ⟨B,hB,he⟩ := exteriorInfo_rest_ae hν hA a b
  refine FixedConditional.renewal_congr _ _ he ?_
  have h₁ : restInfo a b ≤ exteriorInfo a b E₁ := le_sup_left
  have h₂ : bandInfo a b ≤ exteriorInfo u v E' :=
    (disjoint_band_info hd).trans ((le_sup_left : restInfo s t ≤ exteriorInfo s t E).trans hm)
  refine FixedConditional.extend (inf_le_left.trans (exteriorInfo_le s t E))
    (bandInfo_le a b) ?_ hB
  intro D H hD hH
  exact FixedConditional.renewal_inter _ _ (h₁ _ hD.2) (hm _ hD.1)
    (FixedConditional.reduced (bandInfo_le a b) (restInfo_le a b) _ _ h₂
      (band_independent hν.1.1.2.2.2.2.2.1 hab) (fun _ h => exteriorInfo_split_ae hν h a b) hH)

theorem exterior_fixed_map {Ξ : Type*} [MeasurableSpace Ξ] [MeasurableSpace.CountablyGenerated Ξ]
    {F : RationalField → Ξ} (hν : MomentLimit ν) (hab : a < b)
    (hd : Disjoint (Ioo (s:ℝ) t) (Ioo (a:ℝ) b))
    (hm : exteriorInfo s t E ≤ exteriorInfo u v E')
    (hF : Measurable[exteriorInfo s t E] F) (E₁ : Set BraidSpace) :
    let κ := renewal (ν : Measure RationalField) (exteriorInfo_le a b E₁)
    ∀ᵐ X ∂(ν : Measure RationalField),
      ∀ᵐ Y ∂(renewal (ν : Measure RationalField) (exteriorInfo_le u v E') X),
        (κ X).map F = (κ Y).map F :=
  FixedConditional.map (exteriorInfo_le s t E) hF (fun _ hA => exterior_fixed hν hab hd hm hA E₁)

end FPP3
