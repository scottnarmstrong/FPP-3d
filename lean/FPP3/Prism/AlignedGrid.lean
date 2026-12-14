module

public import FPP3.Prism.AlignedVisits
public import FPP3.Prism.CoarseCollision
public import FPP3.Prism.IncidenceEnergy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# Moving the collision bound back to the original plane

Longitudinal progress bounds the distance between visits on nearby
planes. One fine position then has only boundedly many compatible
coarse records, even as the fine mesh tends to zero.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper

namespace FPP3

/-- A bound for the list degree at signed lag at most seven radii. -/
noncomputable def alignedDegree (c : ℝ) : ℕ := (2 * ⌈8 * (3 + 7 / c)⌉₊ + 1) ^ 2

theorem alignedDegree_pos (c : ℝ) : 0 < alignedDegree c := by unfold alignedDegree; positivity

theorem aligned_neighbors {c r u : ℝ} (hc : 0 < c) (hu : 0 < u) (hur : u ≤ r) (M N : ℕ) :
    ∃ B : Grid M → Finset (Grid N), (∀ g, (B g).card ≤ alignedDegree c) ∧
      ∀ x y : Pt 2, ‖x‖ ≤ u * M → ‖y‖ ≤ r / 4 * N → dist x y ≤ max r (7 * r / c) →
        gridCode N (r / 4) y ∈ B (gridCode M u x) := by
  have hr := hu.trans_le hur
  have hd : max r (7 * r / c) ≤ r + 7 * r / c :=
    max_le (le_add_of_nonneg_right (by positivity)) (le_add_of_nonneg_left hr.le)
  obtain ⟨B, hB, he⟩ := exists_grid_neighbors M N hu (show 0 < r / 4 by positivity)
    (r + 7 * r / c)
  refine ⟨B, fun g => (hB g).trans ?_, fun x y hx hy h => he x y hx hy (h.trans hd)⟩
  have hl : 2 * (r + 7 * r / c + u + r / 4) / (r / 4) ≤ 8 * (3 + 7 / c) := by
    rw [div_le_iff₀ (by positivity : 0 < r / 4)]
    field_simp
    linarith only [mul_le_mul_of_nonneg_left hur hc.le, mul_pos hr hc]
  unfold alignedDegree
  gcongr

variable {Ω : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {Γ : ℕ → RectifiableCurve (Pt 2)} {s : Ω → ℕ}
  {c W α r u t t' : ℝ} {M N : ℕ} {y : Pt 2} {E : Set Ω}

theorem aligned_grid_energy (hm : m ≤ mΩ)
    (hs : Measurable s) (hxy : ∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y)
    (hc : 0 < c) (hu : 0 < u) (hur : u ≤ r) (hW : W ≤ r)
    (ht : t ∈ Icc 0 (Pt.lon y)) (ht' : t' ∈ Icc 0 (Pt.lon y)) (hgap : |t' - t| ≤ 7 * r)
    (hM : ∀ ω, (Γ (s ω)).length.toReal ≤ u * M)
    (hN : ∀ ω, (Γ (s ω)).length.toReal ≤ r / 4 * N)
    (hE : MeasurableSet E) (hal : ∀ ω ∉ E, Aligned (Γ (s ω)) W c α) :
    collisionEnergy P m (fun ω => crossingCode M u t (Γ (s ω))) univ ≤
      alignedDegree c *
        collisionEnergy P m (fun ω => crossingCode N (r / 4) t' (Γ (s ω))) univ +
      2 * P.real E := by
  have hD := crossingCode_measurable hs Γ M u t
  have hC := crossingCode_measurable hs Γ N (r / 4) t'
  obtain ⟨B, hB, hnear⟩ := aligned_neighbors hc hu hur M N
  refine (collisionEnergy_discard (P := P) hm hD MeasurableSet.univ hE).trans
    (add_le_add (collisionEnergy_incident hm hD hC (MeasurableSet.univ.diff hE)
      MeasurableSet.univ sdiff_subset hB ?_) le_rfl)
  intro ω hω
  obtain ⟨h0, h1⟩ := hxy (s ω)
  have he : Icc (Pt.lon ((Γ (s ω)).toFun 0)) (Pt.lon ((Γ (s ω)).toFun 1)) = Icc 0 (Pt.lon y) := by
    rw [h0, h1]
    rfl
  have hh := aligned_crossing_dist (hal ω hω.2) hc (he.symm ▸ ht) (he.symm ▸ ht')
  exact hnear _ _ (crossing_point_bound h0 h1 ht (hM ω))
    (crossing_point_bound h0 h1 ht' (hN ω))
    (hh.trans (max_le_max hW (div_le_div_of_nonneg_right hgap hc.le)))

end FPP3
