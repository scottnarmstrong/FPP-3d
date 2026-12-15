module

public import FPP3.Braids.AccurateGap
public import FPP3.Braids.ReturnSuffix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting the correct entrance and returning the path to the old field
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


def ReturnLaw (X Z : RationalField) (ℓ : ℝ) (p : BraidSpace) (a b : ℚ)
    (Γ : Bool → RationalTrajectory) (π₀ : Equiv.Perm Bool) (S₀ η ε A : ℝ) :=
  ∀ (i : Bool) (V : ℝ), V ≤ A →
    ∀ w K, ActionLe Z w (Icc 0 1) 0 1 K →
    K+initialPrice ℓ (familyCenter p i) w ≤ freeMinimum X ℓ (familyCenter p i)-S₀+V →
    ∃ t ∈ Icc a b, dist (w t) (Γ (π₀ i) b) ≤ η ∧
      ReturnedSuffix X ℓ (familyCenter p (π₀ i)) b t w (V+5*ε)

theorem ActiveSegment.return_law
    (hs' : ActiveSegment Y w a b (Γ j' a) (Γ (π₀ j') b) (δ*(r:ℝ)) η
      (-S₀+pairingOffset X ℓ p₁ a b Γ π₀ j'-ε) s t D₁ D₂ D₃)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1)
    (hr : 0 < r) (hδ : 0 ≤ δ)
    (hc : BandRestore Y X a b r C Q) (he : C*δ^((1:ℝ)/10)*Q ≤ ε)
    (hf : FaceAccuracy X ℓ a b (fun i => Γ i a) (fun i => Γ (π₀ i) b) (δ*(r:ℝ)) η ε)
    (hg : ∀ i j, i ≠ j → K₀+5*ε < arrivalGap X ℓ (familyCenter p₁ i) a (Γ j a) -
      arrivalGap X ℓ (familyCenter p₁ j) a (Γ j a))
    (hV : V ≤ K₀)
    (hu' : D₁+D₂+D₃+initialPrice ℓ (familyCenter p₁ i') w ≤
      freeMinimum X ℓ (familyCenter p₁ i')-S₀+V) :
    t ∈ Icc a b ∧ dist (w t) (Γ (π₀ i') b) ≤ η ∧
      ReturnedSuffix X ℓ (familyCenter p₁ (π₀ i')) b t w (V+5*ε) := by
  have hh := hs'.accurate (i' := j') (x₀ := fun i => Γ i a)
    (y₀ := fun i => Γ (π₀ i) b) hc hx hℓ ha hb hr hδ he hf
  have h₂ := hs'.2.2.2.2.2.2.2.2.1
  have hc' : i' = j' := hh.correct (Γ := Γ) (π₀ := π₀) (j' := j') (i' := i')
    hx hℓ ⟨ha.trans hab.le,hb⟩ h₂ hu'
    (fun hij => lt_of_le_of_lt (by linarith only [hV]) (hg i' j' hij))
  subst j'
  have hl := hh.exit (Γ := Γ) (π₀ := π₀) (i' := i') h₂ hu'
  obtain ⟨hl',hm,ht',_,ho,_,hy,_,_,h₃⟩ := hs'
  refine ⟨⟨hl'.trans hm,ht'⟩,hy,hc.return_suffix hx hℓ hr
    (ha.trans (hl'.trans hm)) hb ht' ho hδ h₃ ?_⟩
  linarith only [hl,he]

theorem PairedChange.return_law
    (h : PairedChange X Y Z₁ ℓ p₁ z a b r R M Q Γ π₀ S₀ H (δ*(r:ℝ)) η ε)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1)
    (hr : 0 < r) (hu : b ≤ a+r) (hδ : 0 ≤ δ)
    (hc : BandRestore Y X a b r C Q) (he : C*δ^((1:ℝ)/10)*Q ≤ ε)
    (hf : FaceAccuracy X ℓ a b (fun i => Γ i a) (fun i => Γ (π₀ i) b) (δ*(r:ℝ)) η ε)
    (hd : DepartureRange X a b (closedBall z R) Λ)
    (hs : K₀+C*Q < S₀) (hH : K₀+2*(C*Q)+Λ ≤ H)
    (hg : ∀ i j, i ≠ j → K₀+5*ε < arrivalGap X ℓ (familyCenter p₁ i) a (Γ j a) -
      arrivalGap X ℓ (familyCenter p₁ j) a (Γ j a)) :
    ReturnLaw X Z₁ ℓ p₁ a b Γ π₀ S₀ η ε K₀ := by
  intro i V hV w K hw hp
  have ht := h.2.2.2.2.2.2.2.2.2 0 1 zero_le_one _ _ hw
  obtain ⟨j,s,t,D₁,D₂,D₃,hK,hs'⟩ := ht.active (V := V) (p₁ := familyCenter p₁ i)
    (hc.ordinary hr hu) hx hℓ hd
    (by linarith only [hs,hV]) (by linarith only [hH,hV]) hp
  refine ⟨t,hs'.return_law (i' := i) hx hℓ ha hab hb hr hδ hc he hf hg hV ?_⟩
  linarith only [hp,hK]

end FPP3
