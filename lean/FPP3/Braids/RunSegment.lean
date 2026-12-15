module

public import FPP3.Braids.RunGaps
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One repaired segment in the final field and its untouched suffix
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}


theorem RepairedTrace.lower (h : RepairedTrace r W R N a₀ z₀ F)
    (hi : i₀ ≤ j₀) (hj : j₀ ≤ N) : FieldLe (F j₀) (F i₀) := by
  induction j₀,hi using Nat.le_induction with
  | base => exact fun _ _ => le_rfl
  | succ j _ ih =>
    exact fun i w => ((h j hj).1 i w).trans (ih (Nat.le_of_succ_le hj) i w)

theorem RepairedTrace.tail (h : RepairedTrace r W R N a₀ z₀ F)
    (hi : i₀ ≤ N) (hh : ∀ l < i₀, a₀ l+r ≤ a) (hab : a ≤ b)
    (hw : ActionLe (F i₀) w (Icc a b) a b C) : ActionLe (F 0) w (Icc a b) a b C := by
  induction i₀ with
  | zero => exact hw
  | succ i ih =>
    have he := (h i hi).2.1.symm.2.2.2.2.1
    exact ih (Nat.le_of_succ_le hi) (fun l hl => hh l (Nat.lt_succ_of_lt hl))
      (he.action hab (Or.inr (hh i (Nat.lt_succ_self _))) hw)

theorem RepairedTrace.segment (h : RepairedTrace r W R (2*k) a₀ z₀ F)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hi : i₀ < 2*k)
    (hw : InteriorSegment (F (i₀+1)) (a₀ i₀) (a₀ i₀+r) (z₀ i₀) (4*W) s t w C) :
    BoxTouch a₀ z₀ r W i₀ s (w s) ∧ BoxTouch a₀ z₀ r W i₀ t (w t) ∧
    TubeTravel (F (2*k)) (Φ (guideColor i₀)) J s t (w s) (w t) C := by
  obtain ⟨v,ha,hb,hf,hg⟩ := (h _ hi).2.2 _ _ hw.1 hw.2.1 hw.2.2.1 _ _ hw
  obtain ⟨hs,hst,ht,h₁,h₂,_⟩ := hw
  obtain ⟨_,hl',hr',_⟩ := hl.times hu.1 hi
  have he := (hl.2.2.2 _ hi).1.2.2.2
  refine ⟨⟨⟨hs,hst.le.trans ht⟩,h₁⟩,⟨⟨hs.trans hst.le,ht⟩,h₂⟩,
    v,ha,hb,hu.tube hf ?_,(h.lower hi le_rfl).action hg⟩
  exact fun l hh => he l (Icc_subset_Icc (hl'.le.trans hs) (ht.trans hr'.le) hh)

end FPP3
