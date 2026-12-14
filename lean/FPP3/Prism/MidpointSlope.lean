module

public import FPP3.Prism.LocalVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending a finite displacement by midpoint semiconcavity
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}
variable {K α : ℝ}

theorem concave_chord_zero_one {g : ℝ → ℝ} (hg : Continuous g)
    (hm : ∀ a b, g a + g b ≤ 2 * g ((a+b)/2)) (hα : 0 ≤ α) (hα' : α ≤ 1) :
    (1-α)*g 0 + α*g 1 ≤ g α := by
  let f := fun t => (1-t)*g 0 + t*g 1 - g t
  have hc : Continuous f := by unfold f; fun_prop
  obtain ⟨t,ht,hh⟩ := isCompact_Icc.exists_isMaxOn
    (Set.nonempty_Icc.mpr (show (0:ℝ) ≤ 1 by norm_num)) hc.continuousOn
  have hu : f t ≤ 0 := by
    obtain ⟨ht0,ht1⟩ := ht
    rcases le_total t (1/2) with h|h
    · have he := hm 0 (2*t)
      rw [show (0+2*t)/2 = t by ring] at he
      have hl : f (2*t) ≤ f t := hh (show 2*t ∈ Icc (0:ℝ) 1 from ⟨by linarith,by linarith⟩)
      unfold f at hl ⊢
      linarith only [he,hl]
    have he := hm (2*t-1) 1
    rw [show (2*t-1+1)/2 = t by ring] at he
    have hl : f (2*t-1) ≤ f t := hh (show 2*t-1 ∈ Icc (0:ℝ) 1 from ⟨by linarith,by linarith⟩)
    unfold f at hl ⊢
    linarith only [he,hl]
  exact sub_nonpos.mp ((hh (show α ∈ Icc (0:ℝ) 1 from ⟨hα,hα'⟩)).trans hu)

def BlockSemiconcave (K : ℝ) (S : Set ι) (F : (ι → ℝ) → ℝ) : Prop :=
  ∀ (x v : ι → ℝ), (∀ i ∈ S, v i = 0) →
    F (x+v) + F (x-v) ≤ 2*F x + 2*(K * (∑ i, v i^2))

theorem shift_energy_smul (v : ι → ℝ) (t : ℝ) :
    (∑ i, (t • v) i ^ 2) = t^2 * (∑ i, v i^2) := by
  simp only [Pi.smul_apply,smul_eq_mul,mul_pow,Finset.mul_sum]

theorem semiconcave_chord (hc : Continuous F) (hk : 0 ≤ K) (hm : BlockSemiconcave K S F)
    (hv : ∀ i ∈ S, v i = 0) (hα : 0 ≤ α) (hα' : α ≤ 1) (x : ι → ℝ) :
    α * (F (x+v) - F x) - (F (x+α • v) - F x) ≤
      α * (K * (∑ i, v i^2)) := by
  let g := fun t : ℝ => F (x+t • v) - (K*(∑ i, v i^2))*t^2
  have hg : Continuous g := by unfold g; fun_prop
  have hh (a b : ℝ) : g a + g b ≤ 2*g ((a+b)/2) := by
    let y := x + ((a+b)/2) • v
    have he := hm y (((a-b)/2) • v) (fun i hi => by simp [hv i hi])
    have hl : y + ((a-b)/2) • v = x + a • v := by
      unfold y
      rw [add_assoc,← add_smul,show (a+b)/2+(a-b)/2 = a by ring]
    have hr : y - ((a-b)/2) • v = x + b • v := by
      unfold y
      rw [add_sub_assoc,← sub_smul,show (a+b)/2-(a-b)/2 = b by ring]
    rw [hl,hr,shift_energy_smul] at he
    unfold g
    unfold y at he
    linarith only [he]
  have hu := concave_chord_zero_one hg hh hα hα'
  simp only [g,zero_smul,add_zero,one_smul] at hu
  have hn := mul_nonneg (mul_nonneg hk
    (show 0 ≤ (∑ i, v i^2) from Finset.sum_nonneg fun _ _ => sq_nonneg _)) (sq_nonneg α)
  linarith only [hu,hn]

end FPP3
