module

public import FPP3.Braids.GapScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every gap can be joined in its tube or charged at the prescribed price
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


theorem GuideSeparated.gaps (h : GuideSeparated Φ (τ₀ 0) (τ₀ k) J δ)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hx : RegularField X) (hm : BandUniform X (τ₀ 0) (τ₀ k) E M)
    (h₀ : GapScales r J δ M A₀ K) (hy : FieldLe Y X) :
    RunGaps X Y Φ J a₀ z₀ r W k A₀ K := by
  intro i j hij hj s t hst w hs ht C hw
  have hi := hij.trans hj
  have hM := h₀.2.1
  have h₁ := (hl.touch_time hu.1 hi hs).1
  have h₂ := (hl.touch_time hu.1 hj ht).2.1
  have hc := hm.lower hM h₁ hst h₂ (hl.touch_mem hu hi hs) (hl.touch_mem hu hj ht) hw
  rcases le_total ((t:ℝ)-s) δ with hd|hd
  · by_cases he : guideColor i = guideColor j
    · exact Or.inl ⟨he,(h.same hl hu hx hm hM h₀.2.2.2.2.1 hi hj hs ht hst hd he hw).lower hy⟩
    have hh := h.different hl hu hi hj hs ht hst hd he
    have hJ : 0 < J := by linarith only [(hl.touch_point hu hi hs).2,hu.range.1]
    exact Or.inr (h₀.short hJ hst hd hh hc (by linarith only [guideSlot_mono hij.le]))
  right
  have hh := hd.trans (hl.elapsed hu.1 hij.le hj hs ht)
  rw [show guideSlot j+1-guideSlot i = guideSlot j-guideSlot i-1+2 by ring] at hh
  exact h₀.long hu.1 hh (by linarith only [hc,kineticLink_nonneg w hst])

theorem PaidRun.end_times
    (h : PaidRun Y Φ J a₀ z₀ r W A₀ K i₀ j₀ s t x y C)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hb : RunBound Y Φ J a₀ z₀ r W k A₀ D) (hj : j₀ < 2*k)
    (h₀ : GapScales r J δ M A₀ (K+D)) (hr : 0 < r)
    (hK : 0 ≤ K) (hD : 0 ≤ D) (hc : C < -A₀*k-D+K) :
    (s:ℝ)-τ₀ 0 + ((τ₀ k:ℝ)-t) ≤ δ := by
  have hh := h.lower hb hj hK
  obtain ⟨hs,ht,l,d,z,C₁,C₂,hi,hj',_⟩ := h
  exact h₀.ends hr (hl.ends hr (hi.trans hj') hj hs ht)
    (by linarith only [hh,hc,hD])

end FPP3
