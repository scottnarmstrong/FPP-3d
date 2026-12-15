module

public import FPP3.Braids.CoarsePath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transferring offers and their action bounds to the enlarged test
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


theorem test_move_cost (hQ : 0 < Q) (hc : 2*C ≤ min 1 τ₀ * Q) (K : ℝ) :
    min 1 τ₀ * Q+C+C ≤ 2*min 1 τ₀ * Q ∧
    2*min 1 τ₀ * Q ≤ 2*τ₀*Q ∧
    K*Q+C+2*min 1 τ₀ * Q ≤ (K+3)*Q := by
  have he := mul_le_mul_of_nonneg_right (min_le_left (1:ℝ) τ₀) hQ.le
  have hf := mul_le_mul_of_nonneg_right (min_le_right (1:ℝ) τ₀) hQ.le
  exact ⟨by linarith only [hc],by linarith only [hf],by linarith only [hQ,hc,he]⟩

theorem TestMove.offer (hm : TestMove ν X Y R C r y₀ a b U) (hx : TypicalField X)
    (hy : TypicalField Y) (hℓ : 1 ≤ ℓ) (hR : 0 ≤ R) (hr : 0 < r)
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r)
    (hc : 2*C ≤ min 1 τ₀ * localGauge ν r) (he : centerValid r y₀)
    (hw : CoarsePath ν X ℓ p₀ R K Λ τ₀ r y₀ w) :
    ∃ v, PathChange (localTime r (centerTime r y₀) a) (localTime r (centerTime r y₀) b)
        (testStart r y₀) (testStop r y₀) (closedBall 0 (2*R)) (testTrack ν r y₀ w) v ∧
      TestOffer ν Y ℓ p₀ R K τ₀ hr y₀ v := by
  obtain ⟨hh,hg,ha,hb,hU⟩ := hm
  obtain ⟨hv,ht,_,hA⟩ := hw
  obtain ⟨h₁,h₂,h₃⟩ := test_move_cost hQ hc K
  obtain ⟨w',hp,hf⟩ := hh.near hg hx hy hℓ hv h₁
  have hl := hp.on_test hr ha hb he hU
  have hs := hh.segment_bound hy hℓ hf hp (le_max_left _ _) (mark_order hr he)
    (min_le_left _ _) ha hb hA
  refine ⟨_,hl,hf.test_price hy hℓ he hr hW hQ h₂ (hl.tracksIn hR ht) _,?_⟩
  apply (localTrack_action_iff hr hW hQ (centerTime r y₀) (testPoint ν r y₀)
    (test_order hr he).le).mpr
  rw [testStart,testStop,worldTime_local hr,worldTime_local hr]
  exact hs.raise h₃

end FPP3
