module

public import FPP3.Braids.PathLocalPosition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local endpoint prices viewed toward their respective boundaries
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
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


noncomputable def localArrival (ν : ProbabilityMeasure RationalField) (r t : ℚ)
    (z : BraidSpace) (X : RationalField) (ℓ : ℝ) (p : BraidSpace)
    (a : ℚ) (x : BraidSpace) : ℝ :=
  arrivalPrice X ℓ p (worldTime r t a) (worldPoint (localWidth ν r) z x) / localGauge ν r

noncomputable def localDeparture (ν : ProbabilityMeasure RationalField) (r t : ℚ)
    (z : BraidSpace) (X : RationalField) (a : ℚ) (x : BraidSpace) : ℝ :=
  departurePrice X (worldTime r t a) (worldPoint (localWidth ν r) z x) / localGauge ν r

def profileBoundary (σ : Bool) (a b : ℚ) := if σ then a else b

def Towards (σ : Bool) (s l : ℚ) := if σ then l < s else s < l

def DirectedProfile (X : RationalField) (σ : Bool) (a b : ℚ)
    (f : ℚ → BraidSpace → ℝ) (V M : ℝ) : Prop :=
  (∀ x y, |f (profileBoundary σ a b) x - f (profileBoundary σ a b) y| ≤ V * dist x y) ∧
  (∀ s ∈ Icc a b, ∀ l ∈ Icc a b, Towards σ s l → ∀ x y,
    f s x ≤ arcCost X s l x y + f l y) ∧
  (∀ s ∈ Icc a b, ∀ l ∈ Icc a b, Towards σ s l → ∀ H B : ℝ, 1 ≤ H → 1 ≤ B →
    |(s:ℝ)| ≤ B → ∀ x : BraidSpace, ‖x‖ ≤ H →
      ∃ y : BraidSpace, ‖y‖ ≤ M * arcScale H B s l ∧
        f s x = arcCost X s l x y + f l y)

theorem DirectedProfile.raise (h : DirectedProfile X σ a b f V M)
    (hV : V ≤ u) (hM : M ≤ U) : DirectedProfile X σ a b f u U := by
  refine ⟨fun x y => (h.1 x y).trans (mul_le_mul_of_nonneg_right hV dist_nonneg),h.2.1,?_⟩
  intro s hs l hl ht H B hH hB hb x hx
  obtain ⟨y,hy,he⟩ := h.2.2 _ hs _ hl ht H B hH hB hb x hx
  exact ⟨y,hy.trans (mul_le_mul_of_nonneg_right hM
    (zero_le_one.trans (arcScale_one hH B s l))),he⟩

theorem worldPoint_distance (hW : 0 < W) (z x : BraidSpace) :
    dist (worldPoint W z x) z = ‖x‖ * W := by
  rw [worldPoint,dist_eq_norm,add_sub_cancel_right,norm_smul,Real.norm_eq_abs,
    abs_of_pos hW,mul_comm]

end FPP3
