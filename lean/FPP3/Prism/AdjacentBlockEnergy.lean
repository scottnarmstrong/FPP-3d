module

public import FPP3.Prism.SpliceCoefficient
public import FPP3.Prism.CorrectionSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Doubling a projected first coefficient with a small off-strip contribution
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}

omit [Fintype ι] in
theorem adjacent_coordinate_bound {X Y : ι → ℝ} (hγ : 0 < γ) (hγ' : γ ≤ 1)
    (hx : (∑ i ∈ J, X i^2) ≤ K) (hy : (∑ i ∈ J, Y i^2) ≤ (L*γ)^2) :
    (∑ i ∈ J, (X i + Y i)^2) ≤ (∑ i ∈ J, X i^2) + (K + 2*L^2)*γ := by
  have he (i) (_ : i ∈ J) : γ * (X i + Y i)^2 ≤ γ * X i^2 + γ^2 * X i^2 + 2 * Y i^2 := by
    linarith only [sq_nonneg (γ * X i - Y i),mul_le_of_le_one_left (sq_nonneg (Y i)) hγ']
  have hh := Finset.sum_le_sum he
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,
    ← Finset.mul_sum,← Finset.mul_sum] at hh
  apply (mul_le_mul_iff_right₀ hγ).mp
  linarith only [hh,mul_le_mul_of_nonneg_left hx (sq_nonneg γ),hy]

variable [DecidableEq ι]

theorem adjacent_block_energy (hf : MemLp F 2 (normalVector ι))
    (hg : MemLp G 2 (normalVector ι)) (hγ : 0 < γ) (hγ' : γ ≤ 1)
    (hJ : J ∪ B = D) (hd : Disjoint J B)
    (hF : blockEnergy J F ≤ K) (hG : blockEnergy J G ≤ (L*γ)^2)
    (hz : ∀ i ∈ B, normalFirst F i = 0) :
    blockEnergy D (fun x => (F x + G x)/√2) ≤
      (blockEnergy J F + blockEnergy B G)/2 + (K + 2*L^2)*γ/2 := by
  have he := adjacent_coordinate_bound (X := normalFirst F) (Y := normalFirst G) hγ hγ' hF hG
  unfold blockEnergy at *
  rw [← hJ,Finset.sum_union hd]
  simp only [normalFirst_double hf hg,div_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 2),
    ← Finset.sum_div]
  have hh : (∑ i ∈ B, (normalFirst F i + normalFirst G i)^2) =
      ∑ i ∈ B, normalFirst G i^2 := by
    exact Finset.sum_congr rfl fun i hi => by rw [hz i hi,zero_add]
  rw [hh]
  linarith only [he]

theorem adjacent_block_correction (hf : MemLp F 2 (normalVector ι))
    (hg : MemLp G 2 (normalVector ι)) (hγ : 0 < γ) (hγ' : γ ≤ 1)
    (hJ : J ∪ B = D) (hd : Disjoint J B)
    (hF : blockEnergy J F ≤ K) (hG : blockEnergy J G ≤ (L*γ)^2)
    (hz : ∀ i ∈ B, normalFirst F i = 0) (hτ : 0 < τ) :
    gaussianCorrection τ (blockEnergy D (fun x => (F x + G x)/√2)) ≤
      (gaussianCorrection τ (blockEnergy J F) + gaussianCorrection τ (blockEnergy B G))/2 +
        (K + 2*L^2)*γ/2 := by
  have hk := (blockEnergy_nonneg _ _).trans hF
  exact (gaussianCorrection_step hτ (blockEnergy_nonneg _ _) (by positivity)
    (adjacent_block_energy hf hg hγ hγ' hJ hd hF hG hz)).trans
      (add_le_add_left (gaussianCorrection_midpoint hτ _ _) _)

end FPP3
