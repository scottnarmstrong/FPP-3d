module

public import FPP3.Braids.TraceRuns
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Converting elapsed time to skipped steps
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


theorem GuideLayout.duration (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hi : i₀ ≤ j₀) (hj : j₀ ≤ k) :
    (τ₀ j₀:ℝ)-τ₀ i₀ ≤ 10*(r:ℝ)*((j₀:ℝ)-i₀) := by
  induction j₀,hi using Nat.le_induction with
  | base => simp
  | succ j _ ih =>
    have hh := (h.2.2.2 (2*j) (by omega)).1.1
    rw [show 2*j/2 = j by omega] at hh
    have he : (τ₀ (j+1):ℝ)-τ₀ j ≤ 10*(r:ℝ) := by exact_mod_cast hh
    have ht := ih (Nat.le_of_succ_le hj)
    rw [Nat.cast_succ]
    linarith only [he,ht]

theorem GuideLayout.touch_time (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hr : 0 < r) (hi : i₀ < 2*k) (hs : BoxTouch a₀ z₀ r W i₀ s x) :
    τ₀ 0 ≤ s ∧ s ≤ τ₀ k ∧ τ₀ (i₀/2) ≤ s ∧ s ≤ τ₀ (i₀/2+1) := by
  obtain ⟨hl,ha,hb,hu⟩ := h.times hr hi
  have he := ha.le.trans hs.1.1
  have hf := hs.1.2.trans hb.le
  exact ⟨hl.trans he,hf.trans hu,he,hf⟩

theorem GuideLayout.elapsed (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hr : 0 < r) (hij : i₀ ≤ j₀) (hj : j₀ < 2*k)
    (hs : BoxTouch a₀ z₀ r W i₀ s x) (ht : BoxTouch a₀ z₀ r W j₀ t y) :
    (t:ℝ)-s ≤ 10*(r:ℝ)*(guideSlot j₀+1-guideSlot i₀) := by
  have ha := (h.touch_time hr (hij.trans_lt hj) hs).2.2.1
  have hb := (h.touch_time hr hj ht).2.2.2
  have hh := h.duration (i₀:=i₀/2) (j₀:=j₀/2+1) (by omega) (by omega)
  rw [Nat.cast_succ] at hh
  exact (sub_le_sub (by exact_mod_cast hb) (by exact_mod_cast ha)).trans hh

theorem GuideLayout.ends (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hr : 0 < r) (hij : i₀ ≤ j₀) (hj : j₀ < 2*k)
    (hs : BoxTouch a₀ z₀ r W i₀ s x) (ht : BoxTouch a₀ z₀ r W j₀ t y) :
    (s:ℝ)-τ₀ 0 + ((τ₀ k:ℝ)-t) ≤ 10*(r:ℝ)*(k-(guideSlot j₀+1-guideSlot i₀)+2) := by
  have ha := (h.touch_time hr (hij.trans_lt hj) hs).2.2.2
  have hb := (h.touch_time hr hj ht).2.2.1
  have hl := h.duration (i₀:=0) (j₀:=i₀/2+1) (by omega) (by omega)
  have hu := h.duration (i₀:=j₀/2) (j₀:=k) (by omega) le_rfl
  rw [Nat.cast_zero,Nat.cast_succ] at hl
  unfold guideSlot
  linarith only [hl,hu,show (s:ℝ) ≤ τ₀ (i₀/2+1) by exact_mod_cast ha,
    show (τ₀ (j₀/2):ℝ) ≤ t by exact_mod_cast hb]

end FPP3
