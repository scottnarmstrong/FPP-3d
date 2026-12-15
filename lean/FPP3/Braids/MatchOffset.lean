module

public import FPP3.Braids.MatchBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Paying for both prescribed entrance offsets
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


theorem matchExtent_one (L D₄ : ℝ) : 1 ≤ matchExtent L D₄ :=
  (visitBound_one L le_rfl).trans (le_max_left _ _)

theorem MatchBand.range
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂) :
    DepartureRange X a b (closedBall z (matchExtent L₀ D₄*localWidth ν r))
      (matchRange L₀ D₄*localGauge ν r) := by
  obtain ⟨hx,hℓ,hc,_,_,_,hv,hb,_⟩ := h
  exact hc.1.departure_range hν hx.1 hp.1 (zero_le_one.trans hℓ)
    (matchExtent_one L₀ D₄) hv hb.2.2.1 (hb.2.2.2.1.trans (by norm_num))

theorem MatchBand.offset
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂) (π₀ : Equiv.Perm Bool) (i : Bool) :
    |pairingOffset X ℓ p₁ a b Γ π₀ i| ≤ D*localGauge ν r := by
  have hh := h.range hν hp
  obtain ⟨hx,hℓ,hc,hw,_,hK,_,hb,_,_,ha',hb'⟩ := h
  obtain ⟨hL,_,h₄,hM,_,_,_,_,hτ,_,_,he,_,_,hd,_⟩ := hp
  obtain ⟨ha,hab,_,hbs,hu,_⟩ := hb.times hc.1
  have hr := hc.1.choose
  have h₀ : (0:ℝ) < r := by exact_mod_cast hr
  have hr' := (hc.1.past hr).1
  have hW := localWidth_pos hν h₀ hr'
  have hQ := localGauge_pos hν h₀ hr'
  have hm := mul_le_mul_of_nonneg_right
    (show visitBound L₀ 1 ≤ matchExtent L₀ D₄ from le_max_left _ _) hW.le
  have h₁ := hh a b le_rfl hab.le le_rfl (Γ i a)
    (mem_closedBall.mpr ((ha'.1 i).trans hm)) (Γ (π₀ i) b)
    (mem_closedBall.mpr ((hb'.1 _).trans hm))
  have hl := hbs.le.trans hu
  refine (hw.offset hx hℓ ⟨ha,hab.le.trans hl⟩ ⟨ha.trans hab.le,hl⟩ π₀ i h₁).trans ?_
  have hd' : ε + matchRange L₀ D₄ ≤ D := by
    linarith only [he,hτ,hd,restoreFactor_nonneg hL hM h₄]
  linarith only [hK,mul_le_mul_of_nonneg_right hd' hQ.le]

theorem MatchBand.inner_range
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂) :
    DepartureRange X a b (closedBall z (D₄*localWidth ν r)) (matchRange L₀ D₄*localGauge ν r) := by
  have hc := h.2.2.1.1
  have hr := hc.choose
  have hW := localWidth_pos hν (by exact_mod_cast hr : (0:ℝ) < r) (hc.past hr).1
  have he := closedBall_subset_closedBall (x := z) (mul_le_mul_of_nonneg_right
    (show D₄ ≤ matchExtent L₀ D₄ from le_max_right _ _) hW.le)
  intro u v ha hv hb x hx y hy
  exact h.range hν hp u v ha hv hb x (he hx) y (he hy)

end FPP3
