module

public import FPP3.Braids.BandAlarm
public import FPP3.Braids.OwnShell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Monitoring the conditional failure of one shell at an arbitrary threshold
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
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}
variable {κ L' : Kernel RationalField RationalField}
    {D'₀ B'₀ : Set RationalField} {W' T' : ℝ}
variable {P₃ P₄ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
    {o₀ : MeshSite ν (1/5) n}
variable {Rel : RationalField → RationalField → Prop} {U' V' : Set RationalField}
variable {Pₐ : ℕ} {S₀' : Finset ℕ}


theorem conditional_alarm (hν : MomentLimit ν) (hab : a < b) (E : Set BraidSpace)
    (u v : ℝ) (hp : 0 < p₀)
    (hA : MeasurableSet[bandInfo a b] A) :
    ∃ B : Set RationalField, MeasurableSet[bandInfo a b] B ∧
      (ν : Measure RationalField).real B ≤ (ν : Measure RationalField).real A/p₀ ∧
      ∀ᵐ X ∂(ν : Measure RationalField), X ∉ B →
        (renewal (ν : Measure RationalField) (exteriorInfo_le u v E) X).real A ≤ p₀ := by
  let μ := (ν : Measure RationalField)
  let κ := renewal μ (exteriorInfo_le u v E)
  have he := stationary_kernel_bound (renewal_stationary μ (exteriorInfo_le u v E))
    (bandInfo_le a b _ hA)
  have hf := (mul_meas_ge_le_integral_of_nonneg
    (ae_of_all _ fun _ => measureReal_nonneg) he.1 (p₀)).trans he.2
  obtain ⟨L,hL⟩ := exterior_renewal_band hν hab u v E
  obtain ⟨A',hA',rfl⟩ := hA
  let B' := {Y | p₀ ≤ (L Y).real A'}
  let B := restrictRational a b ⁻¹' B'
  have hb : MeasurableSet[bandInfo a b] B :=
    ⟨B',measurableSet_le measurable_const (Kernel.measurable_coe _ hA').ennreal_toReal,rfl⟩
  let V := restrictRational a b ⁻¹' A'
  have hu : B =ᵐ[μ] {X | p₀ ≤ (κ X).real V} := by
    filter_upwards [hL] with X hx
    change (p₀ ≤ (L (restrictRational a b X)).real A') =
      (p₀ ≤ (κ X).real (restrictRational a b ⁻¹' A'))
    rw [Measure.real,Measure.real,← hx,Measure.map_apply
      (restrictRational_continuous a b).measurable hA']
  refine ⟨B,hb,?_,?_⟩
  · rw [measureReal_congr hu,le_div_iff₀ hp]
    linarith only [hf]
  filter_upwards [hu] with X hx
  exact fun hn => le_of_not_ge (fun hh => hn (Eq.mpr hx hh))

theorem ShellLaw.own (h : ShellLaw ν (1/5) C) (hZ : 0 ≤ Z)
    (t : ℚ) (z : BraidSpace) (k : ℕ) :
    (ν : Measure RationalField).real (ownShell ν C Z t z k)ᶜ ≤ 5000*exp (-Z) := by
  simpa only [ownShell,compl_compl,shellDistance,Nat.sub_self,zero_add,
    shellInflation,pow_zero,Real.one_rpow,mul_one] using h Z hZ t z true k k

end FPP3
