module

public import FPP3.Scale.Thin
public import FPP3.Scale.Contradiction
public import FPP3.Relay.Count
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Contradiction for a row of marked slots

Discard at most half the positions so every remaining reference mass
has a uniform bound. Readiness, transport, and the budget estimate then
apply to that subsequence.
-/

public section

open MeasureTheory Set Real Filter

namespace FPP3

theorem scale_reference_bound {Q M T I N : ℝ} (hQ : 2 ≤ Q) (hM : 0 < M) (hT : 0 ≤ T)
    (hN : M / Q ^ 40 ≤ N) (hI : I ≤ Q ^ 4 * M ^ 2 * T) :
    2 * I ≤ N * (Q ^ 50 * M * T) := by
  have hq : 1 ≤ Q := by linarith
  have hh : 2 * Q ^ 4 ≤ Q ^ 10 := by
    refine le_trans (mul_le_mul_of_nonneg_right hQ (by positivity)) ?_
    rw [← pow_succ']
    exact pow_le_pow_right₀ hq (by decide)
  calc
    _ ≤ 2 * (Q ^ 4 * M ^ 2 * T) := mul_le_mul_of_nonneg_left hI (by norm_num)
    _ = 2 * Q ^ 4 * (M ^ 2 * T) := by ring
    _ ≤ Q ^ 10 * (M ^ 2 * T) := mul_le_mul_of_nonneg_right hh (by positivity)
    _ = M / Q ^ 40 * (Q ^ 50 * M * T) := by
      rw [div_mul_eq_mul_div, eq_div_iff (by positivity)]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hN (by positivity)

theorem scale_retain_half {Q M N l : ℝ} (hQ : 2 ≤ Q) (hM : 0 < M) (hN : M / Q ^ 40 ≤ N)
    (hl : N ≤ 2 * l) : M / Q ^ 42 ≤ l := by
  have hq : 1 ≤ Q := by linarith
  have hq' := zero_lt_one.trans_le hq
  have hh : 2 ≤ Q ^ 2 := hQ.trans (le_self_pow₀ hq (by decide))
  have h := hN.trans hl
  have hp : 0 < 2 * l := (div_pos hM (by positivity)).trans_le h
  have hl' : 0 ≤ l := by linarith only [hp]
  rw [div_le_iff₀ (by positivity)]
  refine ((div_le_iff₀ (by positivity)).mp h).trans ?_
  exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hh hl') (by positivity)).trans_eq
    (by ring)

/-- The marked-slot assumptions with the stated scale losses cannot hold
once the main scale index exceeds a fixed multiple of the auxiliary one. -/
theorem slots_incompatible :
    ∃ L : ℕ, 1000 ≤ L ∧ ∀ n r : ℕ, L * r ≤ n → 16 ≤ r →
      let Q := (2 : ℝ) ^ r
      let M := (2 : ℝ) ^ (1099 * n / 50)
      ∀ {Ω ι : Type} [MeasurableSpace Ω] [TopologicalSpace Ω] [PolishSpace Ω] [BorelSpace Ω]
        [Fintype ι] {P : Measure Ω} [IsProbabilityMeasure P] {N : ℕ} {u : CutList P N ι}
        (d : CutMoves u) {U V : Set Ω}, M / Q ^ 40 ≤ N →
        (Fintype.card ι : ℝ) ≤ Q ^ 4 * M ^ 2 * 2 ^ n → d.capacity (Q ^ 30) →
        MeasurableSet U → MeasurableSet V → 1 / Q ^ 20 ≤ P.real U → P.real V ≤ 1 / M →
        U ⊆ d.ready 0 N → d.sends 0 N (2 ^ (n + r + 2)) U V →
        (∀ {l : ℕ} (e : Fin l → Fin N) (he : StrictMono e) {H : ℝ}
          (hcap : ∀ j, (u.thin e he).capacity j ≤ H),
          ((u.thin e he).records hcap).budget 0 l (U.indicator (fun _ => 1)) ≤
            Q ^ 200 * 2 ^ (2 * n)) → False := by
  obtain ⟨K, hK, hK', p, C, hp, hC, hcount⟩ := relay_count_dyadic.{0}
  obtain ⟨L, hL, hcontra⟩ := scale_contradiction hK hK' hp hC
  refine ⟨L, hL, ?_⟩
  intro n r hn hr Q M Ω ι _ _ _ _ _ P _ N u d U V hN hi hc hu hv hu' hv' hready hs hb
  have hq : 2 ≤ Q := le_self_pow₀ (by norm_num) (by omega)
  have hm : 0 < M := by unfold M; positivity
  let H := Q ^ 50 * M * 2 ^ n
  have hH : 0 < H := by unfold H; positivity
  obtain ⟨l, e, he, hl, hcap⟩ := u.thin_half hH (scale_reference_bound hq hm (by positivity) hN hi)
  have hl' := scale_retain_half hq hm hN hl
  have hl₀ : 0 < l := Nat.cast_pos.mp ((div_pos hm (by positivity)).trans_le hl')
  have hp₀ : Q ^ 30 ≤ 2 ^ (30 * r) := by unfold Q; rw [pow_mul']
  let d' := d.thin e he
  have hready' : U ⊆ d'.ready 0 l := hready.trans (d.thin_ready e he)
  have hbound := hcount (30 * r) (Q ^ 30) hp₀ (d'.changes hcap (d.thin_capacity e he hc)) hH
    hl₀ (n + r + 2) hu hv (Eventually.of_forall fun _ h => hready' h) (d.thin_sends e he hs)
  refine hcontra n r hn hr ?_ ?_ hl' hH le_rfl
    (((u.thin e he).records hcap).budget_nonneg 0 l (relayBound_one _ hu)) (hb e he hcap) hbound
  · have hh : U ⊆ (u.thin e he).domain := fun _ h => (hready' h).1
    rw [measureReal_restrict_apply hu, inter_eq_left.mpr hh]
    exact hu'
  · rw [measureReal_restrict_apply hv]
    exact (measureReal_mono inter_subset_left).trans hv'

end FPP3
