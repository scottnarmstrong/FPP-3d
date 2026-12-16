module

public import FPP3.Growth.Envelopes
public import Mathlib.MeasureTheory.Function.FactorsThrough

/-!
# A measurable local version of the clipped mesh minimum
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {R K H δ : ℝ}

variable {w v : RationalTrajectory} {a b l : ℚ} {N : ℕ} {B L c : ℝ} {E : Set BraidSpace}
    {G : Set RationalTrajectory}

def meshRegion (E : Set BraidSpace) (δ : ℝ) : Set BraidSpace :=
  {y | ∃ x ∈ E, dist y x ≤ δ}

def meshChoices (G : Set RationalTrajectory) (a b : ℚ) (N : ℕ) (R δ : ℝ) :=
  {v | ∃ w ∈ G, v ∈ meshTube a b N R δ w}

theorem meshChoices_compact (hG : IsCompact G) (a b : ℚ) (N : ℕ) (R δ : ℝ) :
    IsCompact (meshChoices G a b N R δ) := by
  refine (pathWindow_compact isClosed_univ (Icc a b) R R).of_isClosed_subset ?_ ?_
  · refine closed_witness hG ?_
    refine IsClosed.inter
      ((pathWindow_compact isClosed_univ (Icc a b) R R).isClosed.preimage continuous_fst)
      (IsClosed.inter ?_ ?_)
    · change IsClosed {z : RationalTrajectory × RationalTrajectory |
        ∀ l, l ∈ uniformNodes a b N → z.1 l = z.2 l}
      exact closed_all fun l => closed_all fun _ =>
        isClosed_eq ((continuous_apply l).comp continuous_fst)
          ((continuous_apply l).comp continuous_snd)
    exact closed_all fun l => closed_all fun _ =>
      isClosed_le (((continuous_apply l).comp continuous_fst).dist
        ((continuous_apply l).comp continuous_snd)) continuous_const
  rintro v ⟨_,_,hv⟩
  exact hv.1

theorem meshChoices_spatial (hab : a < b) (hG : IsCompact G)
    (hw : G ⊆ pathWindow (Icc a b) E B H) (N : ℕ) (R δ c : ℝ) :
    MeasurableSet[spatialActionInfo (meshRegion E δ)]
      (actionHit (meshChoices G a b N R δ) (Icc a b) a b c) := by
  refine actionHit_spatial (B := R) hab (le_max_left 0 R)
    (meshChoices_compact hG a b N R δ) ?_ _
  rintro v ⟨w,hh,hv⟩
  have hm := pathWindow_mono (le_refl R) (le_max_right 0 R) hv.1
  exact ⟨hm.1,fun l hl => ⟨w l,(hw hh).2.1 l hl,hv.2.2 _ hl⟩,hm.2.2⟩

theorem meshChoices_iff (hab : a < b) (hN : 0 < N) (hG : IsCompact G) (hne : G.Nonempty)
    (hw : G ⊆ pathWindow (Icc a b) E B H) (hr : MeshRecovery a b B H L K R δ N)
    (hX : RationalComposes X) (he : LinearEnvelope X a b K) (hc : c ≤ L) :
    meshMinimum G (uniformTimes a b N) N X ≤ c ↔
      X ∈ actionHit (meshChoices G a b N R δ) (Icc a b) a b c := by
  rw [meshMinimum_le_iff hG hne]
  constructor
  · rintro ⟨w,h,hc'⟩
    have hm := hw h
    obtain ⟨v,hv,hv'⟩ := hr hX he ⟨hm.1,fun _ _ => mem_univ _,hm.2.2⟩ hc hc'
    exact ⟨v,⟨w,h,hv⟩,hv'⟩
  rintro ⟨v,⟨w,h,hv⟩,hv'⟩
  exact ⟨w,h,meshTube_cost hab hN hv hv'⟩

theorem mesh_local_version (hab : a < b) (hN : 0 < N) (hG : IsCompact G)
    (hne : G.Nonempty) (hw : G ⊆ pathWindow (Icc a b) E B H)
    (hr : MeshRecovery a b B H L K R δ N) :
    ∃ g : RationalField → ℝ, Measurable[spatialActionInfo (meshRegion E δ)] g ∧
      ∀ X, RationalComposes X → LinearEnvelope X a b K →
        g X = min (meshMinimum G (uniformTimes a b N) N X) L := by
  let S := {X | RationalComposes X ∧ LinearEnvelope X a b K}
  let M := spatialActionInfo (meshRegion E δ)
  let f : S → ℝ := fun x => min (meshMinimum G (uniformTimes a b N) N x.val) L
  have hm : Measurable[M.comap (Subtype.val : S → RationalField)] f := by
    refine measurable_of_Iic fun c => ?_
    by_cases h : L ≤ c
    · have h' : f ⁻¹' Iic c = univ :=
        eq_univ_of_forall fun x => (min_le_right _ L).trans h
      rw [h']
      exact MeasurableSet.univ
    refine ⟨_,meshChoices_spatial hab hG hw N R δ c,?_⟩
    ext x
    change x.val ∈ actionHit (meshChoices G a b N R δ) (Icc a b) a b c ↔
      min (meshMinimum G (uniformTimes a b N) N x.val) L ≤ c
    rw [min_le_iff,or_iff_left h]
    exact (meshChoices_iff hab hN hG hne hw hr x.property.1 x.property.2
      (le_of_not_ge h)).symm
  obtain ⟨g,hg,he⟩ := hm.exists_eq_measurable_comp
  exact ⟨g,hg,fun X hX he' => (congrFun he ⟨X,hX,he'⟩).symm⟩

end FPP3
