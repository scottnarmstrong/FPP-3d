module

public import FPP3.Braids.LoweringRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# At every ready radius the same conditional estimates hold for all targets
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


def RowLowering (ν : ProbabilityMeasure RationalField) (n : ℕ) (S : Finset ℕ)
    (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (ε ζ c L : ℝ) (X : RationalField) : Prop :=
  ∀ j ∈ S, ∀ hr : 0 < r₀ j, ∀ o : MeshSite ν (1/5) n,
    centerValid (r₀ j) (meshCenter ν (r₀ j) o) →
    LocalCertified ν (meshSiteTime o) (meshSitePoint o) (meshRenewal ν n r₀ H₀ o) L j X →
    ∀ D, MeasurableSet D →
    (∀ Y Z, ControlledMove ν hr (H₀ j) ε ζ L (meshSiteTime o) (meshSitePoint o) X Y Z → Z ∈ D) →
    c ≤ (meshRenewal ν n r₀ H₀ o j X).real D

theorem LoweringRows.targets (h : LoweringRows ν S r₀ H₀ ε ζ c K M)
    (hν : MomentLimit ν) (hc : 0 < c) (n : ℕ) (L : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), RowLowering ν n S r₀ H₀ ε ζ c L X := by
  filter_upwards [h.success hν hc] with X hx
  intro j hj hr o hy hl D hd hh
  obtain ⟨_,hk,_,_⟩ := h j hj
  exact (hx j hj hr _ hy).controlled hk hl rfl hd hh

theorem ready_rows (hν : MomentLimit ν) (hδ : 0 < δ) (hK : 0 < K) (hM : 0 ≤ M) :
    ∃ L : ℝ, 0 ≤ L ∧ ∀ᶠ n : ℕ in atTop, ∀ S : Finset ℕ, K*(n:ℝ) ≤ S.card →
    ∀ (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ) (ε ζ c B T : ℝ), 0 < c →
      LoweringRows ν S r₀ H₀ ε ζ c B T →
      (ν : Measure RationalField).real
        {X | ¬ (TypicalField X ∧ ManyLocal ν L δ n S (meshRenewal ν n r₀ H₀) X ∧
          RowLowering ν n S r₀ H₀ ε ζ c L X)} ≤ (dyadicSize n)^M := by
  obtain ⟨L,hL,hh⟩ := mesh_mark_frequency hν hδ hK hM
  refine ⟨L,hL,?_⟩
  filter_upwards [hh] with n hn
  intro S hS r₀ H₀ ε ζ c B T hc hs
  refine le_trans ?_ (hn S hS r₀ H₀)
  exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae (by
    filter_upwards [hν.1.regular,hν.1.unit_budget,hs.targets hν hc n L] with X hx hu ht
    exact fun h' h'' => h' ⟨⟨hx,hu⟩,h'',ht⟩))

end FPP3
