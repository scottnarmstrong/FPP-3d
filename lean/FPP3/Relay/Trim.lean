module

public import FPP3.Relay.Cut
public import FPP3.Relay.Envelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fractional trimming of the weighted input

For each step of the envelope, remove the indicated mass from the upper
levels. The average of the eight retained fractions is the multiplier
used in the middle interval.
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
  {W G : Ω → ℝ} {M K : ℝ} {C : Fin 8 → ℝ} {A : Fin 8 → Ω → ℝ}

theorem relayBound_average (hA : ∀ i, RelayBound μ (A i) 1) :
    RelayBound μ (fun ω => (∑ i, A i ω) / 8) 1 := by
  have hb := relayBound_sum Finset.univ hA
  refine ⟨hb.meas.div_const _, ?_⟩
  filter_upwards [hb.bounds] with ω h
  exact ⟨div_nonneg h.1 (by norm_num), (div_le_one (by norm_num)).mpr (by simpa using h.2)⟩

variable [IsFiniteMeasure μ]

theorem relay_integral_average (hG : RelayBound μ G K) (hA : ∀ i, RelayBound μ (A i) 1) :
    (∫ ω, G ω * ((∑ i, A i ω) / 8) ∂μ) =
      (∑ i, ∫ ω, G ω * A i ω ∂μ) / 8 := by
  simp_rw [← mul_div_assoc, Finset.mul_sum]
  rw [integral_div, integral_finsetSum _ (fun i _ => (hG.mul (hA i)).integrable)]

theorem relay_integral_average_sq (hG : RelayBound μ G K) (hA : ∀ i, RelayBound μ (A i) 1)
    (S : Set Ω) :
    64 * (∫ ω in S, G ω * ((∑ i, A i ω) / 8) ^ 2 ∂μ) ≤
      ∑ i, (2 * (i.val : ℝ) + 1) * (∫ ω in S, G ω * A i ω ∂μ) := by
  have hi (i : Fin 8) := (hG.mul (hA i)).integrable
  rw [← integral_const_mul]
  simp_rw [← integral_const_mul]
  have hi' (i : Fin 8) (_ : i ∈ Finset.univ) :=
    ((hi i).const_mul (2 * (i.val : ℝ) + 1)).integrableOn (s := S)
  rw [← integral_finsetSum _ hi']
  refine integral_mono_ae (((hG.mul (relayBound_average hA).sq).integrable.const_mul _).integrableOn)
    (integrable_finsetSum _ hi') ?_
  filter_upwards [ae_restrict_of_ae hG.nonneg,
    ae_restrict_of_ae (ae_all_iff.mpr (fun i => (hA i).bounds))] with ω hω h
  calc
    _ = G ω * (∑ i, A i ω) ^ 2 := by ring
    _ ≤ G ω * (∑ i, (2 * (i.val : ℝ) + 1) * A i ω) :=
      mul_le_mul_of_nonneg_left (relay_square_fractions _ h) hω
    _ = _ := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => mul_left_comm _ _ _

theorem relay_trim (hG : RelayBound μ G K) (hW : RelayBound μ W M) (hC : ∀ i, 0 ≤ C i) :
    ∃ α : Ω → ℝ, RelayBound μ α 1 ∧
      (∫ ω, G ω ∂μ) ≤ (∑ i, tariffWeight i * C i) + (∫ ω, G ω * α ω ∂μ) ∧
      ∀ s y : ℝ, RelayAbove C (∫ ω, G ω ∂μ) (∫ ω in {ω | s ≤ W ω}, G ω ∂μ) y →
        64 * (∫ ω in {ω | s ≤ W ω}, G ω * α ω ^ 2 ∂μ) ≤ y := by
  have hU := hG.integral_nonneg
  choose A hA hm ht using fun i : Fin 8 => relay_cut hG hW (relayStep_nonneg hC hU i.val)
  refine ⟨_, relayBound_average hA, ?_, ?_⟩
  · rw [relay_integral_average hG hA]
    have hs := Finset.sum_le_sum (s := Finset.univ) fun i _ => hm i
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, Finset.card_univ,
      Fintype.card_fin] at hs
    norm_num only [Nat.cast_ofNat] at hs
    linarith only [hs, relayStep_cost hC hU]
  · intro s y hy
    refine (relay_integral_average_sq hG hA _).trans (le_trans ?_ (hy.sum_steps hC))
    exact Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (ht i s) (by positivity)

end FPP3
