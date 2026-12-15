module

public import FPP3.Braids.RecordDiscount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A confined improvement between the prescribed endpoints of any cheap block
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

theorem confined_of_endpoint_bound (hX : RegularField X) (hab : a < b)
    (ht : (b:ℝ)-a ≤ 4) (hK : 0 ≤ K) (h : LinearEnvelope (translateRational 0 x X) a b K)
    (hD : |D| ≤ B) (hs : closedBall x (confinementRadius 4 K 1 B) ⊆ E)
    (hc : rationalCost X a b x y ≤ D) :
    X ∈ confinedCrossing E a b x y D := by
  rw [rationalCost_apply _ hab] at hc
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hX.1 hab x y D).mp hc
  refine (confinedCrossing_iff hX.2.1 hab.le).mpr ⟨w,hw,hw',?_,ha⟩
  intro t hu
  exact hs (localized_block hK ht h.restrict_time ha (by rw [hw,dist_self]; norm_num) hD hu)

theorem record_improvement (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (B : ℝ) :
    ∃ p R : ℝ, 0 < p ∧ 0 ≤ R ∧
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → ∀ a b : ℚ, a < b → b-a ∈ Icc (1:ℚ) 2 →
      ∀ (x y : BraidSpace) (D : ℝ), kinetic ((b:ℝ)-a) x y ≤ B → |D| ≤ B →
      ∀ E : Set BraidSpace, closedBall x R ⊆ E →
        p ≤ (scaleLaw ν ρ i : Measure RationalField).real (confinedCrossing E a b x y (D-1)) := by
  obtain ⟨p,hp,hh⟩ := record_discount hρ hr (2*B+1)
  obtain ⟨K,hK,hl⟩ := block_envelope_tail hρ (by linarith : ρ ≤ 1) (half_pos hp)
  refine ⟨p-p/2,_,by linarith,confinementRadius_nonneg
    (by norm_num : (0:ℝ) ≤ 4) hK zero_le_one (B+1),?_⟩
  intro ν hν i hi a b hab ht x y D hxy hD E hs
  have hm := scale_model_step hν hr hi.1
  have h₀ : (b:ℝ)-a ≤ 4 := (show (b:ℝ)-a ≤ 2 by exact_mod_cast ht.2).trans (by norm_num)
  refine probability_after_exclusion ?_ (hh ν hν i hi a b hab ht x y) (hl _ hm a b h₀ x)
  filter_upwards [hm.1] with X hX
  intro hf
  refine or_iff_not_imp_right.mpr fun he =>
    confined_of_endpoint_bound hX hab h₀ hK (of_not_not he) ?_ hs ?_
  · exact (abs_sub _ _).trans (add_le_add hD (by norm_num : |(1:ℝ)| ≤ 1))
  change rationalCost X a b x y - kinetic ((b:ℝ)-a) x y ≤ -(2*B+1) at hf
  linarith only [hf,hxy,(abs_le.mp hD).1]

end FPP3
