module

public import FPP3.Braids.NestedRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform cylinder inclusion and slack control across separated radii
-/

public section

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
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}
variable {ι κ : Type*} {y₂ : MarkCenter} {K₀ : ℝ} {ν₀ : Measure Ω}
variable {μ : Measure Ω} [IsProbabilityMeasure μ] {f : Ω → ℝ} {D₀ : Set Ω}
variable {g₀ : ι → Ω → ℝ} {A₀ : ι → Set Ω} {J₂ : κ → ι → Set Ω} {S₀ : Finset κ}
variable {P₀ P₁ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
variable {o₀ : MeshSite ν (1/5) n}
variable {E₀' : MeshSite ν (1/5) n → Set RationalField}
variable {r₀ : ℕ → ℚ} {W₀ H₀ K₁ : ℕ → ℝ} {Y₁ : ℕ → MarkCenter → Set RationalField}
variable {Pₐ : ℕ} {a₃ b₃ : ℚ} {ν' : ProbabilityMeasure RationalField}
variable {r₁ : ℕ → ℚ} {W₁ H₁ K₂ : ℕ → ℝ} {M₁ : ℕ → MarkCenter → Set RationalField}


theorem separated_cylinders (hν : MomentLimit ν) (hM : 1 ≤ M) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1/2 ∧ ∀ {r r' : ℚ} {H H' : ℝ},
      0 < r → 0 < r' → (r':ℝ) ≤ 1 → (r:ℝ) ≤ δ*r' → 0 ≤ H → H ≤ M → 2 ≤ H' →
      localWidth ν r ≤ ε*localWidth ν r' ∧ localGauge ν r ≤ ε*localGauge ν r' ∧
      ∀ (t : ℚ) (z : BraidSpace),
        CylinderInside r (localWidth ν r) H (markCenter r (localWidth ν r) t z)
          r' (localWidth ν r') H' (markCenter r' (localWidth ν r') t z) := by
  have hp := zero_lt_one.trans_le hM
  obtain ⟨δ,hδ,hd,hh⟩ := scale_ratios hν (lt_min hε (by positivity : 0 < (M^3+1)⁻¹))
  refine ⟨δ,hδ,hd,?_⟩
  intro r r' H H' hr hr' hu hs hH₀ hH hH'
  have ha : (0:ℝ) < r := by exact_mod_cast hr
  have hb : (0:ℝ) < r' := by exact_mod_cast hr'
  have he := hs.trans (mul_le_mul_of_nonneg_right hd hb.le)
  have he' : (r:ℝ) ≤ 1 := by linarith only [he,hu]
  have hw := localWidth_pos hν ha he'
  have hw' := localWidth_pos hν hb hu
  obtain ⟨hw₁,hg⟩ := hh ha hb hu hs
  refine ⟨hw₁.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hw'.le),
    hg.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) (localGauge_pos hν hb hu).le),?_⟩
  have ht : 2*r ≤ r' := by
    exact_mod_cast (show 2*(r:ℝ) ≤ r' by linarith only [he])
  have hw₂ := hw₁.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) hw'.le)
  have hw₃ := (le_inv_mul_iff₀ (by positivity : 0 < M^3+1)).mp hw₂
  have h₁ := mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ hH₀ hH 3) hw.le
  have h₂ := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by norm_num) hH' 3) hw'.le
  exact fun t z => markCenter_inside hr hr' ht hw hw'
    (by linarith only [hw₃,h₁,h₂,hw']) t z

end FPP3
