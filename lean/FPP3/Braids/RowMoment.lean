module

public import FPP3.Braids.ChordParameters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Arbitrarily small exponential scale on one macroscopic chord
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

theorem critical_row_moment (hm : 1 ≤ m) (h : CriticalRecords P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hS : SlabBudget X b C)
    (hc : 0 < c) (hd : 0 < d)
    (hN : 1 ≤ N) (hd' : 3*d ≤ (N:ℝ))
    (hδ : (25 * slabCoefficient m (3/10) b + 1) * (d/(N:ℝ))^((3:ℝ)/10) ≤ δ)
    (hA : 1 ≤ recordAmplitude M j)
    (hp : ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j))
    (ht : t ∈ Icc (c*(L j)) (d*(L j)))
    (hT : RowThreshold m N C (recordAmplitude M j) (criticalIndex j) (t/N) (L j)) :
    IsOs X.P 1 (δ * recordScale M j (L j))
      (fun ω => |X.TRV t ω - t| - rowAllowance m (slabCoefficient m (3/10) b) * N * recordScale M j (L j)) := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hl := critical_length_pos h j
  have ht₀ := (mul_pos hc hl).trans_le ht.1
  have hρ : (0:ℝ) < 3/10 := by norm_num
  have hC := slabCoefficient_pos m hρ hb
  have hR := rowAllowance_pos m hC
  have hs := recordScale_pos h.1 j (div_pos ht₀ hn)
  have hQ := recordScale_pos h.1 j hl
  obtain ⟨h₁,h₂⟩ := critical_step_size h j hc hN hd hd' ht
  have hr := row_at_threshold hm hp hb hb' hA hρ (criticalIndex_bounds j).1
    (criticalIndex_le j) hS hN hT
  rw [mul_div_cancel₀ _ hn.ne'] at hr
  have hD : 0 < (25 * slabCoefficient m (3/10) b + 1) := by positivity
  have hscale : (25 * slabCoefficient m (3/10) b + 1) * recordScale M j (t/N) ≤ δ * recordScale M j (L j) := by
    refine (mul_le_mul_of_nonneg_left h₁ hD.le).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right hδ hQ.le
  have hme : AEMeasurable (X.TRV t) X.P := aemeasurable_passTime _ _
  refine (IsOs.mono hr zero_le_one (mul_pos hD hs)
    ((continuous_abs.measurable.comp_aemeasurable (hme.sub_const _)).sub_const _)
    (ae_of_all _ fun ω => ?_)).mono_scale zero_le_one (mul_pos hD hs) hscale
  exact sub_le_sub_left (mul_le_mul_of_nonneg_left h₂ (mul_pos hR hn).le) _

end FPP3
