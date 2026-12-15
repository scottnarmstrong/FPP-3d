module

public import FPP3.Prism.DriftStrip
public import FPP3.Prism.OverlapDegree
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Grouping equal radii across different exposure scales
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open Finset
variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t a b c r h n β : ℝ} {m j k v : ℕ}
variable {u : ℕ}

noncomputable def physicalIndex (n : ℝ) (j k : ℕ) : ℕ := k-firstDepthIndex n+j

noncomputable def physicalRadius (m v : ℕ) : ℝ := (2:ℝ)^v / (2:ℝ)^m

noncomputable def physicalStrip (C : ι → Pt 2) (t n β : ℝ) (m v : ℕ) : Finset ι :=
  driftStrip C t n (β*(2:ℝ)^v) ((2:ℝ)^v) m

noncomputable def physicalIndices (n : ℝ) (j : ℕ) : Finset ℕ :=
  range (scaleCount n+j+1)

theorem physicalIndex_inj (n : ℝ) (k : ℕ) :
    Function.Injective (fun j => physicalIndex n j k) :=
  fun _ _ he => Nat.add_left_cancel he

theorem physicalIndex_mem (hk : k ∈ exposureLevels n) {J : ℕ} (hj : j ≤ J) :
    physicalIndex n j k ∈ physicalIndices n J := by
  have hh := (mem_exposureLevels.mp hk).2
  rw [physicalIndices,Finset.mem_range,physicalIndex]
  omega

theorem physicalRadius_pos (m v : ℕ) : 0 < physicalRadius m v := by
  unfold physicalRadius
  positivity

theorem rowRadius_physical (n : ℝ) (j k : ℕ) :
    (rowRadius n j k : ℝ) = (2:ℝ)^physicalIndex n j k := by
  unfold rowRadius firstRadius physicalIndex
  push_cast
  rw [pow_add]

theorem physicalRadius_at (n : ℝ) (m j k : ℕ) :
    physicalRadius m (physicalIndex n j k) = blockRadius n m j k := by
  rw [physicalRadius,blockRadius,rowRadius_physical]

theorem physicalStrip_at (C : ι → Pt 2) (t n β : ℝ) (m j k : ℕ) :
    physicalStrip C t n β m (physicalIndex n j k) =
      driftStrip C t n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m := by
  rw [physicalStrip,rowRadius_physical]

theorem physicalStrip_depth (hβ : 1 ≤ β) (hβ' : β ≤ 4) {i : ι}
    (hi : i ∈ physicalStrip C t n β m v) :
    t - 4*physicalRadius m v ≤ Pt.lon (C i) := by
  have hr : 0 ≤ (2:ℝ)^v := by positivity
  exact (driftStrip_bounds hr (le_mul_of_one_le_left hr hβ)
    (mul_le_mul_of_nonneg_right hβ' hr) hi).1

end FPP3
