module

public import FPP3.Braids.AdmissibleBoxes
public import IsotropicVariance.Paper.Closing.Main
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Armstrong–Bou-Rabee slab comparison for the selected cube pairs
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

theorem slab_pair_distance (hs : 0 < s) (hW : 4 * √m * W ≤ s / 128)
    (hp : p.IsAdmissible s W 1) {u v : Pt m} (hu : u ∈ p.first) (hv : v ∈ p.second) :
    dist u v ≤ 2*s ∧ Contracts.IsSlabPair p.slab p.center₁ u v := by
  obtain ⟨hl,hr,_,hd⟩ := cubePair_dists hp hs hW
  have hw : p.slab.width = s := hp.1
  have hh : dist u v ≤ 2*s := by
    have h := dist_triangle4 u p.center₁ p.center₂ v
    rw [dist_comm p.center₂ v] at h
    linarith only [h,hl u hu,hr v hv,hd,hs]
  refine ⟨hh,Or.inl ⟨cubePair_first_subset_face₀ p hu,cubePair_second_subset_face₁ p hv⟩,?_,?_⟩
  · rw [← dist_eq_norm,hw]
    linarith only [hl u hu,hs]
  · rw [← dist_eq_norm,dist_comm,hw]
    exact hh.trans (mul_le_mul_of_nonneg_right
      (Real.le_sqrt_of_sq_le (by norm_num : (2:ℝ)^2 ≤ 5)) hs.le)

def SlabBudget (X : Setting m) (b C : ℝ) : Prop :=
  0 < C ∧
  (∀ (s W : ℝ) (p : CubePair m), 2 < s → 4 * √m * W ≤ s/128 →
    p.IsAdmissible s W 1 → ∃ D : X.Ω → ℝ, IsOs X.P 1 (C*log (2+s)^2) D ∧
      ∀ ω, ∀ u ∈ p.first, ∀ v ∈ p.second,
        X.slabTime b p.slab ω u v - X.passTime ω u v ≤ D ω ∧
        0 ≤ X.slabTime b p.slab ω u v - X.passTime ω u v) ∧
  ∀ (N : ℕ) (s : ℝ), 1 ≤ N → 2 < s →
    (∀ ω, 0 ≤ X.F b N s 0 ω - X.TRV (N*s) ω) ∧
    IsOs X.P 1 (C*N*log (2+N*s)^2) (fun ω => X.F b N s 0 ω - X.TRV (N*s) ω)

theorem slabBudget_of_normalized (hm : 1 ≤ m) (hX : X.IsNormalized) (hb : X.IsUpperBound b) :
    ∃ C, SlabBudget X b C := by
  obtain ⟨C,hC,hp,hr⟩ := Closing.slabStatement_holds m hm X hX b hb
  refine ⟨C,hC,?_,?_⟩
  · intro s W p hs hW ha
    have hw : p.slab.width = s := ha.1
    have hs' : 0 < s := by linarith only [hs]
    obtain ⟨hn,hD⟩ := hp p.slab p.center₁ (by rwa [hw])
    rw [hw] at hD
    refine ⟨_,hD,?_⟩
    intro ω u hu v hv
    have hh := (slab_pair_distance hs' hW ha hu hv).2
    exact ⟨le_iSup_slabPair hb _ _ (hw.symm ▸ hs'.le) ω hh,hn ω u v hh⟩
  · intro N s hN hs
    simpa only [zero_add,Setting.TRV] using hr N s 0 hN hs

end FPP3
