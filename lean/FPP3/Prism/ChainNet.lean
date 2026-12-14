module

public import IsotropicVariance.Paper.Proofs.SlabComparison.FiniteMesh
import Mathlib.Tactic.Linarith

/-!
# Discrete coding of chains of bounded steps

The first sample has polynomially many possible codes. Each subsequent
sample can be encoded relative to the preceding approximation, at a
cost independent of the ambient radius.
-/

public section

open IsotropicVariance IsotropicVariance.Paper.Proofs Finset

namespace FPP3

theorem unit_net_3d {r : ℝ} (hr : 1 ≤ r) :
    ∃ G : Finset (Pt 2), G.card ≤ ⌈3 * r⌉₊ ^ 3 ∧
      ∀ x : Pt 2, ‖x‖ ≤ r → ∃ z ∈ G, dist x z ≤ 1 := by
  obtain ⟨G, _, hc, _, hv⟩ := SlabComparison.exists_unit_mesh (m := 2) 0 hr
  refine ⟨G, by norm_num at hc; exact hc, fun x hx => hv x ?_⟩
  intro k
  rw [sub_zero]
  refine Fin.cases ?_ (fun j => ?_) k
  · exact (Profiles.abs_lon_le_norm x).trans hx
  · exact (Profiles.abs_tr_apply_le_norm x j).trans hx

/-- All sample sequences are covered simultaneously. -/
theorem exists_chain_net {r L : ℝ} (hr : 1 ≤ r) (hL : 0 ≤ L) (n : ℕ) :
    ∃ T : Finset (Fin n → Pt 2),
      T.card ≤ ⌈3 * r⌉₊ ^ 3 * (⌈3 * (L + 1)⌉₊ ^ 3) ^ n ∧
      ∀ X : Fin n → Pt 2, (∀ i, i.val = 0 → ‖X i‖ ≤ r) →
        (∀ i j, i.val + 1 = j.val → dist (X i) (X j) ≤ L) →
        ∃ Y ∈ T, ∀ i, dist (X i) (Y i) ≤ 1 := by
  classical
  induction n generalizing r with
  | zero =>
    refine ⟨{0}, ?_, fun _ _ _ => ⟨0, mem_singleton_self _, fun i => i.elim0⟩⟩
    rw [card_singleton, pow_zero, mul_one]
    exact Nat.one_le_iff_ne_zero.mpr (pow_ne_zero _ (Nat.ceil_pos.mpr (by linarith)).ne')
  | succ n ih =>
    obtain ⟨G, hG, hv⟩ := unit_net_3d hr
    obtain ⟨T, hT, ht⟩ := ih (r := L + 1) (by linarith)
    let enc : Pt 2 × (Fin n → Pt 2) → Fin (n + 1) → Pt 2 :=
      fun q => Fin.cons q.1 (fun i => q.2 i + q.1)
    refine ⟨(G ×ˢ T).image enc, ?_, ?_⟩
    · refine card_image_le.trans ?_
      rw [card_product, pow_succ' _ n]
      exact Nat.mul_le_mul hG hT
    intro X h0 hstep
    obtain ⟨z, hz, hzX⟩ := hv _ (h0 0 rfl)
    let X' := fun i : Fin n => X i.succ - z
    have h0' (i : Fin n) (hi : i.val = 0) : ‖X' i‖ ≤ L + 1 := by
      have hh := hstep 0 i.succ (by simp [hi])
      rw [dist_comm] at hh
      unfold X'
      rw [← dist_eq_norm]
      exact (dist_triangle _ (X 0) _).trans (add_le_add hh hzX)
    have hstep' (i j : Fin n) (hij : i.val + 1 = j.val) : dist (X' i) (X' j) ≤ L := by
      unfold X'
      rw [dist_sub_right]
      exact hstep _ _ (by simp [hij])
    obtain ⟨Y, hY, hgood⟩ := ht X' h0' hstep'
    refine ⟨enc (z, Y), mem_image_of_mem enc (mem_product.mpr ⟨hz, hY⟩), ?_⟩
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · exact hzX
    change dist (X j.succ) (Y j + z) ≤ 1
    have h := hgood j
    unfold X' at h
    rw [← dist_add_right _ _ z, sub_add_cancel] at h
    exact h

end FPP3
