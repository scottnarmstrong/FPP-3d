module

public import FPP3.Braids.BoxWitness
public import FPP3.Braids.RetainedSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Deterministic properties of a single successful box change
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


def BoxOutcome (X Y : RationalField) (t r : ℚ) (z : BraidSpace) (W Q R H B : ℝ) : Prop :=
  FieldLe Y X ∧ CylinderAgreement X Y t (t+r) z (4*W) ∧
  (∃ w, w t = z ∧ w (t+r) = z ∧ (∀ l ∈ Icc t (t+r), dist (w l) z ≤ W) ∧
    ActionLe Y w (Icc t (t+r)) t (t+r) (-H*Q)) ∧
  ∀ a b, t ≤ a → a < b → b ≤ t+r → ∀ w,
    (∀ l ∈ Icc a b, dist (w l) z ≤ R*W) → ∀ C, ActionLe Y w (Icc a b) a b C → -B*Q < C

theorem reliable_box (hW : 0 < W) (hQ : 0 < Q) (he : W^2 = (r:ℝ)*Q)
    (h : ReliableChange (boxCrossing hr W Q t z H) (boxFailure hr W Q t z R B)
      t ((t:ℝ)+(r:ℝ)) (ball z (2*W))ᶜ X Y) :
    BoxOutcome X Y t r z W Q R H B := by
  obtain ⟨⟨⟨hl,ha,ht,hs⟩,hx,hy⟩,hb⟩ := h
  refine ⟨hl,⟨lt_add_of_pos_right _ hr,by positivity,hx.1,hy.1,?_,?_⟩,
    boxCrossing_witness hy.1 hr hW hQ he ha,?_⟩
  · rwa [Rat.cast_add]
  · rwa [show 4*W/2 = 2*W by ring]
  exact fun _ _ ha hab hb' _ hw _ hc => boxFailure_lower hy.1 hr hW hQ he hb ha hab hb' hw hc

def BoxTrace (r : ℚ) (W Q R : ℝ) (H₁ B₁ : Bool → ℝ) (N : ℕ)
    (a₀ : ℕ → ℚ) (z₀ : ℕ → BraidSpace) (U₀ : ℕ → Set RationalField)
    (F : ℕ → RationalField) : Prop :=
  ∀ j < N, ∃ l, F j ∈ strengthEvent (U₀ j) l ∧
    BoxOutcome (F j) (F (j+1)) (a₀ j) r (z₀ j) W Q R (H₁ l) (B₁ l)

theorem boxPath_trace (hW : 0 < W) (hQ : 0 < Q) (he : W^2 = (r:ℝ)*Q)
    (h : boxPath hr W Q R H₁ B₁ N a₀ z₀ U₀ X Y) :
    ∃ F, F 0 = X ∧ F N = Y ∧ BoxTrace r W Q R H₁ B₁ N a₀ z₀ U₀ F := by
  obtain ⟨F,hx,hy,hf⟩ := h
  rw [zero_add] at hy
  refine ⟨F,hx,hy,fun j hj => ?_⟩
  obtain ⟨l,hl,hh⟩ := hf j (Nat.zero_le _) (by rwa [zero_add])
  exact ⟨l,hl,reliable_box hW hQ he hh⟩

end FPP3
