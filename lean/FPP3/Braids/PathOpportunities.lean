module

public import FPP3.Braids.ReadyTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous opportunities on a positive fraction of the blocks of every path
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}

def PathOpportunity (τ : ℕ → ℚ) (m : ℕ) (B : ℝ)
    (w : RationalTrajectory) (V : RationalField × RationalField) (j : Fin N) : Prop :=
  ∃ p : BraidSpace, (∀ t ∈ Icc (τ j.val) (τ (j.val+1)), ‖w t-p‖ ≤ B) ∧
    NodeOpportunity (τ (j.val+1)-τ j.val) m B (pairTranslate (τ j.val) p V)

def AllOpportunities (τ : ℕ → ℚ) (N m : ℕ) (H B : ℝ)
    (V : RationalField × RationalField) : Prop :=
  ∀ w : RationalTrajectory, ‖w (τ 0)‖ ≤ H →
    ActionLe V.1 w (Icc (τ 0) (τ N)) (τ 0) (τ N) N →
      ManySteps (N := N) (1/2) (PathOpportunity τ m B w V)

def RegularCenters (τ : ℕ → ℚ) (N : ℕ) (V : RationalField × RationalField) : Prop :=
  ∀ (j : Fin N) (k : BraidLabel),
    RegularField (pairTranslate (τ j.val) (labelPosition 1 k) V).1 ∧
    RegularField (pairTranslate (τ j.val) (labelPosition 1 k) V).2

theorem regular_centers (hν : ScaledModel ν ρ) (τ : ℕ → ℚ) (N : ℕ) :
    ∀ᵐ V ∂fieldPairLaw ν, RegularCenters τ N V :=
  ae_all_iff.mpr fun j => ae_all_iff.mpr fun k =>
    (pairTranslate_preserving hν.2.1 (τ j.val) (labelPosition 1 k)).quasiMeasurePreserving.ae
      (ae_field_pair hν)

def AllExchangeTests (τ : ℕ → ℚ) (N m : ℕ) (K B R H M : ℝ)
    (p : BraidSpace) (V : RationalField × RationalField) : Prop :=
  ∀ k₀, (∃ x, ‖x‖ ≤ H ∧ x ∈ labelCube 1 k₀) →
    PathTests (pairRows τ N) (exchangeFailure τ m K B R p) Prod.fst τ k₀ M (1/8) V

theorem allOpportunities_of_tests (hm : 0 < m) (hK : 0 ≤ K) (hn : 2*K*(5+6*B)+1 ≤ (m:ℝ))
    (hτ : LargeBlocks τ N) (hV : RegularCenters τ N V)
    (hg : GoodStarts τ N H B R₀ (1/4) V.1)
    (ht : AllExchangeTests τ N m K B R H M p V) :
    AllOpportunities τ N m H B V := by
  intro w hw ha
  obtain ⟨k,hk⟩ := labelCube_cover zero_lt_one (w (τ 0))
  obtain ⟨ℓ,hℓ⟩ := path_labels hk N
  obtain ⟨c,hc,_⟩ := block_actions hτ.1 ha le_rfl
  have hh := (hg k ⟨_,hw,hk⟩ w ℓ hℓ c hc).and (ht k ⟨_,hw,hk⟩ w ℓ hℓ c hc)
  rw [show (1:ℝ)/4+(1/8+1/8) = 1/2 by norm_num] at hh
  refine hh.mono ?_
  intro j hj
  let k' := nodeLabel k ℓ j.val
  have he : V ∉ pairRows τ N j ⁻¹' exchangeFailure τ m K B R p j k' := hj.2.2
  rw [exchangeFailure_restrict hm hτ] at he
  refine ⟨labelPosition 1 k',?_,readyBlock_gain hm hn hK (hτ.2 _ j.isLt).1
    (hV j k').1 (hV j k').2 (of_not_not he)⟩
  intro t hh
  rw [← dist_eq_norm]
  exact hj.1.2 t hh

end FPP3
