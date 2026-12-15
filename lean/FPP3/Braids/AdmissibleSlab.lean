module

public import FPP3.Braids.SlabPairs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform moment estimates in one independent slab
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}

noncomputable def slabCoefficient (m : ℕ) (ρ b : ℝ) : ℝ :=
  2 * boxBudget m ρ b (4*(m:ℝ)) + 1

theorem slabCoefficient_pos (m : ℕ) (hρ : 0 < ρ) (hb : 0 ≤ b) :
    0 < slabCoefficient m ρ b :=
  add_pos (mul_pos (by norm_num) (boxBudget_pos m hρ hb (by positivity))) one_pos

theorem admissible_slab (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hL : 3*s ≤ L)
    (hW : 4 * √m * W ≤ s / 128) (hW' : W^2 = s * (A*s^χ))
    (hS : SlabBudget X b C) (hlog : C*log (2+s)^2 ≤ A*s^χ)
    (hp : p.IsAdmissible s W 1) :
    IsOs X.P 1 (slabCoefficient m ρ b * (A*s^χ))
      (fun ω => ⨆ (u : p.first) (v : p.second), |X.slabTime b p.slab ω u v - dist (u : Pt m) v|) := by
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  have hT := admissible_boxes hm h hb hb' hA hρ hχ hχ' hs hL hW hW' hp
  obtain ⟨D,hD,hcomp⟩ := hS.2.1 s W p (by linarith only [hs]) hW hp
  have hd : 0 ≤ p.dist := hp.1.symm ▸ hs₀.le
  have hc := boxBudget_pos m hρ hb (by positivity : 0 ≤ 4*(m:ℝ))
  have hl := log_pos (by linarith only [hs₀] : (1:ℝ) < 2+s)
  have hC := hS.1
  have hpair := profile_slabTime (show X.IsUpperBound b from hb') hb' hb p.slab
    (cubePair_first_subset_set p hd) (cubePair_second_subset_set p hd)
    ⟨_,cubePair_center₁_mem p hp.2.1⟩ ⟨_,cubePair_center₂_mem p hp.2.2.2.1⟩
    (fun _ hu _ hv => (slab_pair_distance hs₀ hW hp hu hv).1)
    (by positivity) (by positivity) hT hD hcomp
  refine hpair.mono_scale zero_le_one (by positivity) ?_
  unfold slabCoefficient
  rw [add_mul,one_mul]
  exact add_le_add le_rfl hlog

end FPP3
