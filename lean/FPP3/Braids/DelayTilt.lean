module

public import FPP3.Braids.DelayProduct
public import FPP3.Braids.DelayReward
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing the survival product to the tilted product
-/

@[expose] public section

open Real Set Filter
namespace FPP3

variable {M e c p q u v ρ θ a b δ : ℝ} {N n k l d m : ℕ}
    {P Q F G : ℕ → ℝ}


noncomputable def tiltedRows (θ : ℝ) (P Q : ℕ → ℝ) (j : ℕ) := P j - θ*Q j

theorem tiltedRows_bounds (hθ : 0 ≤ θ)
    (hp : ∀ j, P j ∈ Icc (0:ℝ) 1) (hq : ∀ j, Q j ∈ Icc (0:ℝ) 1) (j : ℕ) :
    tiltedRows θ P Q j ∈ Icc (-θ) 1 := by
  unfold tiltedRows
  exact ⟨by linarith only [(hp j).1,mul_le_of_le_one_right hθ (hq j).2],
    (sub_le_self _ (mul_nonneg hθ (hq j).1)).trans (hp j).2⟩

theorem DelayStep.subsolution (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1)
    (hp : ∀ j, P j ∈ Icc (0:ℝ) 1) (hq : ∀ j, Q j ∈ Icc (0:ℝ) 1)
    (n : ℕ) :
    let F := fun j => delayProduct d a P j * delayReward (a*θ/2) Q j
    F (n+1) ≤ F n - a*F (n-d)*tiltedRows θ P Q n := by
  let W := delayProduct d a P
  let V := delayReward (a*θ/2) Q
  have hw (j : ℕ) : 0 ≤ W j := h.product_nonneg (fun i => (hp i).2) j
  have hv : Monotone V := delayReward_mono
    (div_nonneg (mul_nonneg h.1.le hθ.1) (by norm_num)) (fun j => (hq j).1)
  have he : W (n+1) * (V (n+1) - V n) ≤ W (n-d) * (a*θ*Q n*V (n-d)) := by
    refine mul_le_mul (h.product_anti hp (by omega : n-d ≤ n+1)) (h.reward_increment hθ hq n)
      (sub_nonneg.mpr (hv (Nat.le_succ _))) (hw _)
  have hf := mul_le_mul_of_nonneg_left (hv (Nat.sub_le n d))
    (mul_nonneg (mul_nonneg h.1.le (hw (n-d))) (hp n).1)
  have hu : W (n+1) * V n = W n * V n - a*W (n-d)*P n*V n := by
    rw [← sub_mul]
    exact congrArg (· * V n) (delayProduct_succ d a P n)
  change W (n+1) * V (n+1) ≤ W n * V n - a*(W (n-d)*V (n-d))*(P n - θ*Q n)
  linarith only [he,hf,hu]

theorem DelayStep.tilt (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1)
    (hp : ∀ j, P j ∈ Icc (0:ℝ) 1) (hq : ∀ j, Q j ∈ Icc (0:ℝ) 1)
    (n : ℕ) :
    delayProduct d a P n * delayReward (a*θ/2) Q n ≤
      delayProduct d a (tiltedRows θ P Q) n := by
  let U := delayProduct d a (tiltedRows θ P Q)
  let V := fun j => delayProduct d a P j * delayReward (a*θ/2) Q j
  refine sub_nonneg.mp (h.nonneg (F:=fun j => U j - V j) ?_ ?_ n)
  · simp [U,V,delayProduct_zero,delayReward]
  intro j hj
  have he : U (j+1) = U j - a*U (j-d)*tiltedRows θ P Q j := delayProduct_succ _ _ _ _
  have hv : V (j+1) ≤ V j - a*V (j-d)*tiltedRows θ P Q j := h.subsolution hθ hp hq j
  have hh := mul_le_of_le_one_right (mul_nonneg h.1.le hj)
    (tiltedRows_bounds hθ.1 hp hq j).2
  linarith only [he,hv,hh]

end FPP3
