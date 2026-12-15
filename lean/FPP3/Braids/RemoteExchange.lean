module

public import FPP3.Braids.ExchangeSchedule
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Forcing any prescribed discount in a ball of fixed radius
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

theorem exchange_budget (hp : 0 < p₁) (hQ : 0 < Q)
    (hK : 8*(C-D)/p₁ < (N:ℝ)*Q) : C/Q - p₁*N/8 < D/Q := by
  rw [sub_lt_comm,← sub_div,div_lt_iff₀ hQ]
  linarith only [(div_lt_iff₀ hp).mp hK]

theorem remote_exchange (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hδ : 0 < δ) :
    ∃ B : ℝ, 0 < B ∧ ∀ D J : ℝ, ∃ M : ℕ,
      ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∃ N : ℕ, 0 < N ∧ N ≤ M ∧ J ≤ N ∧ ∀ (o : ℚ) (p : BraidSpace),
        (fieldPairLaw ν).real (someExchange (uniformTimes o (o+1) N) N
          (closedBall p B) {(p,p)} D)ᶜ ≤ δ := by
  obtain ⟨B,C,hB,_,hh⟩ := unit_crossing_failure hρ (by linarith) (half_pos hδ)
  obtain ⟨p,R,hp,_,he⟩ := uniform_record_exchange (half_pos hρ) (by linarith : ρ/2 ≤ 1/3)
  obtain ⟨K,hK,hl⟩ := exchange_loss_cutoff hp (half_pos hδ)
  refine ⟨B+1,by positivity,?_⟩
  intro D J
  let A := max (max K J) (max C (8*(C-D)/p+1))
  have hk : K ≤ A := (le_max_left _ _).trans (le_max_left _ _)
  have hj : J ≤ A := (le_max_right _ _).trans (le_max_left _ _)
  obtain ⟨M,hm⟩ := exchange_schedule hρ hr (hK.trans_le hk) R
  refine ⟨M,?_⟩
  intro ν hν
  obtain ⟨N,u,hu,W,Q,hN,hM,hW,hQ,hU,hw,hq,hn,ht,hs⟩ := hm ν hν
  refine ⟨N,hN,hM,hj.trans hn,?_⟩
  intro o x
  have hc : C/Q ≤ N := (div_le_iff₀ hQ).mpr
    ((le_max_left _ _).trans ((le_max_right _ _).trans hq))
  have hd : C/Q - p*N/8 < D/Q := exchange_budget hp hQ
    ((lt_add_one _).trans_le ((le_max_right _ _).trans ((le_max_right _ _).trans hq)))
  have hb : B/W+R ≤ (B+1)/W := by
    rw [add_div]
    exact add_le_add le_rfl ((le_div_iff₀ hW).mpr ((mul_comm _ _).trans_le hw))
  have hg := hν.scaled hr
  refine (exchange_baseline (p₁ := p) hg hu hW hQ hU hN o x B C D (B+1) ?_).trans ?_
  · obtain ⟨μ,i,hμ,hi,h'⟩ := hs
    have hu' := he μ hμ i hi _ _ ht _ _ _ _ hb hc hd
    rw [uniformTimes_zero,uniformTimes_end _ _ hN,← h'] at hu'
    exact hu'
  rw [← add_assoc]
  exact (add_le_add (hl _ (hk.trans hn)) (hh _ hg)).trans_eq (add_halves _)

end FPP3
