module

public import FPP3.Braids.ProfileResponse
public import FPP3.Braids.WinnerWindows
public import FPP3.Braids.SmallWindows
public import FPP3.Braids.MeshCancellation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A Borel exceptional event for the site identities
-/

public section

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


theorem ProfilePowers.mesh_winner (h : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (ht : 0 ≤ T) :
    ∀ᶠ n in atTop,
    let ℓ := meshSteepness α (dyadicSize n)
    let d := meshEntrance ν (1/5) γ n
    let B := meshPrice ν (1/5) (2*γ+1) n
    ∀ p : BraidSpace, ‖p‖ ≤ T →
    ∀ P₃ P₄, Optimum ν ℓ 0 P₃ → Optimum ν ℓ p P₄ →
    ∀ o : MeshSite ν (1/5) n, ∃ E, MeasurableSet E ∧
      (ν : Measure RationalField).real E ≤ (dyadicSize n)^(16:ℝ) ∧
      ∀ X, X ∉ E → MeshWinner ν n ℓ p d B P₃ P₄ o X := by
  have he := (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)).eventually
    (eventually_ge_atTop T)
  filter_upwards [h.site_ready hν hα zero_lt_one zero_lt_one ht 16 (by norm_num),
    meshEntrance_small hν (by norm_num : (1:ℝ)/5 ≤ 1/3) hγ zero_lt_one,he] with n hh hd hn
  intro ℓ d B p hp P₃ P₄ h₃ h₄ o
  have hℓ : 1 ≤ ℓ :=
    meshSteepness_one (by linarith only [hα]) (dyadicSize_pos n) (dyadicSize_le n)
  have hd' : 0 < d := meshEntrance_pos hν (by norm_num) γ n
  have h₀ : ‖(0:BraidSpace)‖ ≤ ((2^n:ℕ):ℝ) := by rw [norm_zero]; positivity
  have h₁ : ‖p‖ ≤ ((2^n:ℕ):ℝ) := by simpa using hp.trans hn
  let G := {X | ¬MeshWinner ν n ℓ p d B P₃ P₄ o X}
  let μ := (ν : Measure RationalField)
  refine ⟨toMeasurable μ G,measurableSet_toMeasurable μ G,?_,fun X he' =>
    not_not.mp (fun h => he' (subset_toMeasurable μ G h))⟩
  have hu := (winnerWindow_failure (B:=B) h₃ h₄ hν.1 hℓ hp hd'.le hd o.1.isLt 1
    ((dyadicSize n)^(1:ℝ))).trans hh
  rw [measureReal_def,measure_toMeasurable]
  refine le_trans (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono ?_)) hu
  exact fun _ h h' => h ⟨h'.1,h'.2,h₀,h₁⟩

end FPP3
