module

public import FPP3.Braids.BlockOffers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A linear gain by exchanges in the units of any short record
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

theorem exchange_by_blocks (hν : ScaledModel ν ρ) (hτ : ShortBlocks τ N)
    (hg : (ν : Measure RationalField).real {X | ¬ GoodStarts τ N 0 R₀ B (1/2) X} ≤ δ)
    (h : CheapOffers ν B p₁ R) (hp : 0 ≤ p₁)
    (hH : H+R ≤ R₁) (hr : 0 ≤ R) (hD : C ≤ N) (hd : C-p₁*N/8 < D) :
    (fieldPairLaw ν).real (someExchange τ N (closedBall 0 R₁) {(0,0)} D)ᶜ ≤
      exp (-(p₁*N/8)) + (δ +
        (ν : Measure RationalField).real (ballCrossing (τ 0) (τ N) H C)ᶜ) := by
  refine (someExchange_bound hν.2.2.2.1 hτ.1 (isCompact_closedBall _ _) isClosed_singleton
    hp zero_le_one _ _).trans (add_le_add le_rfl ?_)
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans
    ((measureReal_union_le _ _).trans (add_le_add hg le_rfl))
  filter_upwards [hν.1] with X hX
  intro hn
  by_cases hh : GoodStarts τ N 0 R₀ B (1/2) X
  · exact Or.inr fun hx => hn (routeOffer_of_blocks hX.2.1 hτ hh h hH hr hD hd hx)
  exact Or.inl hh

theorem uniform_record_exchange (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ p R : ℝ, 0 < p ∧ 0 ≤ R ∧
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → ∀ (τ : ℕ → ℚ) (N : ℕ), ShortBlocks τ N →
      ∀ H R₁ C D : ℝ, H+R ≤ R₁ → C ≤ N → C-p*N/8 < D →
        (fieldPairLaw (scaleLaw ν ρ i)).real
          (someExchange τ N (closedBall 0 R₁) {(0,0)} D)ᶜ ≤
          exp (-(p*N/8)) + (18*exp (-(N:ℝ)) +
            (scaleLaw ν ρ i : Measure RationalField).real (ballCrossing (τ 0) (τ N) H C)ᶜ) := by
  obtain ⟨R₀,B,_,_,hg⟩ := uniform_good_starts hρ (by linarith : ρ ≤ 1)
    (by norm_num : (0:ℝ) < 1/2)
  obtain ⟨p,R,hp,hr',hh⟩ := record_improvement hρ hr B
  refine ⟨p,R,hp,hr',?_⟩
  intro ν hν i hi τ N hτ H R₁ C D hH hD hd
  have hm := scale_model_step hν hr hi.1
  have hc : (scaleLaw ν ρ i : Measure RationalField).real
      {X | ¬ GoodStarts τ N 0 R₀ B (1/2) X} ≤ 18*exp (-(N:ℝ)) := by
    refine (hg _ hm τ N hτ.timed 0).trans_eq ?_
    rw [Nat.ceil_zero,Nat.cast_zero]
    ring
  exact exchange_by_blocks hm hτ hc (hh ν hν i hi) hp.le hH hr' hD hd

end FPP3
