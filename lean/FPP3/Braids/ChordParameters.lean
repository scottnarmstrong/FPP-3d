module

public import FPP3.Braids.RecordGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Parameter choices for the full-chord estimate
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}

theorem eventual_chord_parameters (h : CriticalRecords P F M L)
    (hc : 0 < c) (hN : 1 ≤ N) (hd' : 3*d ≤ (N:ℝ)) (hC : 0 < C) (m : ℕ) :
    ∀ᶠ j in atTop, 1 ≤ recordAmplitude M j ∧
      ∀ t ∈ Icc (c*(L j)) (d*(L j)),
        RowThreshold m N C (recordAmplitude M j) (criticalIndex j) (t/N) (L j) := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  filter_upwards [eventual_row_threshold h (div_pos hc hn) hN hC m] with j hj
  refine ⟨hj.1,?_⟩
  intro t ht
  have hl := critical_length_pos h j
  have hs : c/N*(L j) ≤ t/N := by
    rw [div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right ht.1 hn.le
  exact hj.2 _ hs (short_scale_range hN hd' hl ht.2).2.1

theorem criticalIndex_le (j : ℕ) : criticalIndex j ≤ 1 :=
  (criticalIndex_bounds j).2.le.trans (by norm_num)

theorem critical_step_size (h : CriticalRecords P F M L) (j : ℕ)
    (hc : 0 < c) (hN : 1 ≤ N) (hd : 0 < d) (hd' : 3*d ≤ (N:ℝ))
    (ht : t ∈ Icc (c*(L j)) (d*(L j))) :
    recordScale M j (t/N) ≤ (d/N)^((3:ℝ)/10) * recordScale M j (L j) ∧
      recordScale M j (t/N) ≤ recordScale M j (L j) := by
  have hl := critical_length_pos h j
  exact short_scale_power (by norm_num) (criticalIndex_bounds j).1
    (recordAmplitude_pos h.1 j) hN hd hd' hl ((mul_pos hc hl).trans_le ht.1) ht.2

end FPP3
