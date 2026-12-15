module

public import FPP3.Braids.CommonExchange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The translated subdivision and its price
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
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}

def middleTimes (a : ℚ) (m : ℕ) (j : ℕ) : ℚ := uniformTimes 1 2 m j + a

theorem middleTimes_zero (a : ℚ) (m : ℕ) : middleTimes a m 0 = 1+a := by
  rw [middleTimes,uniformTimes_zero]

theorem middleTimes_end (a : ℚ) (hm : 0 < m) : middleTimes a m m = 2+a := by
  rw [middleTimes,uniformTimes_end _ _ hm]

theorem middleTimes_strict (a : ℚ) (hm : 0 < m) : StrictMono (middleTimes a m) :=
  fun _ _ he => add_lt_add_left (uniformTimes_strict (by norm_num) hm he) a

theorem middleTimes_mem (hm : 0 < m) (ht : 3 ≤ b-a) (hj : j ≤ m) :
    middleTimes a m j ∈ Icc a b := by
  have he := uniformTimes_mem (by norm_num : (1:ℚ)<2) hm hj
  unfold middleTimes
  exact ⟨by linarith only [he.1],by linarith only [he.2,ht]⟩

noncomputable def stepPrice (a b : ℚ) (S : Finset (Fin m))
    (V : RationalField × RationalField) (x y : BraidSpace) (w : ℕ → BraidSpace) : ℝ :=
  rationalCost V.1 a (1+a) x (w 0) +
    nodePrice (middleTimes a m) (exchangeFields S V) w +
      rationalCost V.1 (2+a) b (w m) y

theorem translated_nodes (a : ℚ) (p : BraidSpace) (S : Finset (Fin m))
    (V : RationalField × RationalField) (v : ℕ → BraidSpace) :
    nodePrice (uniformTimes 1 2 m) (exchangeFields S (pairTranslate a p V)) v =
      nodePrice (middleTimes a m) (exchangeFields S V) (fun j => v j+p) := by
  rw [pairTranslate,exchangeFields_map,nodePrice,nodePrice]
  exact Finset.sum_congr rfl fun i _ => translated_cost _ _ _ _ _ _ _

theorem translated_stepPrice (a b : ℚ) (p : BraidSpace) (S : Finset (Fin m))
    (V : RationalField × RationalField) (x y : BraidSpace) (v : ℕ → BraidSpace) :
    blockNodePrice (b-a) S (pairTranslate a p V) (x-p) (y-p) v =
      stepPrice a b S V x y (fun j => v j+p) := by
  rw [blockNodePrice,translated_nodes,stepPrice]
  change rationalCost (translateRational a p V.1) _ _ _ _ + _ +
    rationalCost (translateRational a p V.1) _ _ _ _ = _
  rw [translated_cost,translated_cost,zero_add,sub_add_cancel,sub_add_cancel,sub_add_cancel]

noncomputable def middleNodes (w : RationalTrajectory) (a : ℚ) (m : ℕ) (j : ℕ) : BraidSpace :=
  w (middleTimes a m j)

theorem stepPrice_gain (hm : 0 < m) (hτ : LargeBlocks τ N) {i : Fin N}
    (h : GainAt τ w V i S₀) :
    ∃ z : ℕ → BraidSpace, stepPrice (τ i.val) (τ (i.val+1)) S₀ V (w (τ i.val))
      (w (τ (i.val+1))) z + 1 ≤ stepPrice (τ i.val) (τ (i.val+1)) S₀ V (w (τ i.val))
        (w (τ (i.val+1))) (middleNodes w (τ i.val) m) := by
  obtain ⟨p,B,hp,h⟩ := h
  have ht := (hτ.1 (Nat.lt_succ_self i.val)).le
  obtain ⟨z,hz⟩ := h _ _ (hp _ (left_mem_Icc.mpr ht)) (hp _ (right_mem_Icc.mpr ht))
    (fun j => middleNodes w (τ i.val) m j - p)
    (fun _ hj => hp _ (middleTimes_mem hm (hτ.2 _ i.isLt).1 hj))
  rw [translated_stepPrice,translated_stepPrice] at hz
  simp only [sub_add_cancel] at hz
  exact ⟨_,hz⟩

end FPP3
