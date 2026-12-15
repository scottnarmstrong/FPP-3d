module

public import FPP3.Braids.TubeDecision
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A linear error allowance on the ordinary band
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


noncomputable def stepSpan (r a b : ℚ) : ℝ := ((b:ℝ)-a)/(r:ℝ)

def BandPrice (X : RationalField) (a b : ℚ) (E : Set BraidSpace) (r : ℚ) (P Q : ℝ) : Prop :=
  ∀ s t : ℚ, a ≤ s → s < t → t ≤ b → ∀ x ∈ E, ∀ y ∈ E,
    |rationalError X s t x y| ≤ (1+stepSpan r s t)*P*Q

theorem stepSpan_nonneg (hr : 0 < r) (hab : a ≤ b) : 0 ≤ stepSpan r a b :=
  div_nonneg (sub_nonneg.mpr (by exact_mod_cast hab)) (by exact_mod_cast hr.le)

theorem stepSpan_add (r a b t : ℚ) : stepSpan r a b + stepSpan r b t = stepSpan r a t := by
  rw [stepSpan,stepSpan,stepSpan,← add_div]
  congr 1
  ring

theorem stepSpan_le (hr : 0 < r) (h : b-a ≤ 10*r) : stepSpan r a b ≤ 10 := by
  rw [stepSpan,div_le_iff₀ (by exact_mod_cast hr : (0:ℝ) < r)]
  exact_mod_cast h

theorem BandPrice.lower (h : BandPrice X a b E r P₀ Q)
    (hp : 0 ≤ P₀) (hQ : 0 ≤ Q) (hs : a ≤ s) (hst : s ≤ t) (ht : t ≤ b)
    (hx : w s ∈ E) (hy : w t ∈ E) (hw : ActionLe X w (Icc s t) s t C) :
    kineticLink w s t - (1+stepSpan r s t)*P₀*Q ≤ C := by
  rcases hst.eq_or_lt with rfl|hst
  · rw [kineticLink_self,stepSpan,sub_self,zero_div,add_zero,one_mul,zero_sub]
    exact (neg_nonpos.mpr (mul_nonneg hp hQ)).trans (action_self_nonneg hw)
  have he := (abs_le.mp (h s t hs hst ht _ hx _ hy)).1
  have hh := action_arcCost hst.le hw
  rw [arcCost_ordered _ hst.le] at hh
  unfold rationalError at he
  unfold kineticLink
  linarith only [he,hh]

theorem BandPrice.short (h : BandPrice X a b E r P₀ Q)
    (hr : 0 < r) (hp : 0 ≤ P₀) (hQ : 0 ≤ Q) (hs : a ≤ s) (ht : t ≤ b)
    (hd : t-s ≤ 10*r) (he : closedBall z H ⊆ E) :
    CylinderError X s t z H (11*P₀*Q) := by
  intro i j hi hij hj x y hx hy
  apply (h i j (hs.trans hi) hij (hj.trans ht) _ (he hx) _ (he hy)).trans
  have hh := stepSpan_le hr (show j-i ≤ 10*r by linarith only [hi,hj,hd])
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (by linarith only [hh]) hp) hQ

end FPP3
