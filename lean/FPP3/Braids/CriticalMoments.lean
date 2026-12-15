module

public import FPP3.Braids.RowMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform exponential moments on every macroscopic range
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

theorem critical_moments_axis (hm : 1 ≤ m) (h : CriticalRecords P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j))
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ H : ℝ, 0 < H ∧ ∀ᶠ j in atTop, ∀ t ∈ Icc (c*(L j)) (d*(L j)),
      IsOs X.P 1 (δ * recordScale M j (L j))
        (fun ω => |X.TRV t ω - t| - H * recordScale M j (L j)) := by
  obtain ⟨C,hS⟩ := slabBudget_of_normalized hm hX (show X.IsUpperBound b from hb')
  have hρ : (0:ℝ) < 3/10 := by norm_num
  have hC := slabCoefficient_pos m hρ hb
  obtain ⟨N,hN,hd',hδ'⟩ := exists_slab_count d hρ hδ (25 * slabCoefficient m (3/10) b + 1)
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  refine ⟨_,mul_pos (rowAllowance_pos m hC) hn,?_⟩
  filter_upwards [eventual_chord_parameters h hc hN hd' hS.1 m] with j hj
  intro t ht
  exact critical_row_moment hm h hb hb' hS hc hd hN hd' hδ' hj.1 (hp j) ht (hj.2 t ht)

theorem critical_moments_pair (hm : 1 ≤ m) (h : CriticalRecords P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j))
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ H : ℝ, 0 < H ∧ ∀ᶠ j in atTop, ∀ x y : Pt m, dist x y ∈ Icc (c*(L j)) (d*(L j)) →
      IsOs X.P 1 (δ * recordScale M j (L j))
        (fun ω => |X.passTime ω x y - dist x y| - H * recordScale M j (L j)) := by
  obtain ⟨H,hH,hh⟩ := critical_moments_axis hm h hb hb' hX hp hc hd hδ
  refine ⟨H,hH,?_⟩
  filter_upwards [hh] with j hj
  intro x y hxy
  exact isOs_passTime_of_TRV hm
    (f := fun z => |z - dist x y| - H * recordScale M j (L j))
    (by fun_prop) x y (hj _ hxy)

end FPP3
