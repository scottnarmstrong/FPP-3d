module

public import FPP3.Prism.SlopeAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed slope test under the law of the selected record
-/

public section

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

theorem recordSlopeAction_pairing [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hh : ∀ d, Measurable[((regionInfo S).prod mΓ).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (H d)))
    (hH : ∀ d z, DisplacementProfile E K m O (windowSchedule C t n j k m) (H d z))
    (hB : ∀ i ∈ B, i ∉ O) (hW : ∀ x, (∑ i ∈ B, F x i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε)
    (hf : Measurable F) (hF : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) :
    (∫ z, recordSlopeAction μ S Y U C A p B F H ε K z ∂(μ.prod ((normalVector ι).prod P))) =
      ∑ d, ((∫ z, terminalLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) z.1.1 z.2 * recordSlopeTest μ S Y U C A p B F H ε K d z ∂((μ.prod P).prod (normalVector ι))) - (∑ i, ∫ z, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) z.1 * recordBridgeMark μ S Y d U C A p F z.1 i * recordSlopeProbe μ S Y U C A p B F H ε d z i ∂(μ.prod P))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have ht := recordSlopeTest_integrable (μ := μ) (P := P) hC hh hy hH hB hW hc
  have hi (i : ι) (_ : i ∈ Finset.univ) :=
    recordSlopeProbe_integrable (μ := μ) (P := P) hC hh hy hH hB hW hc hf hF i
  have ha := selected_lifted_integral hμ hU hp hp' hC hy
    (regional_recordSlopeTest (Y := Y) (μ := μ) (F := F) (B := B) (ε := ε) (K := K) hC hh)
    (fun d => ⟨_,recordSlopeTest_bound hH hB hW hc d⟩) P
  have hb (i : ι) := selected_bridge_pairing hμ hU hp hp' hC hy hf hF i
    (G := fun d z => recordSlopeProbe μ S Y U C A p B F H ε d z i)
    (fun d => (measurable_pi_apply i).comp
      (regional_recordSlopeProbe (μ := μ) (F := F) (B := B) (ε := ε) hC hh d))
    (fun d => ⟨1,fun z => recordSlopeProbe_component hH hB hW hc d z i⟩) P
  unfold recordSlopeAction
  rw [integral_sub ht (integrable_finsetSum _ hi),integral_finsetSum _ hi,ha,
    Finset.sum_sub_distrib]
  simp_rw [hb]
  rw [Finset.sum_comm (s := Finset.univ (α := ι))]

end FPP3
