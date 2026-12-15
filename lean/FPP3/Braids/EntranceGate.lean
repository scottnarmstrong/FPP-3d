module

public import FPP3.Braids.ExteriorProfiles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact entrance sets tested on a fixed dense sequence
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


def entranceGate (g₀ : BraidSpace → ℝ) (c₀ R d₀ : ℝ) : Set BraidSpace :=
  {x | ‖x‖ ≤ R ∧ ∀ n : ℕ, g₀ (denseSeq BraidSpace n) ≤ c₀ ∨
    d₀/2 ≤ dist (denseSeq BraidSpace n) x}

theorem entranceGate_closed (g₀ : BraidSpace → ℝ) (c₀ R d₀ : ℝ) :
    IsClosed (entranceGate g₀ c₀ R d₀) := by
  refine (isClosed_le continuous_norm continuous_const).inter
    (closed_all fun n => ?_)
  change IsClosed ({_x : BraidSpace | g₀ (denseSeq BraidSpace n) ≤ c₀} ∪
    {x | d₀/2 ≤ dist (denseSeq BraidSpace n) x})
  exact (isClosed_le continuous_const continuous_const).union
    (isClosed_le continuous_const (continuous_const.dist (continuous_id : Continuous (id : BraidSpace → BraidSpace))))

theorem entranceGate_compact (g₀ : BraidSpace → ℝ) (c₀ R d₀ : ℝ) :
    IsCompact (entranceGate g₀ c₀ R d₀) := by
  refine (isCompact_closedBall (0:BraidSpace) R).of_isClosed_subset
    (entranceGate_closed g₀ c₀ R d₀) (fun x hx => ?_)
  rw [mem_closedBall,dist_zero_right]
  exact hx.1

theorem entranceGate_iff (hg : Continuous g₀) :
    x ∈ entranceGate g₀ c₀ R d₀ ↔ ‖x‖ ≤ R ∧ ∀ y, dist y x < d₀/2 → g₀ y ≤ c₀ := by
  constructor
  · rintro ⟨hx,hh⟩
    refine ⟨hx,fun y hy => ?_⟩
    by_contra! h
    have ho : IsOpen ({z | c₀ < g₀ z} ∩ {z | dist z x < d₀/2}) :=
      (isOpen_lt continuous_const hg).inter
        (isOpen_lt (continuous_id.dist continuous_const) continuous_const)
    obtain ⟨n,hn⟩ := (denseRange_denseSeq BraidSpace).exists_mem_open ho ⟨y,h,hy⟩
    exact (hh n).elim hn.1.not_ge hn.2.not_ge
  rintro ⟨hx,hh⟩
  exact ⟨hx,fun _ => or_iff_not_imp_right.mpr fun h => hh _ (lt_of_not_ge h)⟩

theorem entranceGate_mono (g₀ : BraidSpace → ℝ) (R d₀ : ℝ) (hc : c₀ ≤ C) :
    entranceGate g₀ c₀ R d₀ ⊆ entranceGate g₀ C R d₀ :=
  fun _ hx => ⟨hx.1,fun n => (hx.2 n).imp_left fun h => h.trans hc⟩

end FPP3
