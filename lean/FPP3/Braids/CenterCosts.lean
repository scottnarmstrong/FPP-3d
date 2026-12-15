module

public import FPP3.Braids.ProbableMark
public import FPP3.Braids.FineCenterCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From a count on marked centers to a cost on mesh sites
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
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}
variable {ι κ : Type*} {y₂ : MarkCenter} {K₀ : ℝ} {ν₀ : Measure Ω}


theorem fiber_cost [DecidableEq κ] (G : Finset ι) (f : ι → κ) (g : κ → ℝ)
    (hg : ∀ i, 0 ≤ g i) (h : ∀ y, ∀ T : Finset ι, (∀ o ∈ T, f o = y) → (T.card:ℝ) ≤ C) :
    ∑ i ∈ G, g (f i) ≤ C * ∑ y ∈ G.image f, g y := by
  rw [← Finset.sum_fiberwise_of_maps_to' (fun _ => Finset.mem_image_of_mem f) g,Finset.mul_sum]
  refine Finset.sum_le_sum fun y _ => ?_
  rw [Finset.sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (h y _ (fun _ hi => (Finset.mem_filter.mp hi).2)) (hg y)

noncomputable def fineBill (K β : ℝ) (n : ℕ) :=
  507*K*(dyadicSize n)^(-((51:ℝ)/20)*β)

theorem fineBill_nonneg (hK : 1 ≤ K) (β : ℝ) (n : ℕ) : 0 ≤ fineBill K β n := by
  have hp := dyadicSize_pos n
  have hk := zero_le_one.trans hK
  unfold fineBill
  positivity

theorem meshCenter_sum (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hr : 0 < r) (hh : dyadicSize n ≤ (r:ℝ)) (hβ : β ≤ 1)
    (hr' : (r:ℝ) ≤ (dyadicSize n)^(1-β)) (J : MarkCenter → Set Ω)
    (ν₀ : Measure Ω) (hJ : ∀ G : Finset MarkCenter, ∑ y ∈ G, ν₀.real (J y) ≤ C) :
    ∑ o : MeshSite ν (1/5) n, ν₀.real (J (meshCenter ν r o)) ≤ fineBill K β n * C := by
  refine (fiber_cost _ (meshCenter ν r) (fun y => ν₀.real (J y))
    (fun _ => measureReal_nonneg) (C:=fineBill K β n) ?_).trans
    (mul_le_mul_of_nonneg_left (hJ _) (fineBill_nonneg hK _ _))
  exact fun _ _ hf => fine_center_count hν hg hK hr hh hβ hr' hf

theorem probableMark_bill (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hr : 0 < r) (hh : dyadicSize n ≤ (r:ℝ)) (hβ : β ≤ 1)
    (hr' : (r:ℝ) ≤ (dyadicSize n)^(1-β))
    (hℓ : 1 ≤ ℓ) (hK₀ : 0 ≤ K₀) (hB : 0 ≤ B) (hW : 0 < W) (hc : 0 < c)
    (p q : BraidSpace) (H : ℝ) :
    ∑ o : MeshSite ν (1/5) n, (ν : Measure RationalField).real
      (probableMark ν ℓ p q K₀ B r W H c (meshCenter ν r o)) ≤
        fineBill K β n * (markingCost B/c) :=
  meshCenter_sum hν hg hK hr hh hβ hr' _ (ν : Measure RationalField)
    (fun G => probableMark_total hν hℓ hK₀ hB hr hW hc p q G H)

end FPP3
