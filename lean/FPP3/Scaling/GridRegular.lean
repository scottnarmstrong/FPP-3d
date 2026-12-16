module

public import FPP3.Scaling.GridControl
public import FPP3.Braids.RestoreLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A regular field passes the grid tests at every resolution
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {α ε : ℝ}

theorem grid_site_bounds {i : ScaleSite R k} (hi : ‖gridNode i‖ ≤ (R:ℝ)+1) :
    gridTime i ∈ Icc (-((R:ℚ)+1)) (R+1) ∧ ‖gridSpace i‖ ≤ (R:ℝ)+1 := by
  rw [gridNode,Prod.norm_def,max_le_iff,Real.norm_eq_abs] at hi
  refine ⟨?_,hi.2⟩
  have he : |(gridTime i : ℝ)| ≤ (R:ℝ)+1 := hi.1
  rw [mem_Icc,← Rat.cast_le (K := ℝ),← Rat.cast_le (K := ℝ) (q := (R:ℚ)+1)]
  push_cast
  exact abs_le.mp he

theorem grid_control_regular (h : RegularField X) (R : ℕ) (hα : 0 < α) (hε : 0 < ε) :
    ∃ B η : ℝ, 0 < η ∧ ∀ k, GridControl X R k α B η ε := by
  let r := (R:ℚ)+1
  let B := (R:ℝ)+1
  obtain ⟨K,hK,hl⟩ := h.2.1 (-r) r
  obtain ⟨η,hη,he⟩ := rational_modulus h.2.1 h.1 (h.2.2 (-r) r) B hα (half_pos hε)
  refine ⟨K*(1+2*B)+2*B^2/α+1,η,hη,?_⟩
  intro k i j hij
  obtain ⟨hi,hx⟩ := grid_site_bounds hij.1
  obtain ⟨hj,hy⟩ := grid_site_bounds hij.2.1
  constructor
  · have hh := hl _ _ hi.1 (hij.order hα) hj.2 (gridSpace i) (gridSpace j)
    rw [rationalError] at hh
    have hu := kinetic_window hα hij.2.2 hx hy
    have hn := kinetic_nonneg (hα.trans_le hij.2.2) (gridSpace i) (gridSpace j)
    have h₀ : 0 ≤ 2*B^2/α := by positivity
    obtain ⟨h₁,h₂⟩ := abs_le.mp hh
    unfold B at h₀ ⊢
    rw [gridCost,abs_lt]
    constructor <;> linarith only [h₁,h₂,hu,hn,h₀,mul_le_mul_of_nonneg_left hx hK,
      mul_le_mul_of_nonneg_left hy hK]
  intro u v huv hu hv
  obtain ⟨hu₁,hp⟩ := grid_site_bounds huv.1
  obtain ⟨hv₁,hq⟩ := grid_site_bounds huv.2.1
  rw [gridNode,gridNode,Prod.dist_eq,max_le_iff,Real.dist_eq] at hu hv
  exact (he _ _ _ _ hi.1 hj.2 hij.2.2 hu₁.1 hv₁.2 huv.2.2 _ _ _ _ hx hy hp hq
    hu.1 hv.1 hu.2 hv.2).trans_lt (half_lt_self hε)

theorem grid_control_exhaustion (h : RegularField X) (R : ℕ) (hα : 0 < α) (hε : 0 < ε) :
    ∃ n : ℕ, ∀ k, GridControl X R k α ((n:ℝ)+1) (timeMesh n) ε := by
  obtain ⟨B,η,hη,he⟩ := grid_control_regular h R hα hε
  obtain ⟨n,h₁,h₂⟩ := ((tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop B)).and
    (timeMesh_tendsto.eventually (ge_mem_nhds hη))).exists
  exact ⟨n,fun k => (he k).mono (h₁.trans (le_add_of_nonneg_right zero_le_one)) h₂⟩

end FPP3
