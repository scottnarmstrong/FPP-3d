module

public import FPP3.Braids.RecordSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The value of a spatial slice at its origin
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {T D : ℝ}

theorem braidPoint_axis_dist {L : ℝ} (hL : 0 < L) (htu : t < u) (W : ℝ) :
    dist (braidPoint L W t 0) (braidPoint L W u 0) = (u-t)*L := by
  refine (sq_eq_sq₀ dist_nonneg (mul_pos (sub_pos.mpr htu) hL).le).mp ?_
  rw [braidPoint_dist_sq,dist_self]
  ring

theorem origin_value_eq (h : CriticalRecords μ (axialError f σ) M L) (htu : t < u) (j : ℕ)
    (ω : WhiteNoiseConfig (Pt 2)) :
    |recordField f σ L M j ω t u 0 0| =
      |passageTime (convolutionDensity f σ ω) (recordPoint L M j t 0) (recordPoint L M j u 0) -
        dist (recordPoint L M j t 0) (recordPoint L M j u 0)| / (recordScale M j (L j)) := by
  have hl := critical_length_pos h j
  rw [recordField,directedCost,abs_div,abs_of_pos (recordScale_pos h.1 j hl),
    recordPoint,recordPoint,braidPoint_axis_dist hl htu]

theorem recordPoint_axis_window (h : CriticalRecords P F M L)
    (hc : 0 < c) (htu : u-t ∈ Icc c d) (j : ℕ) :
    dist (recordPoint L M j t 0) (recordPoint L M j u 0) ∈ Icc (c*L j) (d*L j) := by
  rw [recordPoint,recordPoint,braidPoint_axis_dist (critical_length_pos h j)
    (sub_pos.mp (hc.trans_le htu.1))]
  exact (window_length h hc htu j).2

end FPP3
