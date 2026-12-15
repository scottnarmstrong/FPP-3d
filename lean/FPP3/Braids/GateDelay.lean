module

public import FPP3.Braids.GateProfiles
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Strict growth of the relative lag at two feasible delays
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


noncomputable def familyMinimum (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a : ℚ)
    (c₀ R d₀ : ℝ) : ℝ :=
  gateMinimum X ℓ p a (familyGate X ℓ p q a c₀ R d₀)

def GateTie (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a : ℚ) (c₀ R d₀ : ℝ) : Prop :=
  (familyGate X ℓ p q a c₀ R d₀).Nonempty ∧ (familyGate X ℓ q p a (-c₀) R d₀).Nonempty ∧
  familyMinimum X ℓ p q a c₀ R d₀ = familyMinimum X ℓ q p a (-c₀) R d₀ + c₀

theorem familyGate_mono (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a : ℚ)
    (R d₀ : ℝ) (hle : c₀ ≤ C) :
    familyGate X ℓ p q a c₀ R d₀ ⊆ familyGate X ℓ p q a C R d₀ :=
  entranceGate_mono _ R d₀ hle

theorem familyMinimum_antitone (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (hle : c₀ ≤ C) (hn : (familyGate X ℓ p q a c₀ R d₀).Nonempty) :
    familyMinimum X ℓ p q a C R d₀ ≤ familyMinimum X ℓ p q a c₀ R d₀ :=
  gateMinimum_antitone hc hX hℓ ht p (familyGate_compact _ _ _ _ _ _ _ _) hn
    (familyGate_compact _ _ _ _ _ _ _ _) (familyGate_mono _ _ _ _ _ _ _ hle)

theorem GateTie.unique (h : GateTie X ℓ p q a c₀ R d₀) (h' : GateTie X ℓ p q a C R d₀)
    (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) : c₀ = C := by
  rcases le_total c₀ C with hl|hl
  · have h₁ := familyMinimum_antitone hc hX hℓ ht hl h.1
    have h₂ := familyMinimum_antitone hc hX hℓ ht (neg_le_neg hl) h'.2.1
    linarith only [hl,h.2.2,h'.2.2,h₁,h₂]
  have h₁ := familyMinimum_antitone hc hX hℓ ht hl h'.1
  have h₂ := familyMinimum_antitone hc hX hℓ ht (neg_le_neg hl) h.2.1
  linarith only [hl,h.2.2,h'.2.2,h₁,h₂]

theorem gateTie_null (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (ht : a ∈ Icc (0:ℚ) 1) (p q : BraidSpace) (R d₀ : ℝ) :
    ∀ᵐ c₀ : ℝ, ¬GateTie X ℓ p q a c₀ R d₀ := by
  by_cases h : ∃ c₀, GateTie X ℓ p q a c₀ R d₀
  · obtain ⟨c₀,hc₀⟩ := h
    filter_upwards [show ∀ᵐ t : ℝ, t ≠ c₀ from ae_iff.mpr (by simp)] with t ht'
    exact fun hh => ht' (hh.unique hc₀ hc hX hℓ ht)
  exact ae_of_all _ (not_exists.mp h)

end FPP3
