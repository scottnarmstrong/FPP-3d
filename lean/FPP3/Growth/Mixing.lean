module

public import FPP3.Growth.LocalObservations
public import FPP3.Growth.ComparisonClosure

/-!
# From spatial independence to mixing of all finite orders

Truncate observations to balls whose radii tend to infinity more slowly
than the separations. Translation invariance controls the error at
moving sites. Spatial independence gives the product law for the truncations.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField} {δ : ℝ}

variable {I : Type} {V : ℕ → I → BraidSpace} {α : ℕ → ℝ}
    {κ : ProbabilityMeasure (I → RationalField)}

theorem separated_shift_limit [Fintype I] (hr : ∀ᵐ X ∂(ν : Measure RationalField), RegularField X)
    (hs : RationalStationary ν) (hi : RationalSpatialIndependence ν)
    (hα : Tendsto α atTop atTop)
    (hd : ∀ n, Pairwise fun i k => 2*α n + 2 < dist (V n i) (V n k))
    (hκ : Tendsto (fun n => ν.map (shiftSamples (V n))) atTop (𝓝 κ)) :
    iIndepFun (fun i (X : I → RationalField) => X i) (κ : Measure (I → RationalField)) := by
  obtain ⟨F,hm,he⟩ := site_approximation hα
  have hh (n) : Measurable (F n) := (hm n).mono (spatialActionInfo_le _) le_rfl
  have ht : TendstoInDistribution (fun n => shiftSamples (V n)) atTop id
      (fun _ => (ν : Measure RationalField)) (κ : Measure (I → RationalField)) := by
    refine ⟨fun n => (shiftSamples_measurable (V n)).aemeasurable,measurable_id.aemeasurable,?_⟩
    have hu : (⟨(κ : Measure (I → RationalField)).map id,inferInstance⟩ :
        ProbabilityMeasure (I → RationalField)) = κ := Subtype.ext Measure.map_id
    rw [hu]
    exact hκ
  let Y := fun n i => F n ∘ translateRational 0 (V n i)
  refine observed_limit_independent
    (U := fun i (X : I → RationalField) => X i) (e := rationalObservation) (Y := Y)
    ht (fun i => measurable_pi_apply i)
    (.of_eval fun z => (rationalObservation_continuous z).measurable)
    rationalObservation_generates
    (fun i z => (rationalObservation_continuous z).comp (continuous_apply i))
    (fun n i => (hh n).comp (hs _ _).measurable) ?_
    (fun i z => site_error_shift hr hs hh he (fun n => V n i) z)
  intro n
  rw [iIndepFun_iff_iIndep]
  apply iIndep_of_iIndep_of_le (spatial_balls_indep hi (hd n))
  intro i
  have hm' : Measurable[spatialActionInfo (closedBall (V n i) (α n))] (Y n i) :=
    (hm n).comp (translate_spatial_info _ _)
  exact hm'.comap_le

theorem spatial_mixing (hr : ∀ᵐ X ∂(ν : Measure RationalField), RegularField X)
    (hs : RationalStationary ν) (hi : RationalSpatialIndependence ν) : RationalMixing ν := by
  intro I _ V hd
  apply tendsto_of_subseq_tendsto
  intro ns hn
  obtain ⟨γ,_,hγ⟩ := separating_translations
    (V := V ∘ ns) (fun _ _ h => (hd h).comp hn)
  obtain ⟨δ,κ,hδ,hκ⟩ := shiftSamples_subsequence hs ((V ∘ ns) ∘ γ)
  have he := separated_shift_limit hr hs hi
    (tendsto_natCast_atTop_atTop.comp hδ.tendsto_atTop)
    (fun n => hγ (δ n)) hκ
  rw [fieldCopies_unique (shiftSamples_marginal hs hκ) he] at hκ
  exact ⟨γ ∘ δ,hκ⟩

end FPP3
