module

public import FPP3.Prism.RecordBridgeMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reversing a Gaussian bridge with an independent auxiliary coordinate
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable {Γ : Type*} [MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]

noncomputable def liftedState (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × Γ))) : (WhiteNoiseConfig (Pt 2) × Γ) :=
  (bridgeNoise U C A p z.1 z.2.1,z.2.2)

noncomputable def liftedInnovation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × Γ))) : ι → ℝ :=
  cutInnovation U C p A (z.1,z.2.1)

noncomputable def liftedInput (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ))) : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × Γ)) :=
  (bridgeNoise U C A p z.1.1 z.2,cutInnovation U C p A (z.1.1,z.2),z.1.2)

theorem measurable_liftedState (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) :
    Measurable (liftedState U C A p (Γ := Γ)) :=
  ((measurable_bridgeNoise U C A p).comp
    (measurable_fst.prodMk measurable_snd.fst)).prodMk measurable_snd.snd

theorem measurable_liftedInnovation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) :
    Measurable (liftedInnovation U C A p (Γ := Γ)) :=
  (measurable_cutInnovation U C p A).comp (measurable_fst.prodMk measurable_snd.fst)

theorem liftedInput_preserving (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (P : Measure Γ) [IsProbabilityMeasure P] :
    MeasurePreserving (liftedInput U C A p) ((μ.prod P).prod (normalVector ι)) (μ.prod ((normalVector ι).prod P)) := by
  let : IsProbabilityMeasure μ := IsotropicVariance.Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let N := normalVector ι
  have hh := measurePreserving_prodAssoc μ N P
  have he := ((MeasurePreserving.id μ).prod
    (Measure.measurePreserving_swap (μ := P) (ν := N))).comp (measurePreserving_prodAssoc μ P N)
  have hj := (noiseObservation_preserving hμ hU (cut_unit C hp hp' A)).prod
    (MeasurePreserving.id P)
  exact hh.comp (hj.comp ((MeasurePreserving.symm _ hh).comp he))

omit [MeasurableSpace Γ] in
theorem liftedInput_reverse (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ))) :
    (liftedState U C A p (liftedInput U C A p z),liftedInnovation U C A p (liftedInput U C A p z)) = z := by
  have hh := noiseObservation_involution hU (cut_unit C hp hp' A) (z.1.1,z.2)
  have h₁ := congrArg Prod.fst hh
  have h₂ := congrArg Prod.snd hh
  exact Prod.ext (Prod.ext h₁ rfl) h₂

end FPP3
