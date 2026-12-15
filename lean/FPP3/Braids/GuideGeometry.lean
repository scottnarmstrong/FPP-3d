module

public import FPP3.Braids.GuideSchedule
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Producing the two-tube layout from a bound on local motion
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
variable {k₁ : ℕ} {a₅ b₅ : ℚ} {D₄ : ℝ}


def GuideGeometry (Φ : Bool → ℚ → BraidSpace) (a b : ℚ) (J : ℝ)
    (r : ℚ) (W : ℝ) (E : Set BraidSpace) : Prop :=
  (∀ p, TubeInside (Φ p) J a b E) ∧
  (∀ p q, p ≠ q → ∀ t ∈ Icc a b, 2*J ≤ dist (Φ p t) (Φ q t)) ∧
  ∀ p s t, a ≤ s → s ≤ t → t ≤ b → t-s ≤ 10*r → dist (Φ p t) (Φ p s) ≤ W

theorem GuideGeometry.anchor (h : GuideGeometry Φ a b J r W E)
    (hs : GuideSchedule a b r k) (hi : i₀ < 2*k) :
    AnchorStep (Φ (guideColor i₀)) (uniformTimes a b k (i₀/2))
      (uniformTimes a b k (i₀/2+1)) r W (guideClock a b r k i₀)
      (guidePosition Φ a b k i₀) := by
  obtain ⟨hl,hu⟩ := hs.times i₀
  refine ⟨hs.duration _,hl,hu,?_⟩
  intro l hm
  obtain ⟨ha,_⟩ := uniformTimes_mem hs.1 hs.2.2.1 (by omega : i₀/2 ≤ k)
  obtain ⟨_,hb⟩ := uniformTimes_mem hs.1 hs.2.2.1 (by omega : i₀/2+1 ≤ k)
  exact h.2.2 _ _ _ ha hm.1 (hm.2.trans hb)
    ((sub_le_sub hm.2 le_rfl).trans (hs.duration _))

theorem GuideGeometry.misses (h : GuideGeometry Φ a b J r W E)
    (hs : GuideSchedule a b r k) (hu : TubeUnits r W Q P₀ R J) (hi : i₀ < 2*k) :
    MissesTube (Φ (!guideColor i₀)) J (guideClock a b r k i₀) r
      (guidePosition Φ a b k i₀) W := by
  have hh := h.anchor hs hi
  obtain ⟨hl,_,hr,_⟩ := hh.order hu.1
  obtain ⟨ha,_⟩ := uniformTimes_mem hs.1 hs.2.2.1 (by omega : i₀/2 ≤ k)
  obtain ⟨_,hb⟩ := uniformTimes_mem hs.1 hs.2.2.1 (by omega : i₀/2+1 ≤ k)
  intro l hm
  have ht := Icc_subset_Icc hl.le hr.le hm
  have h₁ := hh.2.2.2 _ ht
  have h₂ := h.2.1 (!guideColor i₀) (guideColor i₀) (by simp) l
    ⟨ha.trans ht.1,ht.2.trans hb⟩
  obtain ⟨hw,_,_,hR,hJ,_⟩ := hu.range
  have h₃ : 5*W < J := by
    linarith only [mul_le_mul_of_nonneg_right hR hw.le,hJ,hw]
  linarith only [h₁,h₂,h₃,dist_triangle_right (Φ (!guideColor i₀) l)
    (Φ (guideColor i₀) l) (guidePosition Φ a b k i₀)]

theorem GuideGeometry.layout (h : GuideGeometry Φ a b J r W E)
    (hs : GuideSchedule a b r k) (hu : TubeUnits r W Q P₀ R J) :
    GuideLayout Φ J (uniformTimes a b k) (guideClock a b r k)
      (guidePosition Φ a b k) k r W R E := by
  refine ⟨uniformTimes_strict hs.1 hs.2.2.1,hs.ordered,?_,?_⟩
  · rw [uniformTimes_zero,uniformTimes_end _ _ hs.2.2.1]
    exact h.1
  intro i hi
  refine ⟨h.anchor hs hi,h.misses hs hu hi,?_⟩
  have he := h.1 (guideColor i) _ (uniformTimes_mem hs.1 hs.2.2.1 (by omega : i/2 ≤ k))
  exact (closedBall_subset_closedBall
    ((le_add_of_nonneg_right hu.range.1.le).trans hu.range.2.2.2.2.1)).trans he

end FPP3
