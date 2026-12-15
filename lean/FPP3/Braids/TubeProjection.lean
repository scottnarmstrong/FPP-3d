module

public import FPP3.Braids.AnchorGain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Projecting a tube path back to the latest anchor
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


def TubeInside (φ : ℚ → BraidSpace) (J : ℝ) (a b : ℚ) (E : Set BraidSpace) : Prop :=
  ∀ s ∈ Icc a b, closedBall (φ s) J ⊆ E

def TubeProjection (X : RationalField) (φ : ℚ → BraidSpace) (J : ℝ)
    (a c₀ b r : ℚ) (P Q : ℝ) : Prop :=
  ∀ s ∈ Icc c₀ b, ∀ y C, TubeTravel X φ J a s (φ a) y C →
    TubeTravel X φ J a c₀ (φ a) (φ c₀) (C + (40+stepSpan r c₀ s)*P*Q)

theorem TubeInside.sub (h : TubeInside φ J a b E) (hs : a ≤ s) (ht : t ≤ b) :
    TubeInside φ J s t E := fun _ hi => h _ (Icc_subset_Icc hs ht hi)

theorem TubeInside.cost (h : TubeInside φ J a b E) (hc : BandPrice X a b E r P₀ Q)
    (hp : 0 ≤ P₀) (hQ : 0 ≤ Q) (hs : a ≤ s) (hst : s ≤ t) (ht : t ≤ b)
    (hf : FollowsTube φ J s t w) (hw : ActionLe X w (Icc s t) s t C) :
    -((1+stepSpan r s t)*P₀*Q) ≤ C := by
  have hh := hc.lower hp hQ hs hst ht (w:=w) (h _ ⟨hs,hst.trans ht⟩
      (hf s (left_mem_Icc.mpr hst))) (h _ ⟨hs.trans hst,ht⟩
      (hf t (right_mem_Icc.mpr hst))) hw
  linarith only [hh,kineticLink_nonneg w hst]

theorem TubeProjection.initial (h : TubeInside φ J a b E)
    (hc : BandPrice X a b E r P₀ Q) (hp : 0 ≤ P₀) (hQ : 0 ≤ Q) (hJ : 0 ≤ J) :
    TubeProjection X φ J a a b r P₀ Q := by
  rintro s hs y C ⟨w,_,_,hw,he⟩
  have hh := h.cost hc hp hQ le_rfl hs.1 hs.2 hw he
  exact (tubeTravel_self _ _ hJ _).raise (by linarith only [hh,mul_nonneg hp hQ])

theorem TubeProjection.short (h : TubeProjection X φ J a c₀ b r P₀ Q)
    (hr : 0 < r) (hp : 0 ≤ P₀) (hQ : 0 ≤ Q) (hs : s ∈ Icc c₀ b)
    (hd : s-c₀ ≤ 10*r) (ht : TubeTravel X φ J a s (φ a) y C) :
    TubeTravel X φ J a c₀ (φ a) (φ c₀) (C+50*P₀*Q) := by
  have he := stepSpan_le hr hd
  refine (h _ hs _ _ ht).raise ?_
  exact add_le_add_right (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (by linarith only [he]) hp) hQ) _

end FPP3
