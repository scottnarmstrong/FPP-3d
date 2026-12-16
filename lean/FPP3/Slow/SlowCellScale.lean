module

public import FPP3.Slow.SlowCellGeometry
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowMomentBounds
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.CellEstimate
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Control on two rescaled cells
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C V : ℝ}
variable {X : Setting 2} {D : ℝ}

noncomputable def slowCellBudget (χ b D : ℝ) : ℝ :=
  boxBudget 2 χ b 2 * D * 3^χ

theorem slow_cellBudget_pos {χ : ℝ} (hχ : 0 < χ) (hb : 0 ≤ b) (hD : 1 ≤ D) : 0 < slowCellBudget χ b D := by
  have hp := boxBudget_pos 2 hχ hb (by norm_num : (0:ℝ) ≤ 2)
  have hd := zero_lt_one.trans_le hD
  unfold slowCellBudget
  positivity

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C V : ℝ}
variable {X : Setting 2} {D : ℝ}

theorem slow_cell_scale {Ω' : Type*} [MeasurableSpace Ω'] {P' : Measure Ω'}
    (h : SlowEnvelope P F M L) (hb : 0 ≤ b)
    (hD : 1 ≤ D) (hr : 0 < r) (he : slowScale M j r ≤ 3^(slowIndex M)*s^(slowIndex M)*slowScale M j (L j))
    {U : Ω' → ℝ} (hU : IsOs P' 1 (boxBudget 2 (slowIndex M) b 2 * (D*slowAmplitude M j*r^(slowIndex M))) U) :
    IsOs P' 1 (slowCellBudget (slowIndex M) b D * s^(slowIndex M))
      (fun ω => (slowScale M j (L j))⁻¹ * U ω) := by
  have hq := slowScale_pos h.1 j (slow_length_pos h j)
  have hv := (isOs_mul_iff (inv_pos.mpr hq)).mpr hU
  have hp := boxBudget_pos 2 h.1.1 hb (by norm_num : (0:ℝ) ≤ 2)
  have hd := zero_lt_one.trans_le hD
  have ha := slowAmplitude_pos h.1 j
  refine hv.mono_scale zero_le_one (by positivity) ?_
  rw [inv_mul_eq_div,div_le_iff₀ hq,slowCellBudget]
  unfold slowScale at he ⊢
  linarith only [mul_le_mul_of_nonneg_left he (mul_pos hp hd).le]

theorem slow_cell_metric_estimate (h : SlowEnvelope P F M L) (hs : 0 < s) (hs' : s ≤ 1)
    (hD : 1 ≤ D) (hA : 1 ≤ slowAmplitude M j)
    (hp : ProfileScale X (D*slowAmplitude M j) (slowIndex M) (6*L j))
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hr : dist (slowPoint L M j t p) (slowPoint L M j u q) = r)
    (hd : r ∈ Icc (s*L j) (3*s*L j)) (hd' : 256 ≤ r)
    (hw : 256 * (√2 * (s^((2:ℝ)/3) * slowWidth M j (L j))) ≤ r)
    (he : slowScale M j r ≤ 3^(slowIndex M)*s^(slowIndex M)*slowScale M j (L j)) :
    ∃ U : X.Ω → ℝ, IsOs X.P 1 (slowCellBudget (slowIndex M) b D * s^(slowIndex M)) U ∧
      (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
        |(X.passTime ω (slowPoint L M j t x) (slowPoint L M j u y) -
          dist (slowPoint L M j t x) (slowPoint L M j u y)) / slowScale M j (L j)| ≤ U ω := by
  obtain ⟨U,hU,hU',hh⟩ := slow_cell_profile h hs hs' hD hA hp hb hb' hr hd hd' hw
  have hq := slowScale_pos h.1 j (slow_length_pos h j)
  refine ⟨_,slow_cell_scale h hb hD (by linarith only [hd']) he hU,
    (fun ω => mul_nonneg (inv_nonneg.mpr hq.le) (hU' ω)),?_⟩
  intro ω x y hx hy
  rw [abs_div,abs_of_pos hq,inv_mul_eq_div]
  exact div_le_div_of_nonneg_right (hh ω x y hx hy) hq.le

theorem slow_cell_estimate (h : SlowEnvelope P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (slowAmplitude M j) (slowIndex M) (L j)) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ B : ℝ,
      ∀ᶠ j in atTop, ∀ (t u : ℝ) (p q : BraidSpace),
      u-t ∈ Icc s (2*s) → ‖p‖ ≤ B → ‖q‖ ≤ B →
      ∃ U : X.Ω → ℝ, IsOs X.P 1 (C*s^(slowIndex M)) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
        |(X.passTime ω (slowPoint L M j t x) (slowPoint L M j u y) -
          dist (slowPoint L M j t x) (slowPoint L M j u y)) / slowScale M j (L j)| ≤ U ω := by
  obtain ⟨D,hD,hh⟩ := slow_extended_profile (by decide : 1 ≤ 2) h hb hb' hX hp
    (by norm_num : (0:ℝ) < 6)
  refine ⟨_,slow_cellBudget_pos h.1.1 hb hD,?_⟩
  intro s hs hs' B
  filter_upwards [hh,slow_cell_distances h hs B,slow_cell_scale_upper h hs,
    (tendsto_slowAmplitude h.1).eventually (eventually_ge_atTop 1)] with j hj hd he hA
  intro t u p q htu hp' hq'
  obtain ⟨hr,hr',hw⟩ := hd t u p q htu hp' hq'
  exact slow_cell_metric_estimate h hs hs' hD hA hj hb hb' rfl hr hr' hw
    (he _ ((mul_pos hs (slow_length_pos h j)).trans_le hr.1) hr.2)

end

end FPP3
