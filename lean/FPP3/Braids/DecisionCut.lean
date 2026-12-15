module

public import FPP3.Braids.IndexDistance
public import FPP3.Braids.DecisionRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The dyadic time of the inner cut and its normalized distance to the site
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


def decisionCut (t : ℚ) (k m : ℕ) := t-dyadicRat (k+(m+1))

theorem decisionCut_lt (t : ℚ) (k m : ℕ) : decisionCut t k m < t :=
  sub_lt_self _ (dyadicRat_pos _)

theorem shellStop_decisionCut (t : ℚ) (k m : ℕ) : shellStop t true k ≤ decisionCut t k m := by
  rw [(shellInterval_bounds t k).2.1,decisionCut]
  refine sub_le_sub_left ?_ t
  apply Rat.cast_le (K:=ℝ) |>.mp
  rw [dyadicRat_cast,dyadicRat_cast]
  exact dyadicSize_antitone (by omega)

theorem decisionCut_shellStart (t : ℚ) (hk : k+(m+1) ≤ k') :
    decisionCut t k m ≤ shellStart t true k' := by
  rw [(shellInterval_bounds t k').1,decisionCut]
  refine sub_le_sub_left ?_ t
  apply Rat.cast_le (K:=ℝ) |>.mp
  rw [dyadicRat_cast,dyadicRat_cast]
  exact dyadicSize_antitone hk

theorem decisionCut_local (hr : 0 < r)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (t : ℚ) (m : ℕ) :
    |(localTime r t (decisionCut t k m):ℝ)| ≤ dyadicSize m := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  rw [localTime,decisionCut,sub_right_comm,sub_self,zero_sub,Rat.cast_div,Rat.cast_neg,
    dyadicRat_cast,abs_div,abs_of_pos hp,abs_neg,abs_of_pos (dyadicSize_pos _),div_le_iff₀ hp]
  exact bin_ratio (k:=k+(m+1)) le_rfl hk.1 le_rfl

theorem decisionCut_window (hr : 0 < r)
    (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (t : ℚ)
    (hm : dyadicSize m ≤ 1/5) :
    localTime r t (decisionCut t k m) ∈ Icc (-1/5:ℚ) 0 := by
  have hu := (abs_le.mp ((decisionCut_local hr hk t m).trans hm)).1
  rw [neg_div]
  refine ⟨?_,?_⟩
  · apply Rat.cast_le (K:=ℝ) |>.mp
    rwa [Rat.cast_neg,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat]
  rw [localTime,div_le_iff₀ hr]
  linarith only [decisionCut_lt t k m]

end FPP3
