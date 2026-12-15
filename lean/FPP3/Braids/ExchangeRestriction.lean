module

public import FPP3.Braids.UniformExchange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Time locality of the exchange test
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

theorem linear_restrict_iff (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t) :
    LinearEnvelope (restrictRational s t X) a b K ↔ LinearEnvelope X a b K := by
  unfold LinearEnvelope
  refine forall_congr' fun l => forall_congr' fun m =>
    forall_congr' fun hl => forall_congr' fun hlm => forall_congr' fun hm =>
      forall_congr' fun x => forall_congr' fun y => ?_
  have h₁ : s ≤ stepStart (rationalStep l m hlm) :=
    hs.trans (show (a:ℝ) ≤ l by exact_mod_cast hl)
  have h₂ : stepEnd (rationalStep l m hlm) ≤ t :=
    (show (m:ℝ) ≤ b by exact_mod_cast hm).trans ht
  simp only [rationalError,rationalCost_apply _ hlm,restrictRational_eq h₁ h₂]

theorem exchangeRoute_restrict (hs : s ≤ (τ 0:ℝ)) (ht : (τ N:ℝ) ≤ t)
    (hτ : StrictMono τ) (S : Finset (Fin N)) :
    Prod.map (restrictRational s t) (restrictRational s t) V ∈ exchangeRoute τ S E L D ↔
      V ∈ exchangeRoute τ S E L D := by
  unfold exchangeRoute
  simp only [mem_ofPred_eq,exchangeFields_map]
  exact rowRoute_restrict hs ht hτ

theorem bestExchange_restrict (hs : s ≤ (τ 0:ℝ)) (ht : (τ N:ℝ) ≤ t)
    (hτ : StrictMono τ) :
    Prod.map (restrictRational s t) (restrictRational s t) V ∈ bestExchange τ N E₁ E₂ L₁ L₂ D₁ D₂ ↔
      V ∈ bestExchange τ N E₁ E₂ L₁ L₂ D₁ D₂ := by
  simp only [bestExchange,mem_iUnion,mem_inter_iff,mem_compl_iff,
    exchangeRoute_restrict hs ht hτ]

theorem readyBlock_restrict (hN : 0 < N) (hb : 3 ≤ b) :
    Prod.map (restrictRational 0 b) (restrictRational 0 b) V ∈ readyBlock N K B R p b ↔
      V ∈ readyBlock N K B R p b := by
  have ht := uniformTimes_strict (by norm_num : (1:ℚ)<2) hN
  have hl : (0:ℝ) ≤ uniformTimes 1 2 N 0 := by rw [uniformTimes_zero]; norm_num
  have hr : (uniformTimes 1 2 N N:ℝ) ≤ b := by
    rw [uniformTimes_end _ _ hN]
    exact_mod_cast (show (2:ℚ) ≤ b by linarith)
  have h₀ : (0:ℝ) ≤ ((0:ℚ):ℝ) := by norm_num
  rw [readyBlock,mem_inter_iff,mem_inter_iff,bestExchange_restrict hl hr ht]
  exact and_congr_right fun _ => and_congr (linear_restrict_iff h₀ le_rfl)
    (linear_restrict_iff h₀ le_rfl)

theorem translate_restriction (a b : ℚ) (p : BraidSpace) (X : RationalField) :
    translateRational a p (restrictRational a b X) =
      restrictRational 0 ((b:ℝ)-a) (translateRational a p X) := by
  funext i
  have he : ((a:ℝ) ≤ stepStart (translateStep a i) ∧ stepEnd (translateStep a i) ≤ b) ↔
      0 ≤ stepStart i ∧ stepEnd i ≤ (b:ℝ)-a := by
    rw [translateStep_start,translateStep_end,le_sub_iff_add_le]
    simp
  by_cases hh : 0 ≤ stepStart i ∧ stepEnd i ≤ (b:ℝ)-a
  · rw [restrictRational_eq hh.1 hh.2]
    have hm := he.mpr hh
    simp only [translateRational,restrictRational_eq hm.1 hm.2]
  rw [restrictRational_zero hh]
  have hm := mt he.mp hh
  simp only [translateRational,restrictRational_zero hm]
  rfl

end FPP3
