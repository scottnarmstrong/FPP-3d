module

public import FPP3.Growth.Envelopes
import Mathlib.Tactic.Positivity

/-!
# Comparison of two separated mesh events via countably many path tubes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {R K H δ ε : ℝ}

variable {I : Type} {l₀ l₁ : I × Bool → ℚ} {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {C : I × Bool → RationalTrajectory → ℝ} {D : ∀ i, Set (G i)} {B : ℝ} {N : ℕ}

theorem mesh_pair_comparison [Countable I] {A R : I × Bool → ℝ}
    (hν : RationalPairComparison ν)
    (hc : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (he : (ν : Measure RationalField).real
      {X | ¬ ∀ i, LinearEnvelope X (l₀ i) (l₁ i) K} ≤ ε)
    (hδ : 0 < δ) (hN : 0 < N) (hl : ∀ i, l₀ i < l₁ i)
    (hw : PairWindow l₀ l₁ G δ B H) (hC : ∀ i, Continuous (C i))
    (hA : ∀ i, ∀ w ∈ G i, C (i,false) w.1 ≤ A (i,false) ∧ C (i,true) w.2 ≤ A (i,true))
    (hr : ∀ i, MeshRecovery (l₀ i) (l₁ i) B H (A i) K (R i) δ N) :
    let P := (ν : Measure RationalField)
    P.real (commonHit (pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N))) ≤
      (P.prod P).real (pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁ C N)) + ε := by
  choose D hDc hD using fun i => TopologicalSpace.exists_countable_dense (G i)
  let : ∀ i, Countable (D i) := fun i => (hDc i).to_subtype
  let J := Σ i, D i
  let p : J → RationalTrajectory := fun j => j.2.val.val.1
  let q : J → RationalTrajectory := fun j => j.2.val.val.2
  let f : J × Bool → I × Bool := fun i => (i.1.1,i.2)
  let V : J → Set (RationalTrajectory × RationalTrajectory) := fun j =>
    meshTube (l₀ (j.1,false)) (l₁ (j.1,false)) N (R (j.1,false)) δ (p j) ×ˢ
    meshTube (l₀ (j.1,true)) (l₁ (j.1,true)) N (R (j.1,true)) δ (q j)
  let Y : J × Bool → RationalTrajectory → ℝ := fun i _ =>
    C (f i) (if i.2 then q i.1 else p i.1)
  have hV : SeparatedPairs (l₀ ∘ f) (l₁ ∘ f) V := by
    intro j
    let m := max (R (j.1,false)) (R (j.1,true))
    refine ⟨(meshTube_compact _ _ _ _ _ _).prod (meshTube_compact _ _ _ _ _ _),
      δ/3,m,m,by positivity,?_⟩
    intro w h
    exact ⟨pathWindow_mono (le_max_left _ _) (le_max_left _ _) h.1.1,
      pathWindow_mono (le_max_right _ _) (le_max_right _ _) h.2.1,
      tube_separation hδ (hw j.1 _ j.2.val.property).2.2 h.1 h.2⟩
  let Z := pathPairHit V (pairBudget (l₀ ∘ f) (l₁ ∘ f)
    (fun i => Icc (l₀ (f i)) (l₁ (f i))) Y)
  let P := (ν : Measure RationalField)
  have hz : P.real (commonHit Z) ≤ (P.prod P).real Z :=
    hν J _ _ V Y (fun i => hl (f i)) hV (fun _ => continuous_const)
  have hz' : Z ⊆ pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁ C N) := by
    rintro z ⟨j,w,hm,hx,hy⟩
    exact ⟨j.1,_,j.2.val.property,meshTube_cost (hl _) hN hm.1 hx,
      meshTube_cost (hl _) hN hm.2 hy⟩
  dsimp only
  apply le_trans _ ((measureReal_union_le _ _).trans
    (add_le_add (hz.trans (measureReal_mono hz')) he))
  rw [pairMesh_dense hD l₀ l₁ hC]
  apply ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hc] with X hX
  rintro ⟨j,hx,hy⟩
  by_cases hh : ∀ i, LinearEnvelope X (l₀ i) (l₁ i) K
  · have wh := hw j.1 _ j.2.val.property
    have cap := hA j.1 _ j.2.val.property
    obtain ⟨x,hx',hx''⟩ := hr (j.1,false) hX (hh _) wh.1 cap.1 (le_of_lt hx)
    obtain ⟨y,hy',hy''⟩ := hr (j.1,true) hX (hh _) wh.2.1 cap.2 (le_of_lt hy)
    exact Or.inl ⟨j,(x,y),⟨hx',hy'⟩,hx'',hy''⟩
  exact Or.inr hh

end FPP3
