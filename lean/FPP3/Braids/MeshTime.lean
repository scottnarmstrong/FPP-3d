module

public import FPP3.Braids.CellCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A sequence of short durations with integral inverse cell radii
-/

@[expose] public section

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
variable {C : ℝ}
variable {R k : ℕ}

noncomputable def meshTime (k : ℕ) : ℝ := ((k:ℝ)⁻¹)^3

noncomputable def meshRadius (k : ℕ) : ℝ := ((k:ℝ)⁻¹)^2

theorem meshTime_pos (hk : 1 ≤ k) : 0 < meshTime k := by
  have hp : (0:ℝ) < k := by exact_mod_cast hk
  unfold meshTime
  positivity

theorem meshTime_le_one (hk : 1 ≤ k) : meshTime k ≤ 1 := by
  have hp : (1:ℝ) ≤ k := by exact_mod_cast hk
  exact pow_le_one₀ (by positivity) (inv_le_one_of_one_le₀ hp)

theorem meshTime_scale (k : ℕ) : (meshTime k)^((1:ℝ)/3) = (k:ℝ)⁻¹ := by
  rw [meshTime,← rpow_natCast_mul (by positivity)]
  norm_num

theorem meshTime_width (k : ℕ) : (meshTime k)^((2:ℝ)/3) = meshRadius k := by
  rw [meshTime,meshRadius,← rpow_natCast_mul (by positivity)]
  norm_num

theorem meshTime_tendsto : Tendsto meshTime atTop (𝓝 0) := by
  have ht := ((tendsto_natCast_atTop_atTop (R := ℝ)).inv_tendsto_atTop).pow 3
  simp only [zero_pow (by decide : 3 ≠ 0)] at ht
  exact ht

end FPP3
