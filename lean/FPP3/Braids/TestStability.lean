module

public import FPP3.Braids.TestMove
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability of the original near paths on passing the enlarged test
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}


theorem localTime_shift_length (hr : 0 < r) (t : ℚ) (h : (b:ℝ)-a ≤ T*(r:ℝ)) :
    (localTime r t b:ℝ)-(localTime r t a:ℝ) ≤ T := by
  rw [← Rat.cast_sub,localTime_sub,Rat.cast_div,Rat.cast_sub,
    div_le_iff₀ (by exact_mod_cast hr : (0:ℝ) < r)]
  exact h

theorem TestMove.stable (hm : TestMove ν X Y R C r y₀ a b U)
    (hν : MomentLimit ν) (hx : TypicalField X) (hy : TypicalField Y) (hℓ : 1 ≤ ℓ)
    (hR : 0 ≤ R) (hΛ : 0 ≤ Λ) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (he : centerValid r y₀)
    (hc : 2*C ≤ min 1 τ₀ * localGauge ν r)
    (hu : (b:ℝ)-a ≤ T*(r:ℝ)) (ht : T ≤ 1/20) (hd : 2*Λ*√T ≤ δ/2)
    (hg : Y ∉ testFailure ν ℓ p₀ (2*R) (3*R) (K+3) (2*τ₀) (δ/2) (1/20) r y₀) :
    CoarseStable ν X ℓ p₀ R K Λ τ₀ δ r y₀ := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hY : RegularField (testField ν hr y₀ Y) := hy.1.in_local hν hr hr' _ _
  have hs : PriceStable (testField ν hr y₀ Y) (testStart r y₀) (testStop r y₀)
      (testPrices ν ℓ p₀ r y₀ Y) (2*R) (3*R) (K+3) (2*τ₀) (δ/2) (1/20) := by
    by_contra hf
    exact hg ⟨hr,he,(priceFailure_iff hY.2.1 (test_order hr he).le (by norm_num)).mpr hf⟩
  intro w v hw hv
  obtain ⟨w',ha,hw'⟩ := hm.offer hx hy hℓ hR hr hW hQ hc he hw
  obtain ⟨v',hb,hv'⟩ := hm.offer hx hy hℓ hR hr hW hQ hc he hv
  obtain ⟨hf,hi⟩ := hs _ _ hw'.1 hv'.1 hw'.2 hv'.2
  have hu' := localTime_shift_length hr (centerTime r y₀) hu
  exact ⟨ha.retained_close hb hw.2.2.1 hv.2.2.1 hΛ
    ((localTime_strict hr _).monotone hm.2.2.1) hu' hd hf,
    ha.retained_meetings hb (hu'.trans ht) hi⟩

end FPP3
