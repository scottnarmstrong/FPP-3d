module

public import FPP3.Braids.MarkCenter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# How a change from disjoint prefixes to forced meeting limits the grid times
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}


def SeparateUntil (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (K : ℝ) (s : ℚ) : Prop :=
  ∃ w w' : RationalTrajectory, FreeNear X ℓ p K w ∧ FreeNear X ℓ q K w' ∧
    Disjoint (trackGraph 0 s w) (trackGraph 0 s w')

theorem SeparateUntil.earlier (h : SeparateUntil X ℓ p q K t) (hst : s ≤ t) :
    SeparateUntil X ℓ p q K s := by
  obtain ⟨w,w',hp,hq,hd⟩ := h
  have he (v : RationalTrajectory) : trackGraph 0 s v ⊆ trackGraph 0 t v :=
    closure_mono (image_mono (Icc_subset_Icc le_rfl hst))
  exact ⟨w,w',hp,hq,hd.mono (he w) (he w')⟩

def MarkedMeeting (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (K B : ℝ)
    (r : ℚ) (W : ℝ) (y : MarkCenter) : Prop :=
  SeparateUntil X ℓ p q K (centerTime r y - 12*r) ∧
  ¬SeparateUntil X ℓ p q K (centerTime r y - 4*r) ∧
  ∀ w : RationalTrajectory, FreeNear X ℓ p K w →
    dist (w (centerTime r y - 4*r)) (centerPosition W y) ≤ B*W

theorem MarkedMeeting.time (h : MarkedMeeting X ℓ p q K B r W y₀)
    (h' : MarkedMeeting X ℓ p q K B r W y₁) (hr : 0 < r) :
    y₀.1 ≤ y₁.1 + 8 := by
  have ht : centerTime r y₀ - 12*r < centerTime r y₁ - 4*r :=
    lt_of_not_ge fun he => h'.2.1 (h.1.earlier he)
  unfold centerTime at ht
  have hh : (y₀.1:ℚ) ≤ y₁.1 + 8 :=
    le_of_mul_le_mul_right (by linarith only [ht]) hr
  exact_mod_cast hh

theorem MarkedMeeting.labels (h : MarkedMeeting X ℓ p q K B r W y₀)
    (hW : 0 < W) (hB : 0 ≤ B) (hw : FreeNear X ℓ p K w) :
    y₀.2 - siteLabel W (w (centerTime r y₀ - 4*r)) ∈ siteLabels W ((B+1)*W) :=
  near_label_offset hW hB (h.2.2 _ hw)

end FPP3
