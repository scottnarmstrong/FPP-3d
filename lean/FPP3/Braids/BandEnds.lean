module

public import FPP3.Braids.BandChange
public import FPP3.Braids.BandExterior
public import FPP3.Braids.CommonFuture
public import FPP3.Braids.ProfileConcatenation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two unmodified sides of an adjustment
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


theorem SameTimeExterior.trans (h : SameTimeExterior α β X Y)
    (h' : SameTimeExterior α β Y Z₁) : SameTimeExterior α β X Z₁ :=
  fun i hi => (h i hi).trans (h' i hi)

theorem SameTimeExterior.restriction (h : SameTimeExterior α β X Y)
    (hd : Disjoint (Ioo α β) (Ioo u v)) :
    restrictRational u v X = restrictRational u v Y := by
  funext i
  by_cases hh : u ≤ stepStart i ∧ stepEnd i ≤ v
  · rw [restrictRational_eq hh.1 hh.2,restrictRational_eq hh.1 hh.2]
    exact h i (hd.mono_right (Ioo_subset_Ioo hh.1 hh.2))
  rw [restrictRational_zero hh,restrictRational_zero hh]

theorem SameTimeExterior.future (h : SameTimeExterior (a:ℝ) b X Y)
    (hs : b ≤ s) : restrictRational s 1 X = restrictRational s 1 Y := by
  have he := h.restriction (band_disjoint (b := (1:ℚ)) (Or.inr hs))
  rwa [Rat.cast_one] at he

theorem SameTimeExterior.arrival (h : SameTimeExterior (a:ℝ) b X Y)
    (ht : t ≤ a) (ℓ : ℝ) (p x : BraidSpace) : arrivalPrice X ℓ p t x = arrivalPrice Y ℓ p t x := by
  have he := h.restriction (band_disjoint (a := (0:ℚ)) (Or.inl ht))
  rw [Rat.cast_zero] at he
  rw [← arrivalPrice_restrict,← arrivalPrice_restrict Y,he]

theorem SameTimeExterior.cost (h : SameTimeExterior (a:ℝ) b X Y)
    (hs : b ≤ s) (hst : s < t) (x y : BraidSpace) :
    rationalCost X s t x y = rationalCost Y s t x y := by
  have hd : Disjoint (Ioo (a:ℝ) b) (Ioo (stepStart (rationalStep s t hst))
      (stepEnd (rationalStep s t hst))) :=
    band_disjoint (a := s) (b := t) (Or.inr hs)
  rw [rationalCost_apply _ hst,rationalCost_apply _ hst,h _ hd]

theorem BandChange.exterior
    (h : BandChange X Y Z₁ a b z R r M Q x₀ y₀ S₀ H δ η ε ω) :
    SameTimeExterior a b X Z₁ :=
  h.2.1.trans h.2.2.2.2.2.2.2.1

theorem BandChange.arrival
    (h : BandChange X Y Z₁ a b z R r M Q x₀ y₀ S₀ H δ η ε ω)
    (ha : 0 ≤ a) (hab : a < b) (hℓ : 0 ≤ ℓ) (p : BraidSpace) (i : Bool) :
    arrivalPrice Z₁ ℓ p b (y₀ i) ≤ arrivalPrice X ℓ p a (x₀ i) - S₀ + ω i + ε := by
  have hz := h.2.2.2.2.1.1
  have he := arrivalPrice_chord hz.1 hz.2.1 hℓ p ha hab (x₀ i) (y₀ i)
  rw [← h.exterior.arrival le_rfl] at he
  linarith only [he,h.2.2.2.2.2.2.2.2.1 i]

end FPP3
