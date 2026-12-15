module

public import FPP3.Braids.GuideGaps
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# What the adjusted band guarantees to the exterior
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
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}
variable {η Δ : ℝ} {x₀ y₀ : Bool → BraidSpace}


def TunedPath (X : RationalField) (E : Set BraidSpace) (a b : ℚ)
    (x₀ y₀ : Bool → BraidSpace) (S₀ H δ η ε : ℝ) (ω : Bool → ℝ)
    (s t : ℚ) (w : RationalTrajectory) (C : ℝ) : Prop :=
  ActionLe X w (Icc s t) s t C ∨
    ∃ l m D₁ D₂ D₃, s ≤ l ∧ l ≤ m ∧ m ≤ t ∧ a ≤ l ∧ m ≤ b ∧ w l ∈ E ∧ w m ∈ E ∧
      ActionLe X w (Icc s l) s l D₁ ∧ ActionLe X w (Icc m t) m t D₃ ∧ D₁+D₂+D₃ ≤ C ∧
      (D₂ ≤ -S₀+H → (l:ℝ)-a ≤ δ ∧ (b:ℝ)-m ≤ δ ∧
        ∃ p, dist (w l) (x₀ p) ≤ η ∧ dist (w m) (y₀ p) ≤ η ∧ -S₀+ω p-ε ≤ D₂)

def TunedBand (X Y : RationalField) (E : Set BraidSpace) (a b : ℚ)
    (x₀ y₀ : Bool → BraidSpace) (S₀ H δ η ε : ℝ) (ω : Bool → ℝ) : Prop :=
  RegularField Y ∧ FieldLe Y X ∧ SameTimeExterior a b X Y ∧
  (∀ p, rationalCost Y a b (x₀ p) (y₀ p) ≤ -S₀+ω p+ε) ∧
  ∀ s t, s ≤ t → ∀ w C, ActionLe Y w (Icc s t) s t C →
    TunedPath X E a b x₀ y₀ S₀ H δ η ε ω s t w C

theorem RepairedTrace.fixed (h : RepairedTrace r W R N a₀ z₀ F)
    (ht : ∀ i < N, a ≤ a₀ i ∧ a₀ i+r ≤ b) (hi : i₀ ≤ N) :
    SameTimeExterior a b (F 0) (F i₀) := by
  intro j hj
  induction i₀ with
  | zero => rfl
  | succ i ih =>
    obtain ⟨hl,hu⟩ := ht i hi
    have hh : Ioo (a₀ i:ℝ) (↑(a₀ i+r):ℝ) ⊆ Ioo (a:ℝ) (b:ℝ) :=
      Ioo_subset_Ioo (by exact_mod_cast hl) (by exact_mod_cast hu)
    exact (ih (Nat.le_of_succ_le hi)).trans ((h i hi).2.1.2.2.2.2.1 j (hj.mono_left hh))

theorem AdjustedGuide.fixed (h : AdjustedGuide X Y Φ J τ₀ a₀ z₀ k r W Q R B₁ ω)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hr : 0 < r) :
    SameTimeExterior (τ₀ 0) (τ₀ k) X Y := by
  obtain ⟨_,_,_,F,rfl,rfl,hf⟩ := h
  refine hf.fixed ?_ le_rfl
  intro i hi
  obtain ⟨ha,hb,hc,hd⟩ := hl.times hr hi
  exact ⟨ha.trans hb.le,hc.le.trans hd⟩

end FPP3
