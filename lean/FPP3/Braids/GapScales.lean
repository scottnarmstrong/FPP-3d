module

public import FPP3.Braids.ShortGuideGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a time cutoff that pays for long gaps and for changes of tube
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}


def GapScales (r : ℚ) (J δ M A₀ K : ℝ) : Prop :=
  0 < A₀ ∧ 0 ≤ M ∧ 0 ≤ K ∧ 0 < δ ∧
  4*M*δ ≤ (J/5)^2 ∧ 2*δ*(K+M+2*A₀) ≤ J^2 ∧
  10*(r:ℝ)*(K+M+2*A₀) ≤ A₀*δ

theorem GapScales.long (h : GapScales r J δ M A₀ K) (hr : 0 < r)
    (ht : δ ≤ 10*(r:ℝ)*(T+2)) (hc : -M ≤ C) : K ≤ C + A₀*T := by
  obtain ⟨ha,_,_,_,_,_,he⟩ := h
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hh := he.trans (mul_le_mul_of_nonneg_left ht ha.le)
  rw [show A₀*(10*(r:ℝ)*(T+2)) = 10*(r:ℝ)*(A₀*T + 2*A₀) by ring] at hh
  have hu := le_of_mul_le_mul_left hh (by positivity)
  linarith only [hu,hc]

theorem GapScales.short (h : GapScales r J δ M A₀ K) (hJ : 0 < J)
    (hs : s ≤ t) (ht : (t:ℝ)-s ≤ δ) (hd : J ≤ dist (w s) (w t))
    (hc : kineticLink w s t-M ≤ C) (hT : -1 ≤ T) : K ≤ C + A₀*T := by
  obtain ⟨ha,hm,hk,_,_,he,_⟩ := h
  have hl : s < t := hs.lt_of_ne (by rintro rfl; rw [dist_self] at hd; exact hJ.not_ge hd)
  have hp : 0 < (t:ℝ)-s := sub_pos.mpr (by exact_mod_cast hl)
  have he' : K+M+2*A₀ ≤ kineticLink w s t := by
    rw [kineticLink,kinetic,le_div_iff₀ (by positivity),mul_comm]
    exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ht (by norm_num : (0:ℝ) ≤ 2))
      (by positivity)).trans (he.trans (pow_le_pow_left₀ hJ.le hd 2))
  linarith only [hc,he',ha,mul_le_mul_of_nonneg_left hT ha.le]

theorem GapScales.ends (h : GapScales r J δ M A₀ K) (hr : 0 < r)
    (ht : T ≤ 10*(r:ℝ)*(u+2)) (hu : A₀*u ≤ K) : T ≤ δ := by
  obtain ⟨ha,hm,_,_,_,_,he⟩ := h
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  refine le_of_mul_le_mul_left ((mul_le_mul_of_nonneg_left ht ha.le).trans ?_) ha
  rw [show A₀*(10*(r:ℝ)*(u+2)) = 10*(r:ℝ)*(A₀*u + 2*A₀) by ring]
  exact (mul_le_mul_of_nonneg_left (by linarith only [hu,hm]) (by positivity)).trans he

end FPP3
