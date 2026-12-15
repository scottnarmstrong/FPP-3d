module

public import FPP3.Braids.ShellRadius
public import FPP3.Braids.ShellInterval
public import FPP3.Braids.SiteCoordinates
public import FPP3.Braids.NestedSchedule
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A quarter-unit interval inside every normalized incoming shell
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


def incomingStart (r : ℚ) (k : ℕ) : ℚ :=
  if 3*r ≤ 2*dyadicRat k then -3/2 else -1

def incomingEnd (r : ℚ) (k : ℕ) : ℚ := incomingStart r k + 1/4

theorem incoming_range (r : ℚ) (k : ℕ) :
    -3/2 ≤ incomingStart r k ∧ incomingStart r k ≤ -1 ∧
    incomingStart r k < incomingEnd r k ∧ incomingEnd r k ≤ -3/4 := by
  unfold incomingEnd incomingStart
  split <;> norm_num

theorem incoming_shell (hk : (r:ℝ) ∈ Ioc (dyadicSize (k+1)) (dyadicSize k)) (t : ℚ) :
    shellStart t true k ≤ worldTime r t (incomingStart r k) ∧
    worldTime r t (incomingEnd r k) ≤ shellStop t true k := by
  have hp : 0 < r := by exact_mod_cast (dyadicSize_pos _).trans hk.1
  have hu : r ≤ dyadicRat k := by
    have hh := hk.2
    rw [← dyadicRat_cast] at hh
    exact_mod_cast hh
  have hl : dyadicRat (k+1) < r := by
    have hh := hk.1
    rw [← dyadicRat_cast] at hh
    exact_mod_cast hh
  rw [dyadicRat_half] at hl
  obtain ⟨hs,he,_⟩ := shellInterval_bounds t k
  rw [hs,he,dyadicRat_half]
  unfold worldTime incomingEnd incomingStart
  split <;> constructor <;> linarith

theorem incoming_step_duration (hr : 0 < r) (t : ℚ) (k : ℕ)
    (hN : 0 < N) (n : ℕ) :
    let τ := uniformTimes (incomingStart r k) (incomingEnd r k) N
    BandDuration r (worldTime r t (τ n)) (worldTime r t (τ (n+1)))
      (1/4/(N:ℝ)) := by
  let τ := uniformTimes (incomingStart r k) (incomingEnd r k) N
  have hd : τ (n+1)-τ n = 1/4/(N:ℚ) := by
    unfold τ
    rw [uniformTimes_step,incomingEnd,add_sub_cancel_left]
  have he : (worldTime r t (τ (n+1)):ℝ) - (worldTime r t (τ n):ℝ) =
      1/4/(N:ℝ)*(r:ℝ) := by
    simp only [worldTime,Rat.cast_add,Rat.cast_mul,add_sub_add_right_eq_sub,
      ← mul_sub,← Rat.cast_sub,hd,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat,Rat.cast_natCast]
    ring
  have hn : (1:ℝ) ≤ N := by exact_mod_cast hN
  have hh : (1:ℝ)/4/(N:ℝ) ≤ 1 :=
    (div_le_one (by positivity)).mpr (by linarith)
  exact ⟨he.ge,he.trans_le (mul_le_of_le_one_left (by exact_mod_cast hr.le) hh)⟩

end FPP3
