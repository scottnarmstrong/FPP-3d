module

public import FPP3.Braids.BandChange
public import FPP3.Braids.CylinderTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restoring a path at a cost controlled by the time it can spend in the band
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}


def OverlapAtMost (r a b s t : ℚ) (δ : ℝ) : Prop :=
  ∀ l m : ℚ, a ≤ l → s ≤ l → l < m → m ≤ b → m ≤ t → stepSpan r l m ≤ δ

def BandRestore (Y X : RationalField) (a b r : ℚ) (C Q : ℝ) : Prop :=
  ∀ (s t : ℚ) (δ : ℝ), s ≤ t → 0 ≤ δ → OverlapAtMost r a b s t δ →
  ∀ w D, ActionLe Y w (Icc s t) s t D →
    ∃ w', PathChange a b s t univ w w' ∧
      ActionLe X w' (Icc s t) s t (D+C*δ^((1:ℝ)/10)*Q)

theorem FreshBand.within (h : FreshBand Y a b (closedBall z R) r M Q)
    (hM : 0 ≤ M) (hQ : 0 ≤ Q) (hr : 0 < r)
    (hδ : OverlapAtMost r a b s t δ)
    (ha : a ≤ l) (hs : s ≤ l) (hl : l < o) (hb : o ≤ b) (ht : o ≤ t)
    (hx : dist x z ≤ R) (hy : dist y z ≤ R) :
    |rationalError Y l o x y| ≤ M*δ^((1:ℝ)/10)*Q := by
  refine (h l o ha hl hb _ (mem_closedBall.mpr hx) _ (mem_closedBall.mpr hy)).trans ?_
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow (stepSpan_nonneg hr hl.le) (hδ _ _ ha hs hl hb ht)
      (by norm_num : (0:ℝ) ≤ 1/10)) hM) hQ

theorem CylinderAgreement.restore_band (h : CylinderAgreement Y X a b z R)
    (hr : 0 < r) (hQ : 0 ≤ Q) (hM : 0 ≤ M) (hK : 0 ≤ K)
    (hy : FreshBand Y a b (closedBall z R) r M Q)
    (hx : FreshBand X a b (closedBall z R) r K Q) :
    BandRestore Y X a b r (M+K) Q := by
  intro s t δ hst hδ ho w D hw
  rcases h.split hst hw with hh|⟨l,m,P,hp⟩
  · exact ⟨w,PathChange.refl _ _ _ _ _ _,hh.raise (le_add_of_nonneg_right (by positivity))⟩
  have hp' := hp
  obtain ⟨⟨ha,hl,hb,hx',hy',hc⟩,hs,ht,D₁,D₂,h₁,h₂,hD⟩ := hp'
  have he := (abs_le.mp (hy.within hM hQ hr ho ha hs hl hb ht hx' hy')).1
  have hf := (abs_le.mp (hx.within hK hQ hr ho ha hs hl hb ht hx' hy')).2
  have hg := actionLe_link hc (left_mem_Icc.mpr hl.le) (right_mem_Icc.mpr hl.le) hl
  obtain ⟨w',hh,h'⟩ := replace_chord h.2.2.2.1.1 hs hl ht h₁ h₂
    (show D₁ + rationalCost X l m (w l) (w m) + D₂ ≤ D+(M+K)*δ^((1:ℝ)/10)*Q by
      rw [rationalError,rationalCost_apply _ hl] at he
      rw [rationalError] at hf
      linarith only [he,hf,hg,hD])
  exact ⟨w',hp.change (geodesicsIn_univ _ _ _ _ _) hh,h'⟩

end FPP3
