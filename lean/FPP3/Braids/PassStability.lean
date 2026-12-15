module

public import FPP3.Braids.TestStability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common perturbation budget for two stability tests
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


def PairStable (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (R K Λ τ δ : ℝ) (r : ℚ) (y : MarkCenter) :=
  CoarseStable ν X ℓ 0 R K Λ τ δ r y ∧ CoarseStable ν X ℓ p R K Λ τ δ r y

def BothStable (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (R K Λ τ₁ τ₂ δ₁ δ₂ : ℝ) (r : ℚ) (y : MarkCenter) :=
  PairStable ν X ℓ p R K Λ τ₁ δ₁ r y ∧ PairStable ν X ℓ p R K Λ τ₂ δ₂ r y

theorem TestMove.pair (hm : TestMove ν X Y R C r y₀ a b U)
    (hν : MomentLimit ν) (hx : TypicalField X) (hy : TypicalField Y) (hℓ : 1 ≤ ℓ)
    (hR : 0 ≤ R) (hΛ : 0 ≤ Λ) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (he : centerValid r y₀)
    (hc : 2*C ≤ min 1 τ₀ * localGauge ν r)
    (hu : (b:ℝ)-a ≤ T*(r:ℝ)) (ht : T ≤ 1/20) (hd : 2*Λ*√T ≤ δ/2)
    (hg : Y ∉ familyAlarm ν ℓ p₀ R (K+3) τ₀ δ r y₀) :
    PairStable ν X ℓ p₀ R K Λ τ₀ δ r y₀ :=
  ⟨hm.stable hν hx hy hℓ hR hΛ hr hr' he hc hu ht hd (fun h => hg (.inl h)),
   hm.stable hν hx hy hℓ hR hΛ hr hr' he hc hu ht hd (fun h => hg (.inr h))⟩

theorem stability_time (Λ : ℝ) (hδ : 0 < δ) :
    ∃ T : ℝ, 0 < T ∧ T ≤ 1/20 ∧ 2*Λ*√T ≤ δ/2 := by
  have hh : Tendsto (fun t : ℝ => 2*Λ*√t) (𝓝[>] 0) (𝓝 0) := by
    have h : Tendsto (fun t : ℝ => 2*Λ*√t) (𝓝[>] 0) (𝓝 (2*Λ*√0)) :=
      (continuous_const.mul Real.continuous_sqrt).continuousAt.continuousWithinAt
    simpa only [Real.sqrt_zero,mul_zero] using h
  obtain ⟨t,ht,hu⟩ := (dyadicSize_small.eventually
    ((eventually_nhdsWithin_of_eventually_nhds (gt_mem_nhds (by norm_num : (0:ℝ)<1/20))).and
      (hh.eventually (gt_mem_nhds (half_pos hδ))))).exists
  exact ⟨_,dyadicSize_pos t,ht.le,hu.le⟩

end FPP3
