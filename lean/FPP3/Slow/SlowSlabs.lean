module

public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RowMoment
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slab estimates at a fixed positive power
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

theorem slow_eventual_row_threshold (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hN : 1 ≤ N) (hC : 0 < C) (m : ℕ) :
    ∀ᶠ j in atTop, 1 ≤ slowAmplitude M j ∧
      ∀ s, c*(L j) ≤ s → 3*s ≤ L j →
        RowThreshold m N C (slowAmplitude M j) (slowIndex M) s (L j) := by
  have hw := (slow_width_ratio h).const_mul (4*√m)
  rw [mul_zero] at hw
  obtain ⟨R,hR⟩ := eventually_atTop.mp
    (eventual_slab_logs hN hC h.1.1)
  have hl := Tendsto.const_mul_atTop hc (tendsto_slow_length h)
  filter_upwards [(tendsto_slowAmplitude h.1).eventually (eventually_ge_atTop 1),
    hw.eventually (ge_mem_nhds (by positivity : 0 < c/128)),
    hl.eventually (eventually_ge_atTop (max 256 R))] with j hA hw' hs
  refine ⟨hA,?_⟩
  intro s hmin hmax
  have h₁ := (le_max_left _ _).trans (hs.trans hmin)
  have h₂ := (le_max_right _ _).trans (hs.trans hmin)
  have hp : 0 < s := by linarith only [h₁]
  exact ⟨h₁,hmax,relative_width_bound (slowAmplitude_pos h.1 _) h.1.1.le
    hp (by linarith only [hp,hmax]) hmin hw',hR s h₂ hA le_rfl⟩

theorem slow_eventual_chord_parameters (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hN : 1 ≤ N) (hd' : 3*d ≤ (N:ℝ)) (hC : 0 < C) (m : ℕ) :
    ∀ᶠ j in atTop, 1 ≤ slowAmplitude M j ∧
      ∀ t ∈ Icc (c*(L j)) (d*(L j)),
        RowThreshold m N C (slowAmplitude M j) (slowIndex M) (t/N) (L j) := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  filter_upwards [slow_eventual_row_threshold h (div_pos hc hn) hN hC m] with j hj
  refine ⟨hj.1,?_⟩
  intro t ht
  have hl := slow_length_pos h j
  have hs : c/N*(L j) ≤ t/N := by
    rw [div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right ht.1 hn.le
  exact hj.2 _ hs (short_scale_range hN hd' hl ht.2).2.1

theorem slow_step_size (h : SlowEnvelope P F M L) (j : ℕ)
    (hc : 0 < c) (hN : 1 ≤ N) (hd : 0 < d) (hd' : 3*d ≤ (N:ℝ))
    (ht : t ∈ Icc (c*(L j)) (d*(L j))) :
    slowScale M j (t/N) ≤ (d/N)^(slowIndex M) * slowScale M j (L j) ∧
      slowScale M j (t/N) ≤ slowScale M j (L j) := by
  have hl := slow_length_pos h j
  exact short_scale_power h.1.1 le_rfl
    (slowAmplitude_pos h.1 j) hN hd hd' hl ((mul_pos hc hl).trans_le ht.1) ht.2

theorem slow_row_moment (hm : 1 ≤ m) (h : SlowEnvelope P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hS : SlabBudget X b C)
    (hc : 0 < c) (hd : 0 < d)
    (hN : 1 ≤ N) (hd' : 3*d ≤ (N:ℝ))
    (hδ : (25 * slabCoefficient m (slowIndex M) b + 1) * (d/(N:ℝ))^(slowIndex M) ≤ δ)
    (hA : 1 ≤ slowAmplitude M j)
    (hp : ProfileScale X (slowAmplitude M j) (slowIndex M) (L j))
    (ht : t ∈ Icc (c*(L j)) (d*(L j)))
    (hT : RowThreshold m N C (slowAmplitude M j) (slowIndex M) (t/N) (L j)) :
    IsOs X.P 1 (δ * slowScale M j (L j))
      (fun ω => |X.TRV t ω - t| - rowAllowance m (slabCoefficient m (slowIndex M) b) * N * slowScale M j (L j)) := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hl := slow_length_pos h j
  have ht₀ := (mul_pos hc hl).trans_le ht.1
  have hρ := h.1.1
  have hC := slabCoefficient_pos m hρ hb
  have hR := rowAllowance_pos m hC
  have hs := slowScale_pos h.1 j (div_pos ht₀ hn)
  have hQ := slowScale_pos h.1 j hl
  obtain ⟨h₁,h₂⟩ := slow_step_size h j hc hN hd hd' ht
  have hr := row_at_threshold hm hp hb hb' hA hρ le_rfl
    (h.1.le_one) hS hN hT
  rw [mul_div_cancel₀ _ hn.ne'] at hr
  have hD : 0 < (25 * slabCoefficient m (slowIndex M) b + 1) := by positivity
  have hscale : (25 * slabCoefficient m (slowIndex M) b + 1) * slowScale M j (t/N) ≤ δ * slowScale M j (L j) := by
    refine (mul_le_mul_of_nonneg_left h₁ hD.le).trans ?_
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right hδ hQ.le
  have hme : AEMeasurable (X.TRV t) X.P := aemeasurable_passTime _ _
  refine (IsOs.mono hr zero_le_one (mul_pos hD hs)
    ((continuous_abs.measurable.comp_aemeasurable (hme.sub_const _)).sub_const _)
    (ae_of_all _ fun ω => ?_)).mono_scale zero_le_one (mul_pos hD hs) hscale
  exact sub_le_sub_left (mul_le_mul_of_nonneg_left h₂ (mul_pos hR hn).le) _

end FPP3
