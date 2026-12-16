module

public import FPP3.Scale.Labels
public import FPP3.Scale.Finish
public import FPP3.Prediction.Row
public import FPP3.Windows.Allocation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From many marked steps to the counting contradiction

Fix one allocation of control and test slots with enough usable windows.
The change bound and the score test on the original slots then supply
the two bounds for the row of retained windows.
-/

public section

open MeasureTheory Set Real

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

private theorem scale_send_bound (n r : ℕ) :
    3 * (((2 : ℕ) ^ r : ℕ) : ℝ) * 2 ^ n < (2 : ℝ) ^ (n + r + 2) := by
  rw [Nat.cast_pow, Nat.cast_ofNat, pow_add, pow_add]
  calc
    _ < 4 * (2 : ℝ) ^ r * 2 ^ n := by gcongr; norm_num
    _ = _ := by ring

/-- At sufficiently separated scales, a low tail and abundant marked steps
are incompatible with cheap changes and orthogonal score tests. -/
theorem marked_incompatible :
    ∃ L : ℕ, 1000 ≤ L ∧ ∀ n r : ℕ, L * r ≤ n → 16 ≤ r → 100 * (n + 1) ≤ 2 ^ r →
      let M := (2 : ℕ) ^ (1099 * n / 50)
      let Q := (2 : ℕ) ^ r
      let S := (Q : ℝ) * 2 ^ n
      ∀ {W : ℕ} {R H : ℝ} {g : SlotGrid} {Z : Finset BraidSpace}
        (A : MarkGrid W R) (ν : Measure RationalField) [IsProbabilityMeasure ν] (m : SlotMarking g Z),
      let P := Measure.pi (fun _ : Fin M => ν)
      W ≤ Q → g.W = (W : ℚ) → R ≤ (Q : ℝ) * √((M : ℝ) * 2 ^ n) → Z ⊆ A.centers →
      P.real {X | ¬SlotSafe X g.grid g.W H S} ≤ 1 / (M : ℝ) →
      (M : ℝ) / (Q : ℝ) ^ 14 ≤ ∑ i, P.real (g.center S ∩ m.lit i) →
      (∀ {N : ℕ} (u : SlotRow g Z M N), u.tags = m →
        (∀ w, (Finset.univ.filter fun i => u.plan.box i = w).card ≤ Q ^ 20) →
        (u.moves ν).capacity ((Q : ℝ) ^ 30)) →
      ∀ {gscore : ↥Z → RationalField → ℝ} {Y : (Fin M → RationalField) → ℝ},
      (∀ z, Measurable (gscore z)) → (∀ z t, |gscore z t| ≤ (Q : ℝ)) →
      (∀ z, (∫ t, gscore z t ∂ν) = 0) →
      (∀ z z', z ≠ z' → (∫ t, gscore z t * gscore z' t ∂ν) = 0) →
      Measurable Y → (∀ x, |Y x| ≤ 3 * S) →
      (∀ (k : Fin M × ↥Z) (w : (Fin M → RationalField) → ℝ), Measurable w →
        (∀ x, w x ∈ Icc (0 : ℝ) 1) →
        (∀ x y, (∀ l, l < k.1 → x l = y l) → w x = w y) →
        1 / 2 * (∫ x in g.center S ∩ {X | (m.tag k.2).atStep X k.1}, w x ∂P) ≤
          ∫ x, Y x * gscore k.2 (x k.1) * w x ∂P) → False := by
  obtain ⟨L, hL, hcontra⟩ := slots_incompatible
  refine ⟨L, hL, ?_⟩
  intro n r hn hr hq M Q S W R H g Z A ν _ m P hw he hR hZ hs ha hc
    gscore Y hg hb h₀ ho hY hY' htest
  have hn' := (Nat.mul_le_mul_right r hL).trans hn
  have hQ : 100 ≤ Q := (show 100 ≤ 100 * (n + 1) by omega).trans hq
  have hw' : (g.W : ℝ) ≤ Q := by rw [he]; exact_mod_cast hw
  obtain ⟨w, N, hN, hbox, hu⟩ :=
    window_allocation hr hn' hq m.lit_meas (g.center_meas S) ha
  let u : SlotRow g Z M N := ⟨m, w⟩
  have hv : P.real (g.tail S) ≤ 1 / (M : ℝ) := (measureReal_mono (g.tail_sub H S)).trans hs
  have hsteps : 3 * S < (2 : ℝ) ^ (n + r + 2) := by
    rw [show 3 * S = 3 * (Q : ℝ) * 2 ^ n from (mul_assoc _ _ _).symm]
    exact scale_send_bound n r
  have hM : 1 ≤ M := one_le_pow₀ (by decide)
  have hi := A.label_count hQ hw hM hR hZ
  have hQr : (2 : ℝ) ^ r = (Q : ℝ) := by unfold Q; push_cast; rfl
  have hMr : (2 : ℝ) ^ (1099 * n / 50) = (M : ℝ) := by unfold M; push_cast; rfl
  have h := hcontra n r hn hr (u.moves ν) (U := u.sourceSet S) (V := g.tail S)
  rw [hQr, hMr] at h
  exact h hN hi (hc u rfl hbox) (u.source_meas S) (g.tail_meas S)
    hu hv (u.source_ready ν S) (u.sends ν hsteps)
    (u.budget ν n Q hQ hw' hbox (A.sub_neighbors hZ) hg hb h₀ ho hY hY' htest)

end FPP3
