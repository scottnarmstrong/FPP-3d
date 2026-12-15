module

public import FPP3.Braids.ExcursionChord
public import FPP3.Braids.LocalAgreement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Replacing an arbitrary part of a path between visits by a confined chord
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


def BoxRepair (Y : RationalField) (t r : ℚ) (z : BraidSpace) (W R : ℝ) : Prop :=
  ∀ a b, t ≤ a → a < b → b ≤ t+r → ∀ w C, InteriorSegment Y t (t+r) z (4*W) a b w C →
    ∃ w', w' a = w a ∧ w' b = w b ∧ (∀ l ∈ Icc a b, dist (w' l) z ≤ R*W) ∧
      ActionLe Y w' (Icc a b) a b C

theorem BoxOutcome.repair (h : BoxOutcome X Y t r z W Q R H B)
    (hW : 0 < W) (hR : 24 ≤ R) (hM : 0 ≤ M)
    (hc : CylinderError X t (t+r) z (R*W) M) (ht : 4*M*(r:ℝ) ≤ (R*W/3)^2) :
    BoxRepair Y t r z W R := by
  intro a b ha hab hb w C hw
  have he : 4*W ≤ R*W/3/2 := by
    linarith only [mul_le_mul_of_nonneg_right hR hW.le]
  have hs : SameSpatialActions (ball z (R*W/3/4))ᶜ Y X :=
    h.2.1.symm.2.2.2.2.2.mono
      (compl_subset_compl.mpr (ball_subset_ball (by linarith only [he])))
  have h₀ : (b:ℝ)-a ≤ r := by
    have hh : b-a ≤ r := by linarith only [ha,hb]
    exact_mod_cast hh
  have h₁ := (mul_le_mul_of_nonneg_left h₀ (by positivity)).trans ht
  have hh : 3*(R*W/3) = R*W := by ring
  have hd := hc.mono ha hb hh.le le_rfl
  have h₂ : 0 < R := by linarith only [hR]
  obtain ⟨v,hv,hv',hf,hg⟩ := hd.short_chord (by positivity) hM h₁ h.2.1.2.2.2.1 h.1 hs hab
    (hw.2.2.2.1.trans he) (hw.2.2.2.2.1.trans he)
  rw [hh] at hf
  have hu := action_arcCost hab.le hw.2.2.2.2.2
  rw [arcCost_ordered _ hab.le] at hu
  exact ⟨v,hv,hv',hf,hg.raise hu⟩

theorem BoxOutcome.restored_price (h : BoxOutcome X Y t r z W Q R H B)
    (hr : BoxRepair Y t r z W R) (hw : InteriorSegment Y t (t+r) z (4*W) a b w C) :
    -B*Q < C := by
  obtain ⟨v,_,_,hv,hv'⟩ := hr a b hw.1 hw.2.1 hw.2.2.1 w C hw
  exact h.2.2.2 a b hw.1 hw.2.1 hw.2.2.1 v hv C hv'

end FPP3
