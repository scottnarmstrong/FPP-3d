module

public import FPP3.Braids.TubeUnits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An ordinary connection between an anchor and a point of the box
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


def AnchorStep (φ : ℚ → BraidSpace) (a b r : ℚ) (W : ℝ) (t : ℚ) (z : BraidSpace) : Prop :=
  b-a ≤ 10*r ∧ a+r ≤ t ∧ t+r+r ≤ b ∧ ∀ l ∈ Icc a b, dist (φ l) z ≤ W

theorem AnchorStep.order (h : AnchorStep φ a b r W t z) (hr : 0 < r) :
    a < t ∧ t < t+r ∧ t+r < b ∧ a < b := by
  obtain ⟨_,hl,hu,_⟩ := h
  constructor
  · linarith
  exact ⟨by linarith,by linarith,by linarith⟩

theorem ordinary_bridge (h : TubeUnits r W Q P₀ R J)
    (hX : RegularField X) (hc : CylinderError X a b z (R*W) (11*P₀*Q))
    (ha : r ≤ b-a) (hb : b-a ≤ 10*r)
    (hφ : ∀ l ∈ Icc a b, dist (φ l) z ≤ W)
    (hx : dist x z ≤ 4*W) (hy : dist y z ≤ 4*W)
    (he : dist x z ≤ W ∨ dist y z ≤ W) :
    TubeTravel X φ J a b x y (24*P₀*Q) := by
  obtain ⟨hw,hq,hp,hr,_⟩ := h.range
  have hh : 4*W ≤ R*W/3/2 := by
    linarith only [mul_le_mul_of_nonneg_right hr hw.le,hw]
  have h₀ : 0 < R := by linarith only [hr]
  have h₁ : 0 < P₀ := zero_lt_one.trans_le hp
  have hab : a < b := sub_pos.mp (h.1.trans_le ha)
  have he' : 3*(R*W/3) = R*W := by ring
  obtain ⟨w,hs,ht,hf,hg⟩ := (hc.mono le_rfl le_rfl he'.le le_rfl).ordinary_chord
    (by positivity) (by positivity) (h.short hb) hX hab (hx.trans hh) (hy.trans hh)
  rw [he'] at hf
  refine ⟨w,hs,ht,h.tube hf hφ,hg.raise ?_⟩
  rcases he with he|he
  · rw [kinetic_comm]
    exact h.bridge_price ha hy he
  exact h.bridge_price ha hx he

theorem AnchorStep.bridges (h : AnchorStep φ a b r W t z)
    (h₀ : TubeUnits r W Q P₀ R J) (hX : RegularField X)
    (hc : CylinderError X a b z (R*W) (11*P₀*Q))
    (hs : s ∈ Icc t (t+r)) (hx : dist x z ≤ 4*W) :
    TubeTravel X φ J a s (φ a) x (24*P₀*Q) ∧ TubeTravel X φ J s b x (φ b) (24*P₀*Q) := by
  obtain ⟨hl,_,hu,hab⟩ := h.order h₀.1
  obtain ⟨hd,h₁,h₂,hφ⟩ := h
  have ha := hl.le.trans hs.1
  have hb := hs.2.trans hu.le
  have hh := hφ a (left_mem_Icc.mpr hab.le)
  have hh' := hφ b (right_mem_Icc.mpr hab.le)
  have hw := h₀.range.1
  exact ⟨ordinary_bridge h₀ hX (hc.mono le_rfl hb le_rfl le_rfl)
    (by linarith only [h₁,hs.1]) (by linarith only [hd,hb])
    (fun l he => hφ l (Icc_subset_Icc_right hb he))
    (by linarith only [hh,hw]) hx (Or.inl hh),
    ordinary_bridge h₀ hX (hc.mono ha le_rfl le_rfl le_rfl)
    (by linarith only [h₂,hs.2]) (by linarith only [hd,ha])
    (fun l he => hφ l (Icc_subset_Icc_left ha he))
    hx (by linarith only [hh',hw]) (Or.inr hh')⟩

end FPP3
