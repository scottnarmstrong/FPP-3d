module

public import FPP3.Braids.MarkFailure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two tolerances on both families with a prescribed conditional budget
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


theorem SmallFailures.union (h₁ : SmallFailures ν S r₀ H₀ M₁ ξ₁)
    (h₂ : SmallFailures ν S r₀ H₀ M₂ ξ₂) (h : ξ₁+ξ₂ ≤ ξ) :
    SmallFailures ν S r₀ H₀ (fun j y => M₁ j y ∪ M₂ j y) ξ := by
  intro j hj y
  obtain ⟨hm,hp⟩ := h₁ j hj y
  obtain ⟨hn,hq⟩ := h₂ j hj y
  refine ⟨hm.union hn,?_⟩
  intro A hA
  dsimp only
  rw [inter_union_distrib_left]
  refine (measureReal_union_le _ _).trans ((add_le_add (hp _ hA) (hq _ hA)).trans ?_)
  rw [← add_mul]
  exact mul_le_mul_of_nonneg_right h measureReal_nonneg

def CoarseTolerance (R K τ δ ξ : ℝ) :=
  0 < τ ∧ 0 < δ ∧ RowTolerance (2*R) (3*R) K (2*τ) (δ/2) (1/20) (ξ/4)

theorem coarse_tolerance (hR : 0 < R) (K : ℝ) (hδ : 0 < δ) (hξ : 0 < ξ) :
    ∃ τ : ℝ, CoarseTolerance R K τ δ ξ := by
  obtain ⟨τ,hτ,hh⟩ := row_tolerance (by positivity : 0 ≤ 2*R)
    (by linarith only [hR] : 2*R < 3*R) K (half_pos hδ)
    (by norm_num : (0:ℝ) < 1/20) (by positivity : 0 < ξ/4)
  exact ⟨τ/2,half_pos hτ,hδ,by rwa [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)]⟩

def familyAlarm (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p : BraidSpace)
    (R K τ δ : ℝ) (r : ℚ) (y : MarkCenter) :=
  testFailure ν ℓ 0 (2*R) (3*R) K (2*τ) (δ/2) (1/20) r y ∪
  testFailure ν ℓ p (2*R) (3*R) K (2*τ) (δ/2) (1/20) r y

def coarseAlarm (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p : BraidSpace)
    (R K τ₁ τ₂ δ₁ δ₂ : ℝ) (r₀ : ℕ → ℚ) (j : ℕ) (y : MarkCenter) :=
  familyAlarm ν ℓ p R K τ₁ δ₁ (r₀ j) y ∪ familyAlarm ν ℓ p R K τ₂ δ₂ (r₀ j) y

theorem CoarseTolerance.alarm (h : CoarseTolerance R K τ₁ δ₁ ξ)
    (h' : CoarseTolerance R K τ₂ δ₂ ξ)
    (hν : MomentLimit ν) (hs : RecordedRows ν S r₀) (hH : ∀ j ∈ S, 3*R < (H₀ j)^3)
    (ℓ : ℝ) (p : BraidSpace) :
    SmallFailures ν S r₀ H₀ (coarseAlarm ν ℓ p R K τ₁ τ₂ δ₁ δ₂ r₀) ξ := by
  have ha := h.2.2 ν hν S r₀ H₀ hs hH ℓ
  have hb := h'.2.2 ν hν S r₀ H₀ hs hH ℓ
  have he : ξ/4+ξ/4 ≤ ξ/2 := by linarith
  exact ((ha 0).union (ha p) he).union ((hb 0).union (hb p) he) (add_halves ξ).le

end FPP3
