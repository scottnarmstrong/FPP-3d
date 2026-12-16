module

public import FPP3.Directed.UniquePath
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Existence and uniqueness along the entire fixed-endpoint geodesic
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

/-- Paths are compared on their actual time intervals. In particular,
their extensions outside those intervals need not agree. -/
theorem SpaceTimeLimits.unique_geodesic (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) (hab : a < b) (x y : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RealField), ∃ (γ : C(ℝ,BraidSpace)) (R : ℝ), 0 ≤ R ∧
      γ a = x ∧ γ b = y ∧ RealGeodesic X a b γ ∧
      (∀ s t : ℝ, a ≤ s → s < t → t ≤ b → dist (γ s) (γ t) ≤ R * √(t-s)) ∧
      UniqueOnPath X a b γ ∧
      ∀ η : C(ℝ,BraidSpace), η a = x → η b = y → RealGeodesic X a b η →
        EqOn η γ (Icc a b) := by
  have hh := h.directed hK hν
  filter_upwards [hh.regular,hh.unique_contacts a b x y] with X hX hu
  obtain ⟨γ,R,hR,hx,hy,hmod,hg⟩ := hX.2.2 a b hab x y
  have hw := hu γ hx hy hg
  exact ⟨γ,R,hR,hx,hy,hg,hmod,hw,fun η he hf hh =>
    hw.agreement le_rfl le_rfl hh (he.trans hx.symm) (hf.trans hy.symm)⟩

end FPP3
