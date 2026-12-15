module

public import FPP3.Braids.LagWinner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrating over all relative delays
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
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


theorem lagGain_joint [SFinite P] (hu : Measurable U) (hv : Measurable V) (hd : Integrable D₀ P) (M : ℝ) :
    Integrable (Function.uncurry (lagGain U V D₀)) ((volume.restrict (Icc (-M) M)).prod P) := by
  let S := {z : ℝ × Ω | z.1 < U z.2 - V z.2}
  have hm : MeasurableSet S :=
    measurableSet_lt measurable_fst ((hu.comp measurable_snd).sub (hv.comp measurable_snd))
  have he : Function.uncurry (lagGain U V D₀) = S.indicator (fun z => D₀ z.2) := by
    funext z
    simp only [Function.uncurry,lagGain,indicator,S,mem_ofPred_eq]
  rw [he]
  exact (hd.comp_snd _).indicator hm

omit [MeasurableSpace Ω] in
theorem lagGain_length (x : Ω) (hd : |U x - V x| ≤ M) :
    (∫ c in Icc (-M) M, lagGain U V D₀ c x) = (U x - V x + M) * D₀ x := by
  obtain ⟨hl,hr⟩ := abs_le.mp hd
  have he : (fun c => lagGain U V D₀ c x) =
      (Iio (U x - V x)).indicator (fun _ => D₀ x) := by
    funext c
    simp only [lagGain,indicator,mem_Iio]
  have hi : Icc (-M) M ∩ Iio (U x - V x) = Ico (-M) (U x - V x) := by
    ext c
    exact ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,h.2.le.trans hr⟩,h.2⟩⟩
  rw [he,setIntegral_indicator measurableSet_Iio,hi,setIntegral_const,
    Real.volume_real_Ico_of_le hl,smul_eq_mul,sub_neg_eq_add]

theorem lagGain_integral [IsProbabilityMeasure P] (hu : Measurable U) (hv : Measurable V)
    (hd : Integrable D₀ P) (hh : ∀ᵐ x ∂P, |U x-V x| ≤ M) :
    (∫ c in Icc (-M) M, ∫ x, lagGain U V D₀ c x ∂P) =
      ∫ x, (U x-V x+M) * D₀ x ∂P := by
  rw [integral_integral_swap (lagGain_joint hu hv hd M)]
  exact integral_congr_ae (hh.mono fun x hx => lagGain_length x hx)

theorem signedLag_joint (hu : Measurable U) (hv : Measurable V) (hj : Measurable J)
    (hd : Measurable D₀) : Measurable (Function.uncurry (signedLag U V J D₀)) := by
  have hm : MeasurableSet {z : ℝ × Ω | z.1 < U z.2 - V z.2} :=
    measurableSet_lt measurable_fst ((hu.comp measurable_snd).sub (hv.comp measurable_snd))
  exact Measurable.ite hm (hd.comp measurable_snd) (hj.comp measurable_snd).neg

omit [MeasurableSpace Ω] in
theorem signedLag_abs (U V J D₀ : Ω → ℝ) (c : ℝ) (x : Ω) :
    |signedLag U V J D₀ c x| ≤ |J x| + |D₀ x| := by
  unfold signedLag
  split
  · exact le_add_of_nonneg_left (abs_nonneg _)
  rw [abs_neg]
  exact le_add_of_nonneg_right (abs_nonneg _)

end FPP3
