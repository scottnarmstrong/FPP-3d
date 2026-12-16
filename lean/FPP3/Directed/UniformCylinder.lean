module

public import FPP3.Directed.FixedCylinder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform cylinder estimates over a compact set of interior cuts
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

variable {η r : ℝ}

/-- The radius, probability and cost allowance are independent of the
choice of cut. The event is allowed to depend on that choice. -/
theorem SpaceTimeLimits.cylinders (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hη : η ∈ Ioo (0:ℝ) (1/2)) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ n in atTop, ∀ s ∈ Icc η (1-η),
      ENNReal.ofReal r ≤ (V n : Measure RealField) (CylinderGap hη s r) := by
  by_contra hbad
  simp only [eventually_atTop] at hbad
  push Not at hbad
  choose L hL s hs hx using fun j : ℕ => hbad (timeMesh j) (timeMesh_pos j) (j:ℝ)
  have hl := tendsto_atTop_mono hL tendsto_natCast_atTop_atTop
  obtain ⟨u,hu,φ,hφ,ht⟩ := isCompact_Icc.tendsto_subseq hs
  obtain ⟨r,hr,he⟩ := h.fixed_cylinder hK hc₀ hc₁ hβ hη hu
  have hh := ht.dist (tendsto_const_nhds (x := u))
  rw [dist_self] at hh
  have hv := hh.add (timeMesh_tendsto.comp hφ.tendsto_atTop)
  rw [zero_add] at hv
  obtain ⟨j,h₁,h₂⟩ := ((hv.eventually (ge_mem_nhds hr)).and
    ((hl.comp hφ.tendsto_atTop).eventually he)).exists
  have hh' : dist (s (φ j)) u + timeMesh (φ j) ≤ r := h₁
  apply (hx (φ j)).not_ge
  have hj : timeMesh (φ j) ≤ r := (le_add_of_nonneg_left dist_nonneg).trans hh'
  exact (ENNReal.ofReal_le_ofReal hj).trans
    (h₂.trans (measure_mono (cylinderGap_near hη hh')))

theorem cylinderGap_cut (hη : η ∈ Ioo (0:ℝ) (1/2))
    (hX : X ∈ CylinderGap hη s r)
    (hv : v ∈ Icc η (1-η)) (hd : |v-s| ≤ r) :
    X ∈ Detour (hη.1.trans_le hv.1)
      (show 0 < 1-v by linarith only [hη.1,hv.2]) r := by
  intro z hz
  have hw : (v,z) ∈ closedBall (s,(0:BraidSpace)) r := by
    rw [mem_closedBall,Prod.dist_eq,Real.dist_eq,dist_zero_right]
    exact max_le hd hz
  rw [← interiorLoss_eq hη hv]
  exact hX (v,z) hw

end FPP3
