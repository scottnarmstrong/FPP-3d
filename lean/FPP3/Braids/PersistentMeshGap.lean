module

public import FPP3.Braids.InitialControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed obstruction is independent of the selected optimizer
-/

@[expose] public section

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


def MeshGap (ν : ProbabilityMeasure RationalField) (e₀ : BraidSpace) (s t ε : ℝ)
    (ℓ : ℝ) (N : ℕ) : Prop :=
  1 ≤ ℓ ∧ 0 < N ∧ ∃ r ∈ Ioo s t, ∀ P₀, Optimum ν ℓ (r • e₀) P₀ →
    ε < ∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ (r • e₀) e₀ P₀

theorem Optimum.moment_version (hw : Optimum ν ℓ (r • e₀) P₀)
    {P₁ : RationalField → RationalTrajectory} (hw' : Optimum ν ℓ (r • e₀) P₁)
    (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1)
    (hN : 0 < N) (hm : 0 < m) :
    ∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ (r • e₀) e₀ P₀ =
      ∑ j ∈ Finset.range (m+1), hatMoment ν m j ℓ (r • e₀) e₀ P₁ :=
  neg_injective ((hw.derivative_sum hν hℓ he hN).unique (hw'.derivative_sum hν hℓ he hm))

theorem MeshGap.witness (h : MeshGap ν e₀ s t ε ℓ N) (hν : InterpolatedLimit ν) :
    ∃ r ∈ Ioo s t, ∃ P₀, Optimum ν ℓ (r • e₀) P₀ ∧
      ε < ∑ j ∈ Finset.range (N+1), hatMoment ν N j ℓ (r • e₀) e₀ P₀ := by
  obtain ⟨hl,_,r,hr,hh⟩ := h
  obtain ⟨P₀,hm,hw⟩ := free_optimizer_measurable hν hl (r • e₀)
  exact ⟨r,hr,P₀,⟨hm,hw⟩,hh P₀ ⟨hm,hw⟩⟩

theorem persistent_mesh_gap (hν : InterpolatedLimit ν) (he : ‖e₀‖ = 1) :
    ∃ s t ε : ℝ, 0 < s ∧ s < t ∧ 0 < ε ∧ ∀ᶠ ℓ : ℝ in atTop,
      ∀ N : ℕ, 0 < N → MeshGap ν e₀ s t ε ℓ N := by
  obtain ⟨s,t,ε,hs,hst,hε,hh⟩ := signed_mesh_gap hν he
  refine ⟨s,t,ε,hs,hst,hε,?_⟩
  filter_upwards [hh,eventually_ge_atTop (1:ℝ)] with ℓ hl hℓ
  obtain ⟨r,hr,W,hw,hd⟩ := hl
  intro N hN
  exact ⟨hℓ,hN,r,hr,fun _ hz =>
    (hd N hN).trans_eq (hw.moment_version hz hν hℓ he hN hN)⟩

end FPP3
