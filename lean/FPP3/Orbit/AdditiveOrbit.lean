module

public import FPP3.Indices.CentralInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exact finite averages by adding a bounded difference
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

/-- S x n is the cumulative change over n steps. -/
def AdditiveOrbit (P : E → Prop) (Z : E → E) (S : E → ℕ → ℝ) : Prop :=
  ∀ x, P x → P (Z x) ∧ S x 0 = 0 ∧ ∀ n : ℕ, S x (n+1) = S x 1 + S (Z x) n

def CorrectedStep (P : E → Prop) (Z : E → E) (S : E → ℕ → ℝ)
    (φ : E → ℝ) (M a b : ℝ) : Prop :=
  ∀ x, P x → |φ x| ≤ M ∧ S x 1 + φ (Z x) - φ x ∈ Icc a b

noncomputable def orbitAverage (S : E → ℕ → ℝ) (k : ℕ) (x : E) : ℝ :=
  (∑ j ∈ Finset.range k, S x j) / k

theorem AdditiveOrbit.average (h : AdditiveOrbit P Z S) (hx : P x)
    {k : ℕ} (hk : 0 < k) :
    S x 1 + orbitAverage S k (Z x) - orbitAverage S k x = S x k / k := by
  obtain ⟨_,hz,hs⟩ := h x hx
  have he := Finset.sum_range_succ' (S x) k
  rw [Finset.sum_range_succ,hz,add_zero] at he
  have hs' : (fun i => S x (i+1)) = fun i => S x 1 + S (Z x) i := funext hs
  rw [hs',Finset.sum_add_distrib,Finset.sum_const,Finset.card_range,nsmul_eq_mul] at he
  have hk' : (k : ℝ) ≠ 0 := by positivity
  unfold orbitAverage
  field_simp
  linarith only [he]

theorem AdditiveOrbit.total (h : AdditiveOrbit P Z S)
    (hf : CorrectedStep P Z S φ M a b) (n : ℕ) (hx : P x) :
    a*n + φ x - M ≤ S x n ∧ S x n ≤ b*n + φ x + M := by
  induction n generalizing x with
  | zero =>
    rw [(h x hx).2.1,Nat.cast_zero,mul_zero,mul_zero]
    obtain ⟨hu,hv⟩ := abs_le.mp (hf x hx).1
    exact ⟨by linarith only [hv],by linarith only [hu]⟩
  | succ n ih =>
    obtain ⟨hn,_,hs⟩ := h x hx
    obtain ⟨hi,hj⟩ := ih hn
    obtain ⟨hl,hu⟩ := (hf x hx).2
    rw [hs,Nat.cast_succ]
    exact ⟨by linarith only [hi,hl],by linarith only [hj,hu]⟩

theorem AdditiveOrbit.bounds (h : AdditiveOrbit P Z S)
    (hf : CorrectedStep P Z S φ M a b) (n : ℕ) (hx : P x) :
    a*n - 2*M ≤ S x n ∧ S x n ≤ b*n + 2*M := by
  obtain ⟨hl,hu⟩ := h.total hf n hx
  obtain ⟨hi,hj⟩ := abs_le.mp (hf x hx).1
  exact ⟨by linarith only [hi,hl],by linarith only [hj,hu]⟩

end FPP3
