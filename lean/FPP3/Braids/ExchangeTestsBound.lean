module

public import FPP3.Braids.PathOpportunities
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price of imposing the exchange test along all possible cube lists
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

theorem exchange_tests_bound (hν : ScaledModel ν ρ)
    (hM : 0 ≤ M) (hc : UniformCellBound ρ 1 4 1 1 M)
    (hm : 0 < m) (hτ : LargeBlocks τ N)
    (h : ∀ b : ℚ, b ∈ Icc (3:ℚ) 4 → (fieldPairLaw ν).real (readyBlock m K B R p b)ᶜ ≤
      exp (-testCost (listCost M) (1/8))) (H : ℝ) :
    (fieldPairLaw ν).real {V | ¬ AllExchangeTests τ N m K B R H M p V} ≤
      (2*(⌈H⌉₊:ℝ)+3)^2 * (2*exp (-(N:ℝ))) := by
  have hh := path_tests hν (measurePreserving_fst (ν := (ν : Measure RationalField)))
    hM hc hτ.timed (by norm_num : (0:ℝ) < 1/8)
    (pairRows_measurable τ N) (pairRows_independent hν.2.2.2.1 hτ.1 N)
    (exchangeFailure_measurable hm τ K B R p) (exchangeFailure_probability hm hτ hν.2.1 h)
  rw [← startingGrid_card]
  refine finite_failure_union (fun _ hx => ?_) (fun g : StartingGrid H => hh (startingLabel H g))
  by_contra hf
  apply hx
  rintro k₀ ⟨x,hx,hk⟩
  obtain ⟨g,rfl⟩ := starting_label_exists hx hk
  exact of_not_not fun h' => hf (mem_iUnion.mpr ⟨g,h'⟩)

theorem opportunity_failure (hν : ScaledModel ν ρ) (hτ : LargeBlocks τ N)
    (hM : 0 ≤ M) (hc : UniformCellBound ρ 1 4 1 1 M)
    (ht : ExchangeTest ν m B (exp (-testCost (listCost M) (1/8))))
    (hg : (ν : Measure RationalField).real {X | ¬ GoodStarts τ N H B R₀ (1/4) X} ≤
      (2*(⌈H⌉₊:ℝ)+3)^2 * (2*exp (-(N:ℝ)))) :
    (fieldPairLaw ν).real {V | ¬ AllOpportunities τ N m H B V} ≤
      (2*(⌈H⌉₊:ℝ)+3)^2 * (4*exp (-(N:ℝ))) := by
  obtain ⟨hm,K,R,p,hK,hn,hh⟩ := ht
  have hf := exchange_tests_bound hν hM hc hm hτ hh H
  have hp : MeasurePreserving Prod.fst (fieldPairLaw ν) (ν : Measure RationalField) :=
    measurePreserving_fst
  have h₀ : (fieldPairLaw ν).real {V | ¬ GoodStarts τ N H B R₀ (1/4) V.1} ≤
      (2*(⌈H⌉₊:ℝ)+3)^2 * (2*exp (-(N:ℝ))) :=
    (ENNReal.toReal_mono (measure_ne_top _ _) (hp.measure_preimage_le _)).trans hg
  have he := failure_pair h₀ hf
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans
    (he.trans_eq (by ring))
  filter_upwards [regular_centers hν τ N] with V hV
  exact fun hv hh => hv (allOpportunities_of_tests hm hK hn hτ hV hh.1 hh.2)

end FPP3
