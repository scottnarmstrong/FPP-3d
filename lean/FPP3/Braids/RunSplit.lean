module

public import FPP3.Braids.RunSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Splitting an arbitrary path at the first and last relevant visits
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


def RunSplit (X Y : RationalField) (Φ : Bool → ℚ → BraidSpace) (J : ℝ)
    (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (r : ℚ) (W A₀ K : ℝ) (n : ℕ)
    (a b : ℚ) (w : RationalTrajectory) (C : ℝ) : Prop :=
  ActionLe X w (Icc a b) a b C ∨
    ∃ i j s t D₁ D₂ D₃, j < n ∧ a ≤ s ∧ s ≤ t ∧ t ≤ b ∧
      ActionLe X w (Icc a s) a s D₁ ∧ ActionLe X w (Icc t b) t b D₃ ∧
      PaidRun Y Φ J a₀ z₀ r W A₀ K i j s t (w s) (w t) D₂ ∧ D₁+D₂+D₃ ≤ C

theorem RunSplit.weaken (h : RunSplit X Y Φ J a₀ z₀ r W A₀ K n a b w C) :
    RunSplit X Y Φ J a₀ z₀ r W A₀ K (n+1) a b w C := by
  rcases h with ht|⟨i,j,s,t,D₁,D₂,D₃,hj,he⟩
  · exact Or.inl ht
  exact Or.inr ⟨i,j,s,t,D₁,D₂,D₃,Nat.lt_succ_of_lt hj,he⟩

theorem RunSplit.extend (h : RunSplit X Y Φ J a₀ z₀ r W A₀ K n a d' w C₁)
    (hy : RationalComposes Y) (hb : RunBound Y Φ J a₀ z₀ r W k A₀ D)
    (hg : RunGaps X Y Φ J a₀ z₀ r W k A₀ (K+D)) (hK : 0 ≤ K) (hn : n < 2*k)
    (ha : a ≤ d') (hd : d' < e') (he : e' ≤ b)
    (hs : BoxTouch a₀ z₀ r W n d' (w d')) (ht : BoxTouch a₀ z₀ r W n e' (w e'))
    (hv : TubeTravel Y (Φ (guideColor n)) J d' e' (w d') (w e') C₂)
    (hw : ActionLe X w (Icc e' b) e' b C₃) (hc : C₁+C₂+C₃ ≤ C) :
    RunSplit X Y Φ J a₀ z₀ r W A₀ K (n+1) a b w C := by
  right
  rcases h with hl|⟨i,j,s,t,D₁,D₂,D₃,hj,h₁,h₂,h₃,hl,hf,hp,hm⟩
  · exact ⟨n,n,d',e',C₁,C₂,C₃,Nat.lt_succ_self _,ha,hd.le,he,
      hl,hw,PaidRun.single hs ht hd.le hv,hc⟩
  exact ⟨i,n,s,e',D₁,D₂+D₃+C₂,C₃,Nat.lt_succ_self _,h₁,h₂.trans (h₃.trans hd.le),he,
    hl,hw,hp.append hy hb hg hK hj hn h₃ hd.le hs ht hf hv,by linarith only [hm,hc]⟩

end FPP3
