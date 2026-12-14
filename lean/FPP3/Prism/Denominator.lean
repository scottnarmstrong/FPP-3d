module

public import FPP3.Prism.MeanDeficit

/-!
# A denominator bound at a random record

The uncommon observation for one label is measurable from the observed
region and independent randomization. Thus the conditional cap on
the position applies before summing over the list of ordinary labels.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [MeasureSpace E] [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  [Fintype ι] {U : ι → 𝓓((⊤ : Opens E), ℝ)} {a b : ι → ℝ}
  {μ : Measure (WhiteNoiseConfig E)} {c D t α : ℝ} {S : Set E}
  {κ δ : Type*} {d : WhiteNoiseConfig E → κ} {F : κ → WhiteNoiseConfig E → ℝ}
  {G : Set (WhiteNoiseConfig E)} {R : Finset κ}

theorem fresh_denominator (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (h : ∀ i, a i ^ 2 + b i ^ 2 = 1) (hs : ObservedIn U a b S)
    (hF : ∀ k, Measurable[regionInfo S] (F k)) (hb : ∀ k ν, 0 ≤ F k ν ∧ F k ν ≤ D)
    (hc : 0 < c) (ht : 0 ≤ t) (hα : 0 ≤ α) (π : κ → δ) (hG : MeasurableSet G)
    (hd : ∀ g, MeasurableSet {ν | π (d ν) = g})
    (hl : ∀ ν ∈ G, d ν ∈ R ∧ c ≤ F (d ν) ν)
    (hcap : ∀ g, ∀ᵐ ν ∂μ, symbolMass μ (regionInfo S) (fun ν => π (d ν)) G g ν ≤ α) :
    (μ.prod (normalVector ι)).real {z | freshAverage U a b (F (d z.1)) z < t} ≤
      μ.real Gᶜ + R.card * (t / c * α) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let Q := normalVector ι
  let L := fun k => {z | c ≤ F k z.1 ∧ freshAverage U a b (F k) z < t}
  let A := fun k => (Prod.fst ⁻¹' (G ∩ {ν | π (d ν) = π k})) ∩ L k
  have hh (k : κ) : (μ.prod Q).real (A k) ≤ t / c * α := by
    have hm := (hF k).mono (regionInfo_le S) le_rfl
    have hL : MeasurableSet (L k) :=
      (measurableSet_le measurable_const (hm.comp measurable_fst)).inter
        (measurableSet_lt (measurable_freshAverage _ _ _ hm) measurable_const)
    have hsec : ∀ x : ι → ℝ, MeasurableSet[regionInfo S] ((fun ν => (ν,x)) ⁻¹' L k) := by
      intro x
      let : MeasurableSpace (WhiteNoiseConfig E) := regionInfo S
      exact (measurableSet_le measurable_const (hF k)).inter
        (measurableSet_lt (regional_freshAverage hs (hF k) x) measurable_const)
    refine (extended_mass_bound (P := μ) (Q := Q) (regionInfo_le S) hα
      (hG.inter (hd (π k))) hL hsec (hcap (π k)) (Set.Subset.refl _)).trans ?_
    exact mul_le_mul_of_nonneg_right (freshAverage_small hμ hU h hm (hb k) hc ht) hα
  have hsub : {z | freshAverage U a b (F (d z.1)) z < t} ⊆
      (Prod.fst ⁻¹' Gᶜ) ∪ ⋃ k ∈ R, A k := by
    intro z hz
    by_cases hz' : z.1 ∈ G
    · exact Or.inr (Set.mem_iUnion₂.mpr
        ⟨d z.1, (hl z.1 hz').1, ⟨hz', rfl⟩, (hl z.1 hz').2, hz⟩)
    exact Or.inl hz'
  refine (measureReal_mono hsub).trans ((measureReal_union_le _ _).trans ?_)
  rw [measurePreserving_fst.measureReal_preimage hG.compl.nullMeasurableSet]
  refine add_le_add le_rfl ((measureReal_biUnion_finset_le R A).trans ?_)
  simpa only [Finset.sum_const, nsmul_eq_mul] using
    Finset.sum_le_sum (s := R) (fun k _ => hh k)

end FPP3
