module

public import FPP3.Braids.AnchorStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The saving on an anchored step persists under later changes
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


def TubeBridges (X : RationalField) (φ : ℚ → BraidSpace) (J : ℝ)
    (a b t r : ℚ) (z : BraidSpace) (W P Q : ℝ) : Prop :=
  ∀ s ∈ Icc t (t+r), ∀ x, dist x z ≤ 4*W →
    TubeTravel X φ J a s (φ a) x (24*P*Q) ∧ TubeTravel X φ J s b x (φ b) (24*P*Q)

theorem TubeBridges.lower (h : TubeBridges X φ J a b t r z W P₀ Q) (hl : FieldLe Y X) :
    TubeBridges Y φ J a b t r z W P₀ Q :=
  fun _ hs _ hx => ⟨(h _ hs _ hx).1.lower hl,(h _ hs _ hx).2.lower hl⟩

theorem AnchorStep.available (h : AnchorStep φ a b r W t z)
    (h₀ : TubeUnits r W Q P₀ R J) (hX : RegularField X)
    (hc : CylinderError X a b z (R*W) (11*P₀*Q)) :
    TubeBridges X φ J a b t r z W P₀ Q :=
  fun _ hs _ hx => h.bridges h₀ hX hc hs hx

theorem BoxOutcome.tube (h : BoxOutcome X Y t r z W Q R H B)
    (h₀ : TubeUnits r W Q P₀ R J) (hs : AnchorStep φ a b r W t z) :
    TubeTravel Y φ J t (t+r) z z (-H*Q) := by
  obtain ⟨w,ha,hb,hw,he⟩ := h.2.2.1
  obtain ⟨hl,_,hu,_⟩ := hs.order h₀.1
  have hh : W ≤ R*W := by
    exact le_mul_of_one_le_left h₀.range.1.le
      ((by norm_num : (1:ℝ) ≤ 100).trans h₀.range.2.2.2.1)
  exact ⟨w,ha,hb,h₀.tube (fun _ hi => (hw _ hi).trans hh)
    (fun _ hi => hs.2.2.2 _ (Icc_subset_Icc hl.le hu.le hi)),he⟩

theorem BoxOutcome.gain (h : BoxOutcome X Y t r z W Q R H B)
    (h₀ : TubeUnits r W Q P₀ R J) (hs : AnchorStep φ a b r W t z)
    (hb : TubeBridges X φ J a b t r z W P₀ Q) :
    TubeTravel Y φ J a b (φ a) (φ b) ((-H+48*P₀)*Q) := by
  obtain ⟨hl,hm,hu,_⟩ := hs.order h₀.1
  have hw := h₀.range.1
  have hz : dist z z ≤ 4*W := by rw [dist_self]; positivity
  have h₁ := ((hb _ (left_mem_Icc.mpr hm.le) _ hz).1.lower h.1)
  have h₂ := ((hb _ (right_mem_Icc.mpr hm.le) _ hz).2.lower h.1)
  have hy := h.2.1.2.2.2.1.1
  exact (h₁.join (h.tube h₀ hs) hy hl.le hm.le le_rfl).join h₂ hy
    (hl.trans hm).le hu.le (by linarith)

end FPP3
