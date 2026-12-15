module

public import FPP3.Braids.ThinConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local and remote comparisons of the prices along the subdivision nodes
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

noncomputable def nodePrice (τ : ℕ → ℚ) (F : Fin N → RationalField)
    (w : ℕ → BraidSpace) : ℝ :=
  ∑ i : Fin N, rationalCost (F i) (τ i.val) (τ (i.val+1)) (w i.val) (w (i.val+1))

theorem rowRoute_nodes (hτ : StrictMono τ) (h : rowRoute τ E L D F) :
    ∃ w : ℕ → BraidSpace, (w 0,w N) ∈ L ∧ nodePrice τ F w < D := by
  obtain ⟨w,c,_,hl,hc,he⟩ := h
  exact ⟨w,hl,lt_of_le_of_lt (Finset.sum_le_sum fun i _ =>
    confinedCrossing_price (hτ (Nat.lt_succ_self _)) (he i)) hc⟩

theorem nodePrice_local (hτ : StrictMono τ) (hK : 0 ≤ K)
    (hF : ∀ i, RegularField (F i))
    (h : ∀ i : Fin N, LinearEnvelope (F i) (τ i.val) (τ (i.val+1)) K)
    (hs : ∀ j < N, 2*((τ (j+1):ℝ)-τ j)*K*(5+6*B) < 1)
    (hn : ¬ rowRoute τ (closedBall 0 (B+1)) univ D F)
    (hw : ∀ j ≤ N, ‖w₀ j‖ ≤ B) :
    D ≤ nodePrice τ F w₀ := by
  by_contra! hh
  let v (j : ℕ) := w₀ (min j N)
  have he (j : ℕ) (hj : j ≤ N) : v j = w₀ j := by simp [v,hj]
  refine hn ⟨v,fun i => rationalCost (F i) (τ i.val) (τ (i.val+1))
    (w₀ i.val) (w₀ (i.val+1)),?_,mem_univ _,hh,?_⟩
  · intro j
    rw [mem_closedBall,dist_zero_right]
    exact (hw _ (min_le_right j N)).trans (le_add_of_nonneg_right zero_le_one)
  intro i
  rw [he _ i.isLt.le,he _ i.isLt]
  exact short_confined_price (hF i) (hτ (Nat.lt_succ_self _))
    (h i) hK (hs _ i.isLt) (hw _ i.isLt.le) (hw _ i.isLt)

theorem thin_uniform (hN : 0 < N) (hm : 2*K*(5+6*B)+1 ≤ (N:ℝ)) (j : ℕ) :
    2*((uniformTimes 1 2 N (j+1):ℝ)-uniformTimes 1 2 N j)*K*(5+6*B) < 1 := by
  rw [uniformTimes_real_step]
  push_cast
  have he : (0:ℝ) < N := by exact_mod_cast hN
  field_simp
  linarith only [hm]

theorem uniform_local_price (hN : 0 < N) (hm : 2*K*(5+6*B)+1 ≤ (N:ℝ))
    (hK : 0 ≤ K) (hF : ∀ i, RegularField (F i)) (h : ∀ i, LinearEnvelope (F i) 1 2 K)
    (hn : ¬ rowRoute (uniformTimes 1 2 N) (closedBall 0 (B+1)) univ D F)
    (hw : ∀ j ≤ N, ‖w₀ j‖ ≤ B) :
    D ≤ nodePrice (uniformTimes 1 2 N) F w₀ := by
  have ht := uniformTimes_strict (by norm_num : (1:ℚ)<2) hN
  refine nodePrice_local ht hK hF (fun i => (h i).restrict ?_ ?_)
    (fun j _ => thin_uniform hN hm j) hn hw
  · exact (uniformTimes_mem (by norm_num : (1:ℚ)<2) hN i.isLt.le).1
  exact (uniformTimes_mem (by norm_num : (1:ℚ)<2) hN (show i.val+1 ≤ N from i.isLt)).2

end FPP3
