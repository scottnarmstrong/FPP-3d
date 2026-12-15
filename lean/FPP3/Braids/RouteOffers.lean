module

public import FPP3.Braids.TrialSuccess
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Turning a single route into a family of cheaper exchanges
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

def routeOffer (ν : ProbabilityMeasure RationalField) (τ : ℕ → ℚ) (N : ℕ)
    (E : Set BraidSpace) (L : Set BraidPair) (D p r : ℝ) (X : RationalField) : Prop :=
  ∃ (w : ℕ → BraidSpace) (c : Fin N → ℝ) (S : Finset (Fin N)),
    (∀ j, w j ∈ E) ∧ (w 0,w N) ∈ L ∧ (∑ i, c i) - p*N/8*r < D ∧
    (∀ i, X ∈ confinedCrossing E (τ i.val) (τ (i.val+1)) (w i.val) (w (i.val+1)) (c i)) ∧
    (N:ℝ)/2 ≤ S.card ∧ ∀ i ∈ S, p ≤ (ν : Measure RationalField).real
      (confinedCrossing E (τ i.val) (τ (i.val+1)) (w i.val) (w (i.val+1)) (c i-r))

theorem exchange_success (hw : ∀ j, w₀ j ∈ E) (hl : (w₀ 0,w₀ N) ∈ L)
    (hc : (∑ i, D₀ i) - p₁*N/8*r < D)
    (hx : ∀ i, X ∈ confinedCrossing E (τ i.val) (τ (i.val+1))
      (w₀ i.val) (w₀ (i.val+1)) (D₀ i))
    (hr : 0 ≤ r) (hs : p₁*N/8 ≤ (S.card:ℝ))
    (hy : ∀ i ∈ S, Y ∈ confinedCrossing E (τ i.val) (τ (i.val+1))
      (w₀ i.val) (w₀ (i.val+1)) (D₀ i-r)) :
    (X,Y) ∈ someExchange τ N E L D := by
  let d (i : Fin N) := D₀ i - if i ∈ S then r else 0
  refine mem_iUnion.mpr ⟨S,w₀,d,hw,hl,?_,?_⟩
  · unfold d
    rw [Finset.sum_sub_distrib,sum_on_set]
    exact lt_of_le_of_lt (sub_le_sub_left (mul_le_mul_of_nonneg_right hs hr) _) hc
  intro i
  by_cases hi : i ∈ S
  · simpa only [exchangeFields,d,ite_eq_left hi] using hy i hi
  simpa only [exchangeFields,d,ite_eq_right hi,sub_zero] using hx i

theorem routeOffer_section (hν : RationalIndependent ν) (hτ : StrictMono τ)
    (hE : IsClosed E) (hp : 0 ≤ p₁) (hr : 0 ≤ r)
    (h : routeOffer ν τ N E L D p₁ r X) :
    (ν : Measure RationalField).real {Y | (X,Y) ∉ someExchange τ N E L D} ≤
      exp (-(p₁*N/8)) := by
  obtain ⟨w,c,S,hw,hl,hc,hx,hS,hh⟩ := h
  let A (i : Fin N) := confinedCrossing E (τ i.val) (τ (i.val+1))
    (w i.val) (w (i.val+1)) (c i-r)
  let Z (i : Fin N) := restrictRational (τ i.val) (τ (i.val+1))
  have hi : iIndepFun Z (ν : Measure RationalField) := hν (Fin N)
    (fun j => (τ j.val:ℝ)) (fun j => (τ (j.val+1):ℝ)) (row_intervals_disjoint hτ N)
  have he (i : Fin N) : Z i ⁻¹' A i = A i := by
    ext Y
    exact confinedCrossing_restrict le_rfl le_rfl
  have ha (i : Fin N) : MeasurableSet (A i) :=
    spatialActionInfo_le E _ (confinedCrossing_spatial hE (hτ (Nat.lt_succ_self _)) _ _ _)
  have ht := trialSuccess_bound (fun _ => (restrictRational_continuous _ _).measurable)
    hi ha hS hp (fun i hi => (hh i hi).trans_eq (by rw [he]))
  refine (measureReal_mono ?_).trans ht
  rintro Y hy ⟨T,_,ht,hY⟩
  exact hy (exchange_success hw hl hc hx hr ht fun i hi =>
    (show Y ∈ A i from (he i ▸ (show Y ∈ Z i ⁻¹' A i from hY i hi))))

end FPP3
