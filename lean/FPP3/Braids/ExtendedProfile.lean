module

public import FPP3.Braids.OriginalMoments
public import IsotropicVariance.Paper.Proofs.Localization.Localization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending the point profile to any fixed multiple of the record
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

theorem absorb_allowance {Y : Ω → ℝ} [IsProbabilityMeasure P]
    (hH : 0 < H) (hR : 1 ≤ R) (h : IsOs P 1 R (fun ω => Y ω - H*R)) :
    IsOs P 1 ((1 + (H+1)/log 2)*R) Y := by
  have hp := zero_lt_one.trans_le hR
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  have he := isOs_add_const h hp (mul_pos hH hp).le
  simp only [sub_add_cancel] at he
  refine he.mono_scale zero_le_one (by positivity) ?_
  rw [add_mul,one_mul,div_mul_eq_mul_div]
  exact add_le_add le_rfl (div_le_div_of_nonneg_right (by linarith only [hR]) hl.le)

theorem extended_profile (hm : 1 ≤ m) (h : CriticalRecords P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j))
    (hd : 0 < d) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ᶠ j in atTop,
      ProfileScale X (D * recordAmplitude M j) (criticalIndex j) (d*(L j)) := by
  obtain ⟨H,hH,hh⟩ := critical_moments_axis hm h hb hb' hX hp zero_lt_one hd zero_lt_one
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  let Z := 1 + (H+1)/log 2
  have hZ : 1 ≤ Z := le_add_of_nonneg_right (by positivity)
  have hZ' := zero_lt_one.trans_le hZ
  refine ⟨Z,hZ,?_⟩
  filter_upwards [hh,(tendsto_critical_scale h).eventually (eventually_ge_atTop 1)] with j hj hR
  intro t ht
  have ht₀ := zero_lt_one.trans_le ht.1
  have ha := recordAmplitude_pos h.1 j
  rw [mul_assoc]
  rcases le_total t (L j) with ht'|ht'
  · exact (hp j t ⟨ht.1,ht'⟩).mono_scale zero_le_one (by positivity)
      (le_mul_of_one_le_left (by positivity) hZ)
  · have he := hj t ⟨by simpa using ht',ht.2⟩
    rw [one_mul] at he
    have hr := absorb_allowance hH hR he
    refine hr.mono_scale zero_le_one (mul_pos hZ' (zero_lt_one.trans_le hR)) ?_
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (rpow_le_rpow (critical_length_pos h j).le ht' (criticalIndex_pos j).le) ha.le) hZ'.le

end FPP3
