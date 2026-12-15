module

public import FPP3.Braids.ConditionalAlarm
public import FPP3.Braids.MatchingLaw
public import FPP3.Braids.EligibleMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Availability of the own-shell test for every candidate band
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


def RenewalAvailable (ν : ProbabilityMeasure RationalField) (C Z D₄ p₀ : ℝ)
    (N : ℕ) (t : ℚ) (z : BraidSpace) (r₀ : ℕ → ℚ) (k : ℕ) (X : RationalField) :=
  ∀ i : Fin N, (incomingKernel ν (r₀ k) t z k N D₄ i X).real
    (ownShell ν C Z t z k)ᶜ ≤ p₀/2

theorem ShellLaw.available (h : ShellLaw ν (1/5) C) (hν : MomentLimit ν)
    (hp : 0 < p₀) (hZ : 0 ≤ Z)
    (he : (N:ℝ)*(5000*exp (-Z)/(p₀/2)) ≤ ξ)
    (N₀ : ℕ → ℚ) (S : Finset ℕ) (t : ℚ) (z : BraidSpace) (D₄ : ℝ) :
    RareShell ν t ξ S (RenewalAvailable ν C Z D₄ p₀ N t z N₀) := by
  intro k _
  let a := fun i => incomingFace (N₀ k) t k N i
  have hh (i : Fin N) := conditional_alarm hν (shell_interval_strict t true k)
    (ball z (D₄*localWidth ν (N₀ k)))ᶜ (a i.val) (a (i.val+1))
    (by positivity : 0 < p₀/2) (ownShell_band ν C Z t z k).compl
  choose A hA hB hG using hh
  refine ⟨⋃ i, A i,MeasurableSet.iUnion hA,?_,?_⟩
  · refine (finite_failure_union Subset.rfl hB).trans ?_
    rw [Fintype.card_fin]
    exact (mul_le_mul_of_nonneg_left (div_le_div_of_nonneg_right
      (h.own hZ t z k) (by positivity)) (by positivity)).trans he
  filter_upwards [ae_all_iff.mpr hG] with X hx
  exact fun hX i => hx i (fun hi => hX (mem_iUnion.mpr ⟨i,hi⟩))

theorem renewal_threshold (N : ℕ) (p₀ : ℝ) (hξ : 0 < ξ) :
    ∀ᶠ Z : ℝ in atTop, (N:ℝ)*(5000*exp (-Z)/(p₀/2)) ≤ ξ := by
  have hh := ((Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot).const_mul
    (5000:ℝ)).div_const (p₀/2)
  have he : Tendsto (fun Z : ℝ => (N:ℝ)*(5000*exp (-Z)/(p₀/2))) atTop (𝓝 0) := by
    simpa only [Function.comp_apply,mul_zero,zero_div] using hh.const_mul (N:ℝ)
  exact (he.eventually (gt_mem_nhds hξ)).mono fun _ h => le_of_lt h

end FPP3
