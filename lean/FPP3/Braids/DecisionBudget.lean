module

public import FPP3.Braids.DecisionEvents
public import FPP3.Braids.IncomingRestore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regularity of the inner cylinder from the full shell test
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}
variable {k' j₀ k₀ k₁ k₂ : ℕ} {σ' : Bool}
variable {κ L' : Kernel RationalField RationalField} {F : RationalField → ProfilePair}
    {D'₀ B'₀ : Set RationalField} {W' T' : ℝ}
variable {P₃ P₄ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
    {o₀ : MeshSite ν (1/5) n}


def DecisionBudget (ν : ProbabilityMeasure RationalField) (C Z L : ℝ) : Prop :=
  0 ≤ C ∧ 0 ≤ Z ∧ 0 ≤ L ∧
  ∀ (k : ℕ) (r t : ℚ) (z : BraidSpace) (ℓ : ℝ), 0 < r →
    (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k) → 12*r ≤ t → t ≤ 1 →
    localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100) →
    ∀ X, RegularField X → X ∈ decisionInput ν C Z t z k → RegularScale ν X ℓ r t z L

theorem decision_budget (hν : MomentLimit ν) (hC : 0 ≤ C) (hZ : 1 ≤ Z) :
    ∃ L, DecisionBudget ν C Z L := by
  obtain ⟨K,hK,hg⟩ := gauge_ratio (by norm_num : (0:ℝ) < 1/5) (by norm_num)
  refine ⟨localFactor (shellFactor C Z K),hC,zero_le_one.trans hZ,
    localFactor_nonneg (shellFactor_nonneg hC (zero_le_one.trans hZ) (zero_le_one.trans hK)),?_⟩
  intro k r t z ℓ hr hk ht ht' hv X hx hu
  have hr' := hk.2.trans (dyadicSize_le k)
  exact ⟨hr,hr',ht,ht',hv,ShellRegular.correction hu hν (hg ν hν) hC hZ hK hr hk
    (hx.in_local hν hr hr' t z)⟩

theorem RegularScale.ordinary (h : RegularScale ν X ℓ r t z L₀)
    (hν : MomentLimit ν) (hL : 0 ≤ L₀) (hs : -2 ≤ localTime r t s)
    (he : localErrorBound L₀ 13 1 * |(localTime r t s:ℝ)|^((1:ℝ)/10) ≤ ε/16) :
    X ∈ innerOrdinary s t z (localWidth ν r) (ε*localGauge ν r) := by
  have hr := h.choose
  have hQ := localGauge_pos hν (by exact_mod_cast hr : (0:ℝ) < r) (h.past hr).1
  have ht : localTime r t t = 0 := by simp [localTime]
  have hh := h.fresh hν hL (R:=1) le_rfl hs ht.le
  rw [one_mul] at hh
  rw [innerOrdinary_iff]
  intro a b ha hab hb x y hx hy
  have h₁ := hh a b ha hab hb x (mem_closedBall.mpr hx) y (mem_closedBall.mpr hy)
  have he' : stepSpan r a b ≤ |(localTime r t s:ℝ)| := by
    have hu := (localTime_strict hr t).monotone
    have h₂ : (localTime r t b:ℝ) ≤ 0 := by exact_mod_cast (hu hb).trans ht.le
    have h₃ : (localTime r t s:ℝ) ≤ localTime r t a := by exact_mod_cast hu ha
    rw [← stepSpan_localTime (o:=t)]
    linarith only [h₂,h₃,neg_le_abs (localTime r t s:ℝ)]
  have h₄ := Real.rpow_le_rpow (stepSpan_nonneg hr hab.le) he'
    (by norm_num : (0:ℝ) ≤ 1/10)
  have h₅ := mul_le_mul_of_nonneg_left h₄
    (localErrorBound_nonneg hL (by norm_num : (0:ℝ) ≤ 13) zero_le_one)
  exact h₁.trans ((mul_le_mul_of_nonneg_right (h₅.trans he) hQ.le).trans_eq (by ring))

end FPP3
