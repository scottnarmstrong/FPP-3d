module

public import FPP3.Braids.InitialHatTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A mismatch can occur only on one of three exceptional events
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem LocalPair.probability (h : LocalPair ν N j P₃) : IsProbabilityMeasure P₃ := by
  apply (Measure.isProbabilityMeasure_map_iff h.1.measurable.aemeasurable).mp
  rw [h.1.map_eq]
  infer_instance

theorem LocalPair.failure (h : LocalPair ν N j P₃) (D₀ : RationalField → Prop) :
    P₃.real {z | ¬D₀ z.1 ∨ ¬D₀ z.2.1 ∨ ¬D₀ z.2.2} ≤
      3 * (ν : Measure RationalField).real {X | ¬D₀ X} := by
  let : IsProbabilityMeasure P₃ := h.probability
  let A := {X | ¬D₀ X}
  have hh {f : FieldTriple → RationalField}
      (hf : MeasurePreserving f P₃ (ν : Measure RationalField)) :
      P₃.real (f ⁻¹' A) ≤ (ν : Measure RationalField).real A :=
    ENNReal.toReal_mono (measure_ne_top _ _) (hf.measure_preimage_le A)
  change P₃.real (Prod.fst ⁻¹' A ∪ ((fun z => z.2.1) ⁻¹' A ∪ (fun z => z.2.2) ⁻¹' A)) ≤ _
  refine (measureReal_union_le _ _).trans ((add_le_add (hh h.1)
    ((measureReal_union_le _ _).trans (add_le_add (hh h.left) (hh h.right)))).trans ?_)
  unfold A
  linarith

theorem LocalPair.mismatch (h : LocalPair ν N j P₃)
    (he : ∀ᵐ z ∂P₃, D₀ z.1 → D₀ z.2.1 → D₀ z.2.2 → L₀ z.1 = M₀ z.2) :
    P₃.real {z | L₀ z.1 ≠ M₀ z.2} ≤ 3 * (ν : Measure RationalField).real {X | ¬D₀ X} := by
  let : IsProbabilityMeasure P₃ := h.probability
  refine le_trans ?_ (h.failure D₀)
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [he] with z hz
  intro hn
  by_contra! h
  exact hn (hz h.1 h.2.1 h.2.2)

end FPP3
