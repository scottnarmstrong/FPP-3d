module

public import FPP3.Braids.OtherTube
public import FPP3.Braids.SliceBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Earlier prices and the untouched future of an ordered list of changes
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}


def OrderedBoxes (a₀ : ℕ → ℚ) (r : ℚ) (N : ℕ) : Prop :=
  ∀ i j, i < j → j < N → a₀ i+r ≤ a₀ j

theorem BoxTrace.lower (h : BoxTrace r W Q R H₁ B₁ N a₀ z₀ U₀ F)
    (hi : i₀ ≤ j₀) (hj : j₀ ≤ N) : FieldLe (F j₀) (F i₀) := by
  induction j₀,hi using Nat.le_induction with
  | base => exact fun _ _ => le_rfl
  | succ j _ ih =>
    obtain ⟨_,_,ho⟩ := h j hj
    exact fun i w => (ho.1 i w).trans (ih (Nat.le_of_succ_le hj) i w)

theorem BoxTrace.earlier (h : BoxTrace r W Q R H₁ B₁ N a₀ z₀ U₀ F)
    (hi : i₀ ≤ j₀) (hj : j₀ ≤ N) (ha : a ≤ b)
    (hh : ∀ l, i₀ ≤ l → l < j₀ → b ≤ a₀ l)
    (ht : TubePrice (F i₀) φ J a b T₀ D) : TubePrice (F j₀) φ J a b T₀ D := by
  induction j₀,hi using Nat.le_induction with
  | base => exact ht
  | succ j hij ih =>
    obtain ⟨_,_,ho⟩ := h j hj
    have hu := ih (Nat.le_of_succ_le hj) (fun l hl hl' => hh l hl (Nat.lt_succ_of_lt hl'))
    exact hu.early ho ha (hh j hij (Nat.lt_succ_self _))

theorem BoxTrace.future_cost (h : BoxTrace r W Q R H₁ B₁ N a₀ z₀ U₀ F)
    (hi : i₀ ≤ N) (hh : ∀ l < i₀, a₀ l+r ≤ a) (hab : a ≤ b) (x y : BraidSpace) :
    rationalCost (F i₀) a b x y = rationalCost (F 0) a b x y := by
  induction i₀ with
  | zero => rfl
  | succ i ih =>
    obtain ⟨_,_,ho⟩ := h i hi
    have hs := ho.2.1.2.2.2.2.1.slice hab (Or.inr (hh i (Nat.lt_succ_self _))) x y
    have he := sub_eq_zero.mp (abs_nonpos_iff.mp hs)
    exact he.trans (ih (Nat.le_of_succ_le hi) (fun l hl => hh l (Nat.lt_succ_of_lt hl)))

theorem BoxTrace.future_price (h : BoxTrace r W Q R H₁ B₁ N a₀ z₀ U₀ F)
    (hi : i₀ < N) (ho : OrderedBoxes a₀ r N) (ha : a ≤ a₀ i₀)
    (hp : BandPrice (F 0) a b E r P₀ Q) : BandPrice (F i₀) (a₀ i₀) b E r P₀ Q := by
  intro s t hs hst ht x hx y hy
  rw [rationalError,h.future_cost hi.le (fun l hl => (ho l i₀ hl hi).trans hs) hst.le]
  exact hp _ _ (ha.trans hs) hst ht _ hx _ hy

end FPP3
