module

public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowSlabs
public import FPP3.Braids.ExtendedProfile
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Arbitrary exponential moments on macroscopic chords
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {M : SlowParameters} {a b A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}

theorem slow_moments_axis (hm : 1 ≤ m) (h : SlowEnvelope P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (slowAmplitude M j) (slowIndex M) (L j))
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ H : ℝ, 0 < H ∧ ∀ᶠ j in atTop, ∀ t ∈ Icc (c*(L j)) (d*(L j)),
      IsOs X.P 1 (δ * slowScale M j (L j))
        (fun ω => |X.TRV t ω - t| - H * slowScale M j (L j)) := by
  obtain ⟨C,hS⟩ := slabBudget_of_normalized hm hX (show X.IsUpperBound b from hb')
  have hρ := h.1.1
  have hC := slabCoefficient_pos m hρ hb
  obtain ⟨N,hN,hd',hδ'⟩ := exists_slab_count d hρ hδ (25 * slabCoefficient m (slowIndex M) b + 1)
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  refine ⟨_,mul_pos (rowAllowance_pos m hC) hn,?_⟩
  filter_upwards [slow_eventual_chord_parameters h hc hN hd' hS.1 m] with j hj
  intro t ht
  exact slow_row_moment hm h hb hb' hS hc hd hN hd' hδ' hj.1 (hp j) ht (hj.2 t ht)

theorem slow_moments_pair (hm : 1 ≤ m) (h : SlowEnvelope P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (slowAmplitude M j) (slowIndex M) (L j))
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ H : ℝ, 0 < H ∧ ∀ᶠ j in atTop, ∀ x y : Pt m, dist x y ∈ Icc (c*(L j)) (d*(L j)) →
      IsOs X.P 1 (δ * slowScale M j (L j))
        (fun ω => |X.passTime ω x y - dist x y| - H * slowScale M j (L j)) := by
  obtain ⟨H,hH,hh⟩ := slow_moments_axis hm h hb hb' hX hp hc hd hδ
  refine ⟨H,hH,?_⟩
  filter_upwards [hh] with j hj
  intro x y hxy
  exact isOs_passTime_of_TRV hm
    (f := fun z => |z - dist x y| - H * slowScale M j (L j))
    (by fun_prop) x y (hj _ hxy)

theorem slow_extended_profile (hm : 1 ≤ m) (h : SlowEnvelope P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (slowAmplitude M j) (slowIndex M) (L j))
    (hd : 0 < d) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ᶠ j in atTop,
      ProfileScale X (D * slowAmplitude M j) (slowIndex M) (d*(L j)) := by
  obtain ⟨H,hH,hh⟩ := slow_moments_axis hm h hb hb' hX hp zero_lt_one hd zero_lt_one
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  let Z := 1 + (H+1)/log 2
  have hZ : 1 ≤ Z := le_add_of_nonneg_right (by positivity)
  have hZ' := zero_lt_one.trans_le hZ
  refine ⟨Z,hZ,?_⟩
  filter_upwards [hh,(tendsto_slow_scale h).eventually (eventually_ge_atTop 1)] with j hj hR
  intro t ht
  have ht₀ := zero_lt_one.trans_le ht.1
  have ha := slowAmplitude_pos h.1 j
  rw [mul_assoc]
  rcases le_total t (L j) with ht'|ht'
  · exact (hp j t ⟨ht.1,ht'⟩).mono_scale zero_le_one (by positivity)
      (le_mul_of_one_le_left (by positivity) hZ)
  · have he := hj t ⟨by simpa using ht',ht.2⟩
    rw [one_mul] at he
    have hr := absorb_allowance hH hR he
    refine hr.mono_scale zero_le_one (mul_pos hZ' (zero_lt_one.trans_le hR)) ?_
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
      (rpow_le_rpow (slow_length_pos h j).le ht' h.1.1.le) ha.le) hZ'.le

end FPP3
