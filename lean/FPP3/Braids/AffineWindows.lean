module

public import FPP3.Braids.AffineTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform exclusion on a finite catalogue of windows
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


theorem AffineClose.restrict (h : AffineClose a b δ w w') (ha : a ≤ c) (hb : d ≤ b) :
    AffineClose c d δ w w' := by
  intro ε he
  obtain ⟨p,q,hp⟩ := h ε he
  exact ⟨p,q,fun l hl => hp l (Icc_subset_Icc ha hb hl)⟩

theorem affine_windows (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    {ι : Type*} [Fintype ι] {l₀ l₁ : ι → ℚ} (hl : ∀ i, l₀ i < l₁ i)
    (hB : 0 ≤ B) (D : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      (ν : Measure RationalField).real
        (⋃ i : ι, affineClash (l₀ i) (l₁ i) B D δ) ≤ ε := by
  let c := ε/((Fintype.card ι:ℝ)+1)
  have hc : 0 < c := by unfold c; positivity
  have hh := eventually_all.mpr fun i => affine_clash_small hρ hr (hl i) hB D hc
  obtain ⟨δ,hδ,h⟩ := (hh.and (show ∀ᶠ δ : ℝ in 𝓝[>] (0:ℝ), 0 < δ from
    self_mem_nhdsWithin)).exists
  refine ⟨δ,h,?_⟩
  intro ν hν
  refine (finite_failure_union (Subset.refl _) (fun i => hδ i ν hν)).trans ?_
  have he : ((Fintype.card ι:ℝ)+1)*c = ε := by
    unfold c
    field_simp
  linarith

theorem affine_window_meeting {ι : Type*} {l₀ l₁ : ι → ℚ}
    (hX : X ∉ ⋃ i, affineClash (l₀ i) (l₁ i) B D δ) (i : ι)
    (hl : a ≤ l₀ i) (hu : l₁ i ≤ b) (hw : TracksIn a b B w)
    (hw' : TracksIn a b B w') (ha : AffineClose a b δ w w')
    (h₁ : ActionLe X w (Icc (l₀ i) (l₁ i)) (l₀ i) (l₁ i) D)
    (h₂ : ActionLe X w' (Icc (l₀ i) (l₁ i)) (l₀ i) (l₁ i) D) :
    ¬ Disjoint (trackGraph (l₀ i) (l₁ i) w) (trackGraph (l₀ i) (l₁ i) w') := by
  intro hd
  refine hX (mem_iUnion.mpr ⟨i,w,w',?_,?_,ha.restrict hl hu,hd,h₁,h₂⟩)
  · exact fun _ ht => hw _ (Icc_subset_Icc hl hu ht)
  exact fun _ ht => hw' _ (Icc_subset_Icc hl hu ht)

end FPP3
