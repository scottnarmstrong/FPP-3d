module

public import FPP3.Growth.TubeInfo
public import Mathlib.Probability.ProductMeasure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Spatial events localized along a weakly convergent sequence

Approximate each limiting event by events in the corresponding spatial
regions before taking the limit. The approximations live on a common
probability space, so their error probabilities control the joint event.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {ν μ : ProbabilityMeasure RationalField}
    {μₙ : ℕ → ProbabilityMeasure RationalField} {ρ R K H δ ε : ℝ}

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω} {T : ℕ → Ω → RationalField}
    {A : Set RationalField} {E E₁ E₂ : Set BraidSpace}

theorem ScaleLimit.local_event [IsProbabilityMeasure P] (h : ScaleLimit ρ μₙ μ)
    (ht : ∀ j, MeasurePreserving (T j) P (μₙ j : Measure RationalField))
    (hδ : 0 < δ) (hA : A ∈ spatialEvents E) :
    LocalEvent P T (fun j => (spatialActionInfo (meshRegion E δ)).comap (T j))
      (μ : Measure RationalField) A := by
  obtain ⟨a,b,B,H,c,G,hab,_,hG,hw,rfl⟩ := hA
  rcases G.eq_empty_or_nonempty with h₀ | hne
  · have hh : actionHit G (Icc a b) a b c = ∅ := by
      ext X
      simp [actionHit,h₀]
    rw [hh]
    exact LocalEvent.empty _ _ _ _
  let F := fun (n : ℕ) (X : RationalField) =>
    min (meshMinimum G (uniformTimes a b (Nat.factorial n)) (Nat.factorial n) X) (c+1)
  refine local_threshold (G := F) (c := c) (actionHit_measurable hG _ _ _ _)
    (fun n => (meshMinimum_continuous hG _ _).min continuous_const) ?_ ?_
  · filter_upwards [h.regular] with X hX
    filter_upwards [meshMinimum_action hX.1 hab hG hne c] with n hn
    simp only [F,min_le_iff,not_le.mpr (lt_add_one c),or_false,hn]
  intro ε hε
  obtain ⟨K,hK,he⟩ := envelope_prob h.1 h.2.1 hε a b
  obtain ⟨R,hr⟩ := eventually_mesh_recovery hab hK hδ B H (c+1)
  filter_upwards [factorial_tendsto_atTop.eventually hr] with n hn
  obtain ⟨g,hg,hg'⟩ := mesh_local_version hab (Nat.factorial_pos n) hG hne hw hn
  refine Eventually.of_forall fun j => ⟨g ∘ T j, hg.comp (Measurable.of_comap_le le_rfl), ?_⟩
  let S := {X | ¬ LinearEnvelope X a b K}
  have hm : MeasurableSet S := (linearEnvelope_closed a b K).measurableSet.compl
  have hh : P.real (T j ⁻¹' S) ≤ ε := by
    rw [measureReal_def,(ht j).measure_preimage hm.nullMeasurableSet]
    exact he _ (h.2.2.1 j)
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)) hh
  filter_upwards [(ht j).quasiMeasurePreserving.ae (h.2.2.1 j).1] with x hx
  exact fun h' hs => h' (hg' _ hx.1 hs)

theorem info_comap_le {f : Ω → RationalField} (hf : Measurable f) (E : Set BraidSpace) :
    (spatialActionInfo E).comap f ≤ mΩ := by
  rintro _ ⟨A,hA,rfl⟩
  exact hf (spatialActionInfo_le E _ hA)

theorem spatial_pullback [IsProbabilityMeasure P] {f : Ω → RationalField}
    (hf : MeasurePreserving f P (ν : Measure RationalField))
    (hi : Indep (spatialActionInfo E₁) (spatialActionInfo E₂) (ν : Measure RationalField)) :
    Indep ((spatialActionInfo E₁).comap f) ((spatialActionInfo E₂).comap f) P := by
  apply (indep_iff_forall_indepSet _).mpr
  rintro _ _ ⟨A,hA,rfl⟩ ⟨B,hB,rfl⟩
  have hm := spatialActionInfo_le _ _ hA
  have hn := spatialActionInfo_le _ _ hB
  apply (indepSet_iff_measure_inter_eq_mul (hf.measurable hm) (hf.measurable hn) _).mpr
  rw [← preimage_inter,hf.measure_preimage (hm.inter hn).nullMeasurableSet,
    hf.measure_preimage hm.nullMeasurableSet,hf.measure_preimage hn.nullMeasurableSet]
  exact ((indep_iff_forall_indepSet _).mp hi _ _ hA hB).measure_inter_eq_mul

theorem ScaleLimit.spatial (h : ScaleLimit ρ μₙ μ)
    (hν : ∀ n, SlowBase (μₙ n) ρ) : RationalSpatialIndependence μ := by
  let P := Measure.infinitePi (fun j => (μₙ j : Measure RationalField))
  let T (j : ℕ) : (ℕ → RationalField) → RationalField := Function.eval j
  have ht (j : ℕ) : MeasurePreserving (T j) P (μₙ j : Measure RationalField) :=
    measurePreserving_eval_infinitePi _ _
  have ht' : UnitWeakLimit P T (μ : Measure RationalField) := by
    refine unitWeakLimit_of_probabilityLaw (fun j => (ht j).measurable) ?_
    have he (j) : probabilityLaw P (T j) (ht j).measurable = μₙ j :=
      Subtype.ext (ht j).map_eq
    simpa only [he] using h.2.2.2
  intro E₁ E₂ δ hδ hsep
  have hi (j : ℕ) := (hν j).spatial (meshRegion E₁ δ) (meshRegion E₂ δ) (δ/3)
    (by positivity) (by
      rintro x ⟨v,hv,hx⟩ y ⟨w,hw,hy⟩
      have hh := dist_triangle v x w
      rw [dist_comm v x] at hh
      linarith only [hsep _ hv _ hw,hx,hy,hh,dist_triangle x y w])
  exact independent_local_generators ht'
    (fun j => info_comap_le (ht j).measurable _) (fun j => info_comap_le (ht j).measurable _)
    (Eventually.of_forall fun j => spatial_pullback (ht j) (hi j))
    (𝒜 := spatialEvents E₁) (ℬ := spatialEvents E₂)
    (fun _ hA => h.local_event ht hδ hA) (fun _ hA => h.local_event ht hδ hA)

end FPP3
