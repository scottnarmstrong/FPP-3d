module

public import FPP3.Braids.GuideSeparation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Replacing a short ordinary gap by a chord in the same tube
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


def BandUniform (X : RationalField) (a b : ℚ) (E : Set BraidSpace) (M : ℝ) : Prop :=
  ∀ s t : ℚ, a ≤ s → s < t → t ≤ b → ∀ x ∈ E, ∀ y ∈ E,
    |rationalError X s t x y| ≤ M

theorem BandUniform.cylinder (h : BandUniform X a b E M) (hs : a ≤ s) (ht : t ≤ b)
    (he : closedBall z H ⊆ E) : CylinderError X s t z H M :=
  fun _ _ hd hde he' _ _ hx hy =>
    h _ _ (hs.trans hd) hde (he'.trans ht) _ (he hx) _ (he hy)

theorem BandUniform.lower (h : BandUniform X a b E M) (hM : 0 ≤ M)
    (hs : a ≤ s) (hst : s ≤ t) (ht : t ≤ b)
    (hx : w s ∈ E) (hy : w t ∈ E) (hw : ActionLe X w (Icc s t) s t C) :
    kineticLink w s t - M ≤ C := by
  rcases hst.eq_or_lt with rfl|hst
  · rw [kineticLink_self,zero_sub]
    exact (neg_nonpos.mpr hM).trans (action_self_nonneg hw)
  have he := (abs_le.mp (h s t hs hst ht _ hx _ hy)).1
  have hh := action_arcCost hst.le hw
  rw [arcCost_ordered _ hst.le] at hh
  unfold rationalError at he
  unfold kineticLink
  linarith only [he,hh]

theorem GuideSeparated.same (h : GuideSeparated Φ (τ₀ 0) (τ₀ k) J δ)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hx : RegularField X) (hm : BandUniform X (τ₀ 0) (τ₀ k) E M)
    (hM : 0 ≤ M) (ht' : 4*M*δ ≤ (J/5)^2)
    (hi : i₀ < 2*k) (hj : j₀ < 2*k)
    (hs : BoxTouch a₀ z₀ r W i₀ s (w s)) (ht : BoxTouch a₀ z₀ r W j₀ t (w t))
    (hst : s ≤ t) (hd : (t:ℝ)-s ≤ δ) (he : guideColor i₀ = guideColor j₀)
    (hw : ActionLe X w (Icc s t) s t C) :
    TubeTravel X (Φ (guideColor i₀)) J s t (w s) (w t) C := by
  obtain ⟨ha,hb,_⟩ := hl.touch_time hu.1 hi hs
  obtain ⟨_,hb',_⟩ := hl.touch_time hu.1 hj ht
  obtain ⟨h₁,h₀⟩ := hl.touch_point hu hi hs
  obtain ⟨h₂,_⟩ := hl.touch_point hu hj ht
  have hJ : 0 < J := by linarith only [h₀,hu.range.1]
  rcases hst.eq_or_lt with rfl|hst
  · refine ⟨w,rfl,rfl,?_,hw⟩
    intro l hl'
    rw [le_antisymm hl'.2 hl'.1]
    linarith only [h₁,h₀,hJ]
  let p := guideColor i₀
  rw [← he] at h₂
  have h₃ := h.2 p s t ha hst.le hb' hd
  have h₄ : dist (w t) (Φ p s) ≤ J/5/2 := by
    linarith only [h₂,h₃,h₀,hJ,dist_triangle_right (w t) (Φ p s) (Φ p t)]
  have he' : closedBall (Φ p s) (3*(J/5)) ⊆ E := (closedBall_subset_closedBall
    (by linarith only [hJ] : 3*(J/5) ≤ J)).trans (hl.2.2.1 p s ⟨ha,hb⟩)
  have hc := hm.cylinder ha hb' he'
  have hh := (mul_le_mul_of_nonneg_left hd (by positivity)).trans ht'
  obtain ⟨v,hv,hv',hf,hg⟩ := hc.short_chord (by positivity) hM hh hx
    (fun _ _ => le_rfl) (fun _ _ _ _ _ _ _ _ => Iff.rfl) hst
    (show dist (w s) (Φ p s) ≤ J/5/2 by linarith only [h₁,h₀,hJ]) h₄
  have hh' := action_arcCost hst.le hw
  rw [arcCost_ordered _ hst.le] at hh'
  refine ⟨v,hv,hv',?_,hg.raise hh'⟩
  intro l hl'
  have ht₀ : (l:ℝ) ≤ t := by exact_mod_cast hl'.2
  have ht₁ := h.2 p s l ha hl'.1 (hl'.2.trans hb') (by linarith only [ht₀,hd])
  linarith only [dist_triangle (v l) (Φ p s) (Φ p l),hf l hl',ht₁,hJ]

end FPP3
