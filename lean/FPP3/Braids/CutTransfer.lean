module

public import FPP3.Braids.MatchedSite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Site transfer across a cut traversed by all low-price paths
-/

public section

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
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


theorem CutMatch.lower (h : CutMatch X Y ℓ p p' u S T C) (ht : τ₀ ≤ T) :
    CutMatch X Y ℓ p p' u S τ₀ C :=
  ⟨h.1,fun w hw => h.2.1 w (hw.increase ht),fun w hw => h.2.2.1 w (hw.increase ht),h.2.2.2⟩

theorem CutMatch.for_hat (hp : CutMatch X Y ℓ p p' u S (30*B) C)
    (hw : WinnerWindow X N j ℓ p R d₀ B w) (hz : WinnerWindow Y N j ℓ p' R d₀ B w₁)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hu : 0 ≤ u) (ha : u ≤ hatTime N (j-1)) :
    PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C := by
  obtain ⟨K,hx⟩ := hw.2.1
  obtain ⟨H,hy⟩ := hz.2.1
  exact (hp.lower (by linarith only [hB] : 20*B ≤ 30*B)).price_match
    hw.1 hz.1 hx hy hℓ hu ha (hatTime_mem hN _).2 (by positivity)

theorem CutMatch.transfer (hp : CutMatch X Y ℓ p p' u S (30*B) C)
    (hq : CutMatch X Y ℓ q q' u S (30*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hu : 0 ≤ u) (ha : u ≤ hatTime N (j-1)) (e₀ : BraidSpace) (r : ℝ) (k : BraidLabel) :
    siteIntegral N j ℓ p' q' e₀ R d₀ B r w₁ w₂ Y k =
      siteIntegral N j ℓ p q e₀ R d₀ B r w w' X k ∧
    siteMass N j ℓ p' q' e₀ R d₀ B r w₁ w₂ Y k =
      siteMass N j ℓ p q e₀ R d₀ B r w w' X k :=
  (hp.for_hat hw.1 hz.1 hB hℓ hN hu ha).transfer
    (hq.for_hat hw.2.1 hz.2.1 hB hℓ hN hu ha) hw hz hB hℓ hN hj hj' e₀ r k

theorem CutMatch.exchange (hp : CutMatch X Y ℓ p p' u S (30*B) C)
    (hq : CutMatch X Y ℓ q q' u S (30*B) D)
    (hw : WinnerPair X N j ℓ p q R d₀ B w w')
    (hz : WinnerPair Y N j ℓ p' q' R d₀ B w₁ w₂)
    (hB : 0 ≤ B) (hℓ : 1 ≤ ℓ) (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hu : 0 ≤ u) (ha : u ≤ hatTime N (j-1)) (e₀ : BraidSpace) (r : ℝ) (k : BraidLabel) :
    siteIntegral N j ℓ q' p' e₀ R d₀ B r w₂ w₁ Y k =
      -siteIntegral N j ℓ p q e₀ R d₀ B r w w' X k ∧
    siteMass N j ℓ q' p' e₀ R d₀ B r w₂ w₁ Y k =
      siteMass N j ℓ p q e₀ R d₀ B r w w' X k :=
  (hp.for_hat hw.1 hz.1 hB hℓ hN hu ha).exchange
    (hq.for_hat hw.2.1 hz.2.1 hB hℓ hN hu ha) hw hz hB hℓ hN hj hj' e₀ r k

end FPP3
