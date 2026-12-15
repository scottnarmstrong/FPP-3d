module

public import FPP3.Braids.RenewalBand
public import FPP3.Braids.ShellKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional budget failures are detected in the band
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}


theorem band_alarm (hν : MomentLimit ν) (hab : a < b) (E : Set BraidSpace)
    (hA : MeasurableSet[bandInfo a b] A) :
    ∃ B : Set RationalField, MeasurableSet[bandInfo a b] B ∧
      (ν : Measure RationalField).real B ≤ 10*(ν : Measure RationalField).real A ∧
      ∀ᵐ X ∂(ν : Measure RationalField), X ∉ B →
        (renewal (ν : Measure RationalField) (exteriorInfo_le a b E) X).real A ≤ 1/10 := by
  let μ := (ν : Measure RationalField)
  let κ := renewal μ (exteriorInfo_le a b E)
  have he := stationary_kernel_bound (renewal_stationary μ (exteriorInfo_le a b E))
    (bandInfo_le a b _ hA)
  have hf := (mul_meas_ge_le_integral_of_nonneg
    (ae_of_all _ fun _ => measureReal_nonneg) he.1 (1/10)).trans he.2
  obtain ⟨L,hL⟩ := exterior_renewal_band hν hab a b E
  obtain ⟨A',hA',rfl⟩ := hA
  let B' := {Y | 1/10 ≤ (L Y).real A'}
  let B := restrictRational a b ⁻¹' B'
  have hb : MeasurableSet[bandInfo a b] B :=
    ⟨B',measurableSet_le measurable_const (Kernel.measurable_coe _ hA').ennreal_toReal,rfl⟩
  let V := restrictRational a b ⁻¹' A'
  have hu : B =ᵐ[μ] {X | 1/10 ≤ (κ X).real V} := by
    filter_upwards [hL] with X hx
    change (1/10 ≤ (L (restrictRational a b X)).real A') =
      (1/10 ≤ (κ X).real (restrictRational a b ⁻¹' A'))
    rw [Measure.real,Measure.real,← hx,Measure.map_apply
      (restrictRational_continuous a b).measurable hA']
  refine ⟨B,hb,?_,?_⟩
  · rw [measureReal_congr hu]
    linarith only [hf]
  filter_upwards [hu] with X hx
  exact fun hn => le_of_not_ge (fun hh => hn (Eq.mpr hx hh))

end FPP3
