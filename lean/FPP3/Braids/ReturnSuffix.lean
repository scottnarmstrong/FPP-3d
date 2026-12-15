module

public import FPP3.Braids.RestoredPrices
public import FPP3.Braids.WrongEntrance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An old near optimizer carrying the entire unchanged suffix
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
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}


def ReturnedSuffix (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (b t : ℚ)
    (w : RationalTrajectory) (K : ℝ) : Prop :=
  ∃ v, FreeNear X ℓ p K v ∧ v t = w t ∧ (Icc b 1).EqOn w v

theorem BandRestore.return_suffix (h : BandRestore Y X a b r C Q)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hr : 0 < r) (ht : 0 ≤ t) (hb : b ≤ 1) (ht' : t ≤ b)
    (ho : (b:ℝ)-t ≤ δ*(r:ℝ)) (hδ : 0 ≤ δ)
    (hw : ActionLe Y w (Icc t 1) t 1 D₃)
    (he : arrivalGap X ℓ p₁ t (w t) + D₃ + C*δ^((1:ℝ)/10)*Q ≤ K) :
    ReturnedSuffix X ℓ p₁ b t w K := by
  have ht₁ := ht'.trans hb
  obtain ⟨v,hv,hv'⟩ := h _ _ _ ht₁ hδ (overlap_suffix hr ho a 1) _ _ hw
  obtain ⟨u,hu⟩ := arrivalPrice_witness hx.1.1 hx.1.2.1 (zero_le_one.trans hℓ) p₁ (w t) ht
  have hh := hu.1.trans hv.1.symm
  refine ⟨pathSplice t u v,freeNear_of_action hx.2 hℓ ?_,
    (pathSplice_left _ _ _ le_rfl).trans hu.1,?_⟩
  · refine actionLe_splice hx.1.1 ht ht₁ hh hu.2 hv' ?_
    simp only [initialPrice,pathSplice_left _ _ _ ht]
    rw [arrivalGap] at he
    linarith only [he]
  intro s hs
  have hu' := ht'.trans hs.1
  exact ((pathSplice_right hh hu').trans
    (hv.outside ⟨hu',hs.2⟩ (Or.inr hs.1))).symm

theorem ReturnedSuffix.visit (h : ReturnedSuffix X ℓ p₁ b s w K)
    (hr : 0 < r) (hW : 0 < localWidth ν r) (hs : s ∈ Icc (0:ℚ) 1)
    (hl : localTime r t s ∈ Icc (-2:ℚ) 0) (hK : K ≤ τ*localGauge ν r)
    (he : dist (w s) z ≤ H*localWidth ν r) :
    ∃ v, SiteVisit ν X ℓ p₁ r t z H τ v ∧ (Icc b 1).EqOn w v := by
  obtain ⟨v,hv,hh,he'⟩ := h
  exact ⟨v,siteVisit_face (hv.mono hK) hr hW hs hl (by rwa [hh]),he'⟩

end FPP3
