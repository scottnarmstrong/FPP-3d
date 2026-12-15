module

public import FPP3.Braids.CylinderNesting
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform smallness of time, space and cost ratios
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


theorem localWidth_small (hν : MomentLimit ν) (hd : 0 < d) (hdu : d ≤ u) (hu : u ≤ 1) :
    localWidth ν d / localWidth ν u ≤ (d/u)^((1:ℝ)/5) := by
  have hp := hd.trans_le hdu
  have hh := localGauge_small hν hd hdu hu
  have ht := div_pos hd hp
  have hs : d/u ≤ (d/u)^((1:ℝ)/5) := by
    exact (Real.rpow_one _).symm.trans_le (Real.rpow_le_rpow_of_exponent_ge ht
      ((div_le_one hp).mpr hdu) (by norm_num))
  have hg := div_pos (localGauge_pos hν hd (hdu.trans hu)) (localGauge_pos hν hp hu)
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [localWidth_div_sq hν hd (hdu.trans hu) hp hu,sq ((d/u)^((1:ℝ)/5))]
  exact mul_le_mul hs hh hg.le (by positivity)

theorem scale_ratios (hν : MomentLimit ν) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1/2 ∧ ∀ {d u : ℝ}, 0 < d → 0 < u → u ≤ 1 → d ≤ δ*u →
      localWidth ν d ≤ ε*localWidth ν u ∧ localGauge ν d ≤ ε*localGauge ν u := by
  have hp : Tendsto (fun u : ℝ => u) (𝓝[>] 0) (𝓝 0) := nhdsWithin_le_nhds
  have he := hp.rpow_const (Or.inr (by norm_num : (0:ℝ) ≤ 1/5))
  rw [Real.zero_rpow (by norm_num : (1:ℝ)/5 ≠ 0)] at he
  obtain ⟨δ,hδ,hl,hr⟩ := ((show ∀ᶠ u : ℝ in 𝓝[>] 0, 0 < u from self_mem_nhdsWithin).and
    ((hp.eventually (gt_mem_nhds (by norm_num : (0:ℝ)<1/2))).and
      (he.eventually (gt_mem_nhds hε)))).exists
  refine ⟨δ,hδ,le_of_lt hl,?_⟩
  intro d u hd hu hu' hh
  have hs : d ≤ u := hh.trans (mul_le_of_le_one_left hu.le
    ((le_of_lt hl).trans (by norm_num)))
  have ht := (Real.rpow_le_rpow (div_nonneg hd.le hu.le) ((div_le_iff₀ hu).mpr hh)
    (by norm_num : (0:ℝ) ≤ 1/5)).trans (le_of_lt hr)
  exact ⟨(div_le_iff₀ (localWidth_pos hν hu hu')).mp ((localWidth_small hν hd hs hu').trans ht),
    (div_le_iff₀ (localGauge_pos hν hu hu')).mp ((localGauge_small hν hd hs hu').trans ht)⟩

end FPP3
