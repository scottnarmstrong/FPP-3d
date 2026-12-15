module

public import FPP3.Braids.MatchRigidity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous profile matching and confinement with a quantitative margin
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


theorem MatchBand.window
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂)
    (he : MatchedChange ν X Y Z₁ ℓ p₁ z r a b D₄ M H δ η ε S₀ Γ π₀)
    (hs : D*localGauge ν r ≤ S₀) :
    WindowMatch X Z₁ ℓ p₁ s z (J*localWidth ν r) (ε*localGauge ν r) π₀ := by
  refine ⟨h.shift hν hp he hs,?_⟩
  have hf := h.returned hν hp he hs
  have hg := h.exit hν hp
  obtain ⟨hx,hℓ,hc,hw,hd,hK,_,hb,_,hm,_⟩ := h
  obtain ⟨hL,_,_,_,hJ,hJ',_,_,hτ,_,hε,he₁,he₂,_⟩ := hp
  obtain ⟨ha,hab,_,hbs,hu,_,_,hl,ho,hs'⟩ := hb.times hc.1
  have hr := hc.1.choose
  have h₀ : (0:ℝ) < r := by exact_mod_cast hr
  have h₁ := (hc.1.past hr).1
  have hW := localWidth_pos hν h₀ h₁
  have hQ := localGauge_pos hν h₀ h₁
  have hD₁ := mul_le_mul_of_nonneg_right hJ' hW.le
  have hD₂ := mul_le_mul_of_nonneg_right (visitBound_one L₀ le_rfl) hW.le
  have hK₁ := mul_le_mul_of_nonneg_right he₁ hQ.le
  have hK₂ := mul_le_mul_of_nonneg_right he₂ hQ.le
  have hε' := mul_pos hε hQ
  have hD : D' ≤ localWidth ν r := by linarith only [hd,hD₁,hW]
  have hK' : K ≤ localGauge ν r := by
    linarith only [hK,hK₁,mul_le_mul_of_nonneg_right hτ hQ.le,hε']
  refine PairedChange.window he hx hℓ hr hW ha hab hbs.le hu (hc.1.past hr).2.1 hl.1
    (ho.2.trans (by norm_num)) hs' hg hw ?_ ?_ ?_ ?_ hf
    (fun i => (hc.2 _ (familyCenter_cases p₁ i)).2) ?_
  · linarith only [hK,hK₁,hε']
  · linarith only [hK,hK₂,hε']
  · linarith only [hK,hK₂,hε']
  · linarith only [hD,hD₂,hW]
  intro i
  have he' := (hw.1 i).1.past_motion hx hν hℓ hc.1 hL (hw.1 i).2 hD hK' hs' le_rfl hm
  linarith only [he',hd,mul_pos hJ hW]

end FPP3
