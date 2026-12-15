module

public import FPP3.Braids.NestedEdges
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fine radius at the end of each failed chain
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
variable {J₁' : Finset (MeshSite ν (1/5) n)} {R₁ c₁ c₂ τ₀ : ℝ} {S₁ : Finset ℕ}


theorem FineNested.transfer (hn : FineNested ν n S r₀ H₀ r H) (i : ℕ)
    (hi : i ∈ S) (hG : ∀ o ∈ J₁', rowCenters ν n r₀ i o = y₀)
    (hz : y₁ ∈ J₁'.image (meshCenter ν r)) :
    rowExterior ν r₀ H₀ i y₀ ≤ markExterior r (localWidth ν r) H y₁ := by
  obtain ⟨o,ho,rfl⟩ := Finset.mem_image.mp hz
  rw [← hG o ho]
  exact hn i hi o

theorem FineNested.terminal (hf : FineNested ν n S r₀ H₀ r H)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) K)
    (hK : 1 ≤ K) (hr : 0 < r) (hh : dyadicSize n ≤ (r:ℝ)) (hβ : β ≤ 1)
    (hr' : (r:ℝ) ≤ (dyadicSize n)^(1-β)) (hℓ : 1 ≤ ℓ)
    (hK₀ : 0 ≤ K₀) (hR : 0 ≤ R) (hc₁ : 0 < c₁) (p : BraidSpace) :
    ChainTerminal (ν : Measure RationalField) (rowExterior ν r₀ H₀) (rowCenters ν n r₀)
      (FineMark ν n ℓ p R c₁ r H K₀) S (fineBill K β n * (markingCost R/c₁)) := by
  have hp := dyadicSize_pos n
  have hw := localWidth_pos hν (hp.trans_le hh)
    (hr'.trans (Real.rpow_le_one hp.le (dyadicSize_le n) (sub_nonneg.mpr hβ)))
  intro i hi y G hG E hE
  have he : MeasurableSet E := rowExterior_le _ _ _ _ _ _ hE
  have he' : ∀ z ∈ G.image (meshCenter ν r), MeasurableSet[markExterior r (localWidth ν r) H z] E :=
    fun _ hz => hf.transfer i hi hG hz _ hE
  let g (z : MarkCenter) := (ν : Measure RationalField).real
    (E ∩ probableMark ν ℓ 0 p K₀ R r (localWidth ν r) H c₁ z)
  have hc : ∀ y, ∀ T : Finset (MeshSite ν (1/5) n), (∀ o ∈ T, meshCenter ν r o = y) →
      (T.card:ℝ) ≤ fineBill K β n :=
    fun _ _ ht => fine_center_count hν hg hK hr hh hβ hr' ht
  rw [mul_assoc (fineBill K β n)]
  exact (fiber_cost G (meshCenter ν r) g (fun _ => measureReal_nonneg) hc).trans
    (mul_le_mul_of_nonneg_left (probableMark_count hν hℓ hK₀ hR hr hw hc₁ 0 p he he')
      (fineBill_nonneg hK _ _))

end FPP3
