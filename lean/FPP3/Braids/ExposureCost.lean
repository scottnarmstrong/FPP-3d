module

public import FPP3.Braids.ChainExposure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Power bound for the measurable chain cover
-/

public section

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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}


theorem PreparedRows.exposed_cost
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ M₄ M S r₀ H₀)
    (h' : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₁' δ₃ δ₄ ε ζ θ c₁ L₁ M₀ M₃ S₁ r₁ H₁)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1) (hb : b₀ ≤ 1) (hb' : b₁' ≤ 1) (hP : 0 < Pₐ)
    (hs : TerminalSpacing ν n η b₀ M₃)
    (hc : CoarseCharge ν n Pₐ (δ*δ₀) C (markingCost (markingRadius L₁ M₃)/c₁)
      (markingCost (markingRadius L₀ M)/c) η)
    (hα : 0 < δ*δ₀) (hξ : 0 ≤ ξ)
    (hξ' : markingCost (markingRadius L₀ M)/c*ξ ≤ Real.exp (-4/(δ*δ₀)))
    (hn : RowsNested ν n S r₀ H₀ Pₐ) (hf : SmallFailures ν S r₀ H₀ M₁ ξ)
    (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂)
    (hA : MeasurableSet A₀) (hA' : (ν : Measure RationalField).real A₀ ≤ 4*(dyadicSize n)^16) :
    occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂
      (chainExposure ν n ℓ p₀ (markingRadius L₀ M) c r₀ H₀ (closeSlack ν θ r₀ H₀)
        M₁ S Pₐ (δ*δ₀) (markingRadius L₁ M₃) c₁ r₁ H₁ (closeSlack ν θ r₁ H₁) S₁ A₀) ≤
      massCeiling n d B *
      (chainFactor C (markingCost (markingRadius L₁ M₃)/c₁) (markingCost (markingRadius L₀ M)/c) *
      (n:ℝ) * (dyadicSize n)^((1:ℝ)/(2*Pₐ)-((51:ℝ)/20)*η)) := by
  have hl := h.1
  have hℓ := h.2.2.1
  have hd := h.2.2.2.1
  have hB := h.2.2.2.2.1
  have hm := h.markRows hν
  have hm' := h'.markRows hν
  have hj := fun {j} (hj : j ∈ S₁) => h'.scales hb' hj
  obtain ⟨hn₁,hn₂,hn₃,hn₄⟩ := hc
  refine (coarse_failure_mass hν hg hC hη hℓ h'.1.radius h'.1.2.2.1 (hs.rows hν h h' hb')
    (fun j hj => (hm' j hj).1) (fun _ hj' => (hj hj').1) (fun _ hj' => (hj hj').2.1)
    (fun j hj => (hm' j hj).2.2.2.2) hm hl.radius hl.2.2.1 hn hf hξ hξ' hP hα
    (fun _ hi => (h.scales hb hi).2.2) hn₁ hn₂ hn₃ h₁.1 h₂.1 hd hB
    (measurableSet_chainExposure hf hA _ _ _ _ _ _ _ _ _ _ _ _ _)
    (fun _ _ he _ => chainExposure_mem.mp he)).trans ?_
  exact mul_le_mul_of_nonneg_left (hn₄ S₁ (fun _ hi => (hj hi).2.2) _ measureReal_nonneg hA')
    (massCeiling_nonneg hd hB _)

end FPP3
