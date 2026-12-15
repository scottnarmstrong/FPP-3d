module

public import FPP3.Braids.GuideLayout
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Available bridges and repairs along every successful trace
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


theorem GuideLayout.available (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E)
    (hu : TubeUnits r W Q P₀ R J) (hx : RegularField X)
    (hc : BandPrice X (τ₀ 0) (τ₀ k) E r P₀ Q) (hi : i₀ < 2*k) :
    TubeBridges X (Φ (guideColor i₀)) J (τ₀ (i₀/2)) (τ₀ (i₀/2+1))
      (a₀ i₀) r (z₀ i₀) W P₀ Q := by
  obtain ⟨hl,_,_,hr⟩ := h.times hu.1 hi
  obtain ⟨hs,_,he⟩ := h.2.2.2 _ hi
  obtain ⟨_,hq,hp,_⟩ := hu.range
  exact hs.available hu hx (hc.short hu.1 (zero_le_one.trans hp) hq.le hl hr hs.1 he)

theorem BoxTrace.repair (hf : BoxTrace r W Q R H₁ B₁ (2*k) a₀ z₀ U₀ F)
    (h : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hc : BandPrice (F 0) (τ₀ 0) (τ₀ k) E r P₀ Q) (hi : i₀ < 2*k) :
    BoxRepair (F (i₀+1)) (a₀ i₀) r (z₀ i₀) W R := by
  obtain ⟨_,_,ho⟩ := hf i₀ hi
  obtain ⟨ha,hl,hr,hb⟩ := h.times hu.1 hi
  obtain ⟨_,_,he⟩ := h.2.2.2 _ hi
  obtain ⟨hw,hq,hp,hR,_⟩ := hu.range
  have hp' := zero_le_one.trans hp
  have hh := hf.future_price hi h.2.1 (ha.trans hl.le) hc
  have hd : a₀ i₀+r-a₀ i₀ ≤ 10*r := by linarith only [hu.1]
  have hs := hh.short hu.1 hp' hq.le le_rfl (hr.le.trans hb) hd he
  have ht := hu.short hd
  rw [Rat.cast_add,add_sub_cancel_left] at ht
  exact ho.repair hw (by linarith only [hR]) (by positivity) hs ht

end FPP3
