module

public import FPP3.Braids.MatchReturn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact matching of both full arrival profiles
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


theorem MatchBand.exit
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂) :
    ∀ i, η*localWidth ν r + dist (Γ i b) z ≤ (visitBound L₀ 1+1)*localWidth ν r := by
  obtain ⟨_,_,hc,_,_,_,_,_,_,_,_,hb'⟩ := h
  obtain ⟨_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,hη,_⟩ := hp
  have hr := hc.1.choose
  have hW := localWidth_pos hν (by exact_mod_cast hr : (0:ℝ) < r) (hc.1.past hr).1
  intro i
  have hh : dist (Γ i b) z ≤ visitBound L₀ 1*localWidth ν r := hb'.1 i
  linarith only [hh,mul_le_mul_of_nonneg_right hη hW.le]

theorem MatchBand.shift
    (h : MatchBand ν X ℓ p₁ z r t a b s L₀ σ D₄ ε J τ₁ τ₂ D' K Γ)
    (hν : MomentLimit ν) (hp : MatchPlan L₀ σ D₄ M H D δ η ε J τ₁ τ₂)
    (he : MatchedChange ν X Y Z₁ ℓ p₁ z r a b D₄ M H δ η ε S₀ Γ π₀)
    (hs : D*localGauge ν r ≤ S₀) :
    PairedShift X Z₁ ℓ p₁ s z (closedBall z (J*localWidth ν r)) π₀ := by
  have hf := h.returned hν hp he hs
  have hg := h.exit hν hp
  obtain ⟨hx,hℓ,hc,hw,hd,hK,_,hb,ht,_,_,hb'⟩ := h
  obtain ⟨_,_,_,_,hJ,hJ',hO,_,_,_,hε,he',_⟩ := hp
  obtain ⟨ha,hab,_,hbs,hu,hb₁,hb₂,hl,ho,hs'⟩ := hb.times hc.1
  have hr := hc.1.choose
  have h₀ : (0:ℝ) < r := by exact_mod_cast hr
  have h₁ := (hc.1.past hr).1
  have hW := localWidth_pos hν h₀ h₁
  have hQ := localGauge_pos hν h₀ h₁
  have hD : D' ≤ J*localWidth ν r := by linarith only [hd,mul_pos hJ hW]
  have hK' := mul_le_mul_of_nonneg_right he' hQ.le
  have hε' := mul_pos hε hQ
  have hh := hO ν hν X ℓ r t z hx hℓ hc.1 p₁ D' K Γ hw hD
    (by linarith only [hK,hK',hε']) b s ho hb.2.2.2.2 ht hb'.1
  refine PairedChange.shift he hx hℓ hr hW ha hab hbs hu hl.1 (ho.2.trans (by norm_num))
    hs' hb₁ hb₂ hg ?_ ?_ ?_ (mem_closedBall_self (by positivity)) ?_ hf
    (fun i => (hc.2 _ (familyCenter_cases p₁ i)).1) hh
  · linarith only [hK',hε']
  · linarith only [hK',hε']
  · linarith only [hK',hε']
  intro x hx'
  refine (mem_closedBall.mp hx').trans (mul_le_mul_of_nonneg_right ?_ hW.le)
  linarith only [hJ',visitBound_one L₀ le_rfl]

end FPP3
