module

public import FPP3.Prism.WindowSlopeIntegral
public import FPP3.Prism.BridgePairing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slope tests chosen after the record and observed state
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable {Γ : Type*} [mΓ : MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]
variable {B : Finset ι} {O : Set ι} {E K θ ε α : ℝ}
    {H : β → (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ}

noncomputable def recordSlopeProbe (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (B : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (H : β → (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ) (ε : ℝ) (d : β)
    (z : (WhiteNoiseConfig (Pt 2) × Γ)) : ι → ℝ :=
  slopeProbe B (H d z) (recordBridgeMark μ S Y d U C A p F z.1) ε

noncomputable def recordSlopeTest (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (B : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (H : β → (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ) (ε K : ℝ) (d : β)
    (z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ))) : ℝ :=
  penalizedDisplacement K (H d z.1) (recordSlopeProbe μ S Y U C A p B F H ε d z.1) z.2

noncomputable def recordSlopeError [Fintype β]
    (μ : Measure (WhiteNoiseConfig (Pt 2))) (P : Measure Γ) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (B : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (H : β → (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ) : ℝ :=
  ∑ d, ∫ z, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) z.1 *
    slopeError B (H d z) (recordBridgeMark μ S Y d U C A p F z.1) ∂(μ.prod P)

noncomputable def recordSlopeAction (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (B : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (H : β → (WhiteNoiseConfig (Pt 2) × Γ) → (ι → ℝ) → ℝ) (ε K : ℝ)
    (z : (WhiteNoiseConfig (Pt 2) × ((ι → ℝ) × Γ))) : ℝ :=
  recordSlopeTest μ S Y U C A p B F H ε K (Y z.1) (liftedState U C A p z,liftedInnovation U C A p z) -
    ∑ i, F z.1 i * recordSlopeProbe μ S Y U C A p B F H ε (Y z.1) (liftedState U C A p z) i

theorem regional_recordSlopeProbe (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hh : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (H d)))
    (d : β) :
    Measurable[(regionInfo S).prod mΓ] (recordSlopeProbe μ S Y U C A p B F H ε d) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  have he : Measurable[(regionInfo S).prod mΓ] (fun z : (WhiteNoiseConfig (Pt 2) × Γ) =>
      recordBridgeMark μ S Y d U C A p F z.1) := (regional_recordBridgeMark hC).comp measurable_fst
  exact measurable_slopeProbe (hh d) he B ε

theorem regional_recordSlopeTest (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hh : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (H d)))
    (d : β) :
    Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (recordSlopeTest μ S Y U C A p B F H ε K d) := by
  have hr : Measurable[(regionInfo S).prod mΓ] (recordSlopeProbe μ S Y U C A p B F H ε d) :=
    regional_recordSlopeProbe hC hh d
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  exact measurable_penalizedDisplacement (hh d) hr K

end FPP3
