module

public import FPP3.Braids.ControlledMove
public import FPP3.Braids.MarkChain
public import FPP3.Braids.RecordSelection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous deterministic choice of the levels on all selected radii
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


def LoweringRows (ν : ProbabilityMeasure RationalField) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (ε ζ c K M : ℝ) : Prop :=
  ∀ j ∈ S, ∃ hr : 0 < r₀ j, (r₀ j:ℝ) ∈ Ioc (dyadicSize (j+1)) (dyadicSize j) ∧
    H₀ j ∈ Icc K M ∧ LoweringLevel ν hr (H₀ j) ε ζ c

noncomputable def closeSlack (ν : ProbabilityMeasure RationalField) (θ : ℝ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (j : ℕ) : ℝ := θ * H₀ j * localGauge ν (r₀ j)

theorem LoweringRows.markRows (h : LoweringRows ν S r₀ H₀ ε ζ c K M)
    (hν : MomentLimit ν) (hθ : 0 ≤ θ) :
    MarkRows ν S r₀ H₀ (closeSlack ν θ r₀ H₀) M := by
  intro j hj
  obtain ⟨hr,hh,hH,hl⟩ := h j hj
  have hp : (0:ℝ) < r₀ j := by exact_mod_cast hr
  exact ⟨hr,hh,localWidth_pos hν hp hl.1,⟨hl.2.1,hH.2⟩,
    mul_nonneg (mul_nonneg hθ (by linarith only [hl.2.1])) (localGauge_pos hν hp hl.1).le⟩

theorem LoweringRows.success (h : LoweringRows ν S r₀ H₀ ε ζ c K M)
    (hν : MomentLimit ν) (hc : 0 < c) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ j ∈ S, ∀ hr : 0 < r₀ j, ∀ y : MarkCenter,
      centerValid (r₀ j) y → MarkSuccess ν hr (H₀ j) ε ζ c y X := by
  refine ae_all_iff.mpr fun j => ae_all_iff.mpr fun hj => ae_all_iff.mpr fun hr =>
    ae_all_iff.mpr fun y => ae_all_iff.mpr fun hy => ?_
  obtain ⟨_,_,_,hl⟩ := h j hj
  exact hl.markSuccess hν hc hy

theorem SelectedRecords.lowering (h : SelectedRecords ν (1/5) α β n δ)
    (hl : ∀ i, NearRecord ν (1/5) i → ∃ H ∈ Icc K M,
      LoweringLevel ν (sub_pos.mpr i.property) H ε ζ c) :
    ∃ (S : Finset ℕ) (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ),
      δ*n ≤ (S.card:ℝ) ∧ LoweringRows ν S r₀ H₀ ε ζ c K M ∧
      ∀ j ∈ S, (r₀ j:ℝ) ∈ Icc ((dyadicSize n)^β) ((dyadicSize n)^α) := by
  classical
  obtain ⟨S,T,hS,hT⟩ := h
  let r (j : ℕ) := (T j).val.2-(T j).val.1
  let H (j : ℕ) := if hj : j ∈ S then (hl (T j) (hT j hj).1).choose else K
  have he (j : ℕ) : (r j:ℝ) = stepSize (T j) := stepSize_rat _
  refine ⟨S,r,H,hS,?_,fun j hj => he j ▸ (hT j hj).2.2⟩
  intro j hj
  refine ⟨sub_pos.mpr (T j).property,by rw [he]; exact (hT j hj).2.1,?_⟩
  simp only [H,dite_eq_left hj]
  exact (hl (T j) (hT j hj).1).choose_spec

end FPP3
