module

public import FPP3.Braids.SelectedSlabs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A countable family of open covers and larger closed neighborhoods
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {I I₁ I₂ : Finset ℕ}


noncomputable def innerCover (d₀ : ℝ) (I : Finset ℕ) : Set BraidSpace :=
  ⋃ i ∈ I, ball (denseSeq BraidSpace i) (d₀/16)

noncomputable def outerCover (d₀ : ℝ) (I : Finset ℕ) : Set BraidSpace :=
  ⋃ i ∈ I, closedBall (denseSeq BraidSpace i) (d₀/4)

theorem innerCover_open (d₀ : ℝ) (I : Finset ℕ) : IsOpen (innerCover d₀ I) :=
  isOpen_iUnion fun _ => isOpen_iUnion fun _ => isOpen_ball

theorem outerCover_closed (d₀ : ℝ) (I : Finset ℕ) : IsClosed (outerCover d₀ I) :=
  I.finite_toSet.isClosed_biUnion (fun _ _ => isClosed_closedBall)

theorem cover_expansion (hd : 0 < d₀) (hx : x ∈ innerCover d₀ I) (hy : dist x y ≤ d₀/8) :
    y ∈ outerCover d₀ I := by
  obtain ⟨i,hi,hh⟩ := mem_iUnion₂.mp hx
  refine mem_iUnion₂.mpr ⟨i,hi,mem_closedBall.mpr ?_⟩
  have he := dist_triangle y x (denseSeq BraidSpace i)
  rw [dist_comm y x] at he
  linarith only [he,hy,mem_ball.mp hh,hd]

theorem finite_entrance_cover (hd : 0 < d₀) (hs : IsCompact S) :
    ∃ I : Finset ℕ, S ⊆ innerCover d₀ I ∧
      ∀ y ∈ outerCover d₀ I, ∃ x ∈ S, dist x y < d₀/3 := by
  classical
  let V (i : ℕ) := ball (denseSeq BraidSpace i) (d₀/16)
  have he : S ⊆ ⋃ i, V i := by
    intro x _
    obtain ⟨n,hn⟩ := (denseRange_denseSeq BraidSpace).exists_mem_open isOpen_ball
      (show (ball x (d₀/16)).Nonempty from ⟨x,mem_ball_self (by positivity)⟩)
    exact mem_iUnion.mpr ⟨n,mem_ball.mpr (by rw [dist_comm]; exact mem_ball.mp hn)⟩
  obtain ⟨J,hJ⟩ := hs.elim_finite_subcover V (fun _ => isOpen_ball) he
  refine ⟨J.filter (fun i => (S ∩ V i).Nonempty),?_,?_⟩
  · intro x hx
    obtain ⟨i,hi,hh⟩ := mem_iUnion₂.mp (hJ hx)
    exact mem_iUnion₂.mpr ⟨i,Finset.mem_filter.mpr ⟨hi,x,hx,hh⟩,hh⟩
  intro y hy
  obtain ⟨i,hi,hu⟩ := mem_iUnion₂.mp hy
  obtain ⟨x,hx,hv⟩ := (Finset.mem_filter.mp hi).2
  refine ⟨x,hx,?_⟩
  have ht := dist_triangle x (denseSeq BraidSpace i) y
  rw [dist_comm (denseSeq BraidSpace i) y] at ht
  linarith only [ht,mem_ball.mp hv,mem_closedBall.mp hu,hd]

end FPP3
