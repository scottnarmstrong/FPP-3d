module

public import FPP3.Braids.EntranceGate
public import FPP3.Braids.StrictLag
public import Mathlib.Analysis.Normed.Affine.AddTorsor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Generic lags separate the two closed entrances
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


theorem entranceGate_separated (hc : ∀ n : ℕ, c₀ ≠ g₀ (denseSeq BraidSpace n))
    (hx : x ∈ entranceGate g₀ c₀ R d₀)
    (hy : y ∈ entranceGate (-g₀) (-c₀) R d₀) : d₀ ≤ dist x y := by
  by_contra! h
  have hm : midpoint ℝ x y ∈ ball x (d₀/2) ∩ ball y (d₀/2) := by
    rw [mem_inter_iff,mem_ball,mem_ball,dist_midpoint_left,dist_midpoint_right,
      Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 2)]
    constructor <;> linarith
  obtain ⟨n,hn⟩ := (denseRange_denseSeq BraidSpace).exists_mem_open
    (isOpen_ball.inter isOpen_ball) ⟨_,hm⟩
  have hl := (hx.2 n).resolve_right (mem_ball.mp hn.1).not_ge
  have hr := (hy.2 n).resolve_right (mem_ball.mp hn.2).not_ge
  exact hc n (le_antisymm (neg_le_neg_iff.mp hr) hl)

noncomputable def familyGate (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a : ℚ)
    (c₀ R d₀ : ℝ) : Set BraidSpace :=
  entranceGate (entranceDelay X ℓ p q a) c₀ R d₀

theorem familyGate_compact (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a : ℚ)
    (c₀ R d₀ : ℝ) : IsCompact (familyGate X ℓ p q a c₀ R d₀) :=
  entranceGate_compact _ _ _ _

theorem familyGate_separated (ν : ProbabilityMeasure RationalField) (ℓ : ℝ)
    (p q : BraidSpace) (a : ℚ) :
    ∀ᵐ c₀ : ℝ, ∀ᵐ X ∂(ν : Measure RationalField), ∀ R d₀ : ℝ,
    ∀ x ∈ familyGate X ℓ p q a c₀ R d₀, ∀ y ∈ familyGate X ℓ q p a (-c₀) R d₀,
      d₀ ≤ dist x y := by
  have hm (n : ℕ) :
      Measurable (fun X => entranceDelay X ℓ p q a (denseSeq BraidSpace n)) :=
    exterior_evaluation (denseSeq BraidSpace n) (entranceDelay_measurable ℓ p q a)
      measurable_id (fun _ => rfl)
  filter_upwards [generic_countable_lag (P := (ν : Measure RationalField)) hm] with c₀ hc
  filter_upwards [hc] with X hX
  intro R d₀ x hx y hy
  exact entranceGate_separated (g₀:=entranceDelay X ℓ p q a) hX hx (by
    have he : -entranceDelay X ℓ p q a = entranceDelay X ℓ q p a := by
      funext z
      simp only [Pi.neg_apply,entranceDelay,neg_sub]
    rw [he]
    exact hy)

end FPP3
