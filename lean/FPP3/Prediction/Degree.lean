module

public import FPP3.Prediction.Radius
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Number of possible later controls

The possible later checks have bounded degree in both directions. Each
check lies in the same window and its label lies in a fixed ball.
-/

@[expose] public section

open scoped Classical

namespace FPP3

variable {M N Q : ℕ} {g : SlotGrid} {Z : Finset BraidSpace}
    {X : Fin M → RationalField} {j : Fin N}
    (r : SlotRow g Z M N)

/-- Candidate checks for the prediction made at a first control. -/
noncomputable def SlotRow.checks (Q : ℕ) (i : Fin M × ↥Z) : Finset (Fin M × ↥Z) :=
  Finset.univ.filter fun k => i.1 < k.1 ∧ r.plan.box i.1 = r.plan.box k.1 ∧
    dist (i.2 : BraidSpace) k.2 ≤ (Q : ℝ) ^ 22

theorem SlotRow.mem_checks {i k : Fin M × ↥Z} :
    k ∈ r.checks Q i ↔ i.1 < k.1 ∧ r.plan.box i.1 = r.plan.box k.1 ∧
      dist (i.2 : BraidSpace) k.2 ≤ (Q : ℝ) ^ 22 := by
  simp only [SlotRow.checks, Finset.mem_filter, Finset.mem_univ, true_and]

theorem SlotRow.checks_cover (hQ : 100 ≤ Q) (hW : (g.W : ℝ) ≤ Q)
    (hbox : ∀ w, (Finset.univ.filter fun k => r.plan.box k = w).card ≤ Q ^ 20)
    {i : Fin M × ↥Z} (h : X ∈ r.cell j i) :
    ∃ k ∈ r.checks Q i, (r.tags.tag k.2).atStep X k.1 := by
  obtain ⟨l, hil, he, z, hz⟩ := r.later_control h
  exact ⟨(l, z), r.mem_checks.mpr ⟨hil, he, r.label_dist hQ hW hbox hil he h.2 hz⟩, hz⟩

private theorem prediction_degree_power {q : ℝ} (hq : 100 ≤ q) :
    q ^ 20 * (10 * q ^ 22) ^ 2 ≤ q ^ 70 := by
  calc
    _ = 100 * q ^ 64 := by ring
    _ ≤ q * q ^ 64 := mul_le_mul_of_nonneg_right hq (by positivity)
    _ = q ^ 65 := by ring
    _ ≤ q ^ 70 := pow_le_pow_right₀ (by linarith) (by decide)

theorem SlotRow.checks_bound (hQ : 100 ≤ Q)
    (hbox : ∀ w, (Finset.univ.filter fun k => r.plan.box k = w).card ≤ Q ^ 20)
    (hz : ∀ z (L : ℝ), 1 ≤ L →
      ((Z.filter (fun y => dist z y ≤ L)).card : ℝ) ≤ (10 * L) ^ 2)
    (i : Fin M × ↥Z) (s : Finset (Fin M × ↥Z))
    (hs : ∀ k ∈ s, k ∈ r.checks Q i ∨ i ∈ r.checks Q k) :
    (s.card : ℝ) ≤ (Q : ℝ) ^ 70 := by
  let T := Finset.univ.filter fun k => r.plan.box k = r.plan.box i.1
  let D := Z.filter fun y => dist (i.2 : BraidSpace) y ≤ (Q : ℝ) ^ 22
  have hc : s.card ≤ (T ×ˢ D).card := by
    refine Finset.card_le_card_of_injOn (fun k : Fin M × ↥Z => (k.1, (k.2 : BraidSpace)))
      (fun k hk => ?_) (fun u _ v _ h => Prod.ext (congrArg (fun p : Fin M × BraidSpace => p.1) h)
        (Subtype.ext (congrArg (fun p : Fin M × BraidSpace => p.2) h)))
    have he : r.plan.box k.1 = r.plan.box i.1 ∧
        dist (i.2 : BraidSpace) k.2 ≤ (Q : ℝ) ^ 22 := by
      rcases hs k hk with h | h
      · obtain ⟨_, hb, hd⟩ := r.mem_checks.mp h
        exact ⟨hb.symm, hd⟩
      obtain ⟨_, hb, hd⟩ := r.mem_checks.mp h
      exact ⟨hb, (dist_comm _ _).trans_le hd⟩
    exact Finset.mem_product.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _, he.1⟩,
      Finset.mem_filter.mpr ⟨k.2.property, he.2⟩⟩
  rw [Finset.card_product] at hc
  have hq : 100 ≤ (Q : ℝ) := by exact_mod_cast hQ
  have ht : (T.card : ℝ) ≤ (Q : ℝ) ^ 20 := by exact_mod_cast hbox (r.plan.box i.1)
  have hd : (D.card : ℝ) ≤ (10 * (Q : ℝ) ^ 22) ^ 2 :=
    hz i.2 _ (one_le_pow₀ (by linarith))
  refine (Nat.cast_le (α := ℝ) |>.mpr hc).trans ?_
  rw [Nat.cast_mul]
  exact (mul_le_mul ht hd (by positivity) (by positivity)).trans (prediction_degree_power hq)

end FPP3
