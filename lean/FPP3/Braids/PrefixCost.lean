module

public import FPP3.Braids.MarkLevel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The constructed witness and every competitor that stays near it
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}


theorem PrefixSaving.close (hs : PrefixSaving X Z₀ ℓ p₀ a D w)
    (h : RenewedBand X Y a b U C) (hl : LoweredBand Y Z₀ d' e' z R U V F J P₀)
    (hℓ : 1 ≤ ℓ) (hF : 0 ≤ F+V) (hh : D+(F+V)+C ≤ K) :
    ∃ f, (Icc 0 a).EqOn w f ∧ FreeNear Z₀ ℓ p₀ K f := by
  have h₁ := (hl.backward hF).minimum hl.2.1 hl.1 hℓ p₀
  have h₂ := h.2.2.2.2.minimum h.2.1 h.1 hℓ p₀
  exact hs.near hl.2.1 hℓ (by linarith only [h₁,h₂,hh])

theorem PrefixSaving.caught (hs : PrefixSaving X Z₀ ℓ p₀ a D w)
    (h : RenewedBand X Y a b U C) (hl : LoweredBand Y Z₀ d' e' z R U V F J P₀)
    (hℓ : 1 ≤ ℓ) (hp : 0 < J+V) (hf : F-J ≤ T)
    (hh : D+K+J+V+C ≤ 0) (hw : FreeNear Z₀ ℓ p₀ K w') :
    CaughtSegment Y Z₀ d' e' z R J ℓ p₀ T w' := by
  have h₁ := hs.minimum hl.2.1 hℓ
  have h₂ := h.2.2.2.2.minimum h.2.1 h.1 hℓ p₀
  exact hl.caught hℓ hw hp hf (by linarith only [h₁,h₂,hh])

def PricedUse (X Y Z : RationalField) (a b d e : ℚ) (z : BraidSpace) (R : ℝ)
    (U : Set BraidSpace) (L H Q ε ζ : ℝ) :=
  RenewedBand X Y a b U (2*markError L H*Q) ∧
  LoweredBand Y Z d e z R U (markError L H*Q) ((1+ζ)*H*Q) ((1-ε)*H*Q) (H*Q)

theorem PricedUse.witness (h : PricedUse X Y Z₀ a b d' e' z R U L₀ H Q ε ζ)
    (hl : MarkLevel L₀ H ε ζ θ) (hL : 0 ≤ L₀) (hQ : 0 < Q)
    (hs : PrefixSaving X Z₀ ℓ p₀ a (markSaving L₀ H Q) w) (hℓ : 1 ≤ ℓ) :
    ∃ f, (Icc 0 a).EqOn w f ∧ FreeNear Z₀ ℓ p₀ (θ*H*Q) f := by
  have hp : 0 ≤ H := by linarith only [hl.1]
  have he := markError_nonneg hL hp
  have hz := hl.2.2.2.2.1.1
  exact hs.close h.1 h.2 hℓ (by positivity) (hl.relative hQ)

theorem PricedUse.caught (h : PricedUse X Y Z₀ a b d' e' z R U L₀ H Q ε ζ)
    (hl : MarkLevel L₀ H ε ζ θ) (hL : 0 ≤ L₀) (hQ : 0 < Q) (hM : H ≤ M)
    (hs : PrefixSaving X Z₀ ℓ p₀ a (markSaving L₀ H Q) w) (hℓ : 1 ≤ ℓ)
    (hw : FreeNear Z₀ ℓ p₀ (θ*H*Q) w') :
    CaughtSegment Y Z₀ d' e' z R ((1-ε)*H*Q) ℓ p₀ (2*M*Q) w' := by
  have hp : 0 < H := by linarith only [hl.1]
  have he := markError_nonneg hL hp.le
  have hz : 0 < 1-ε := sub_pos.mpr hl.2.2.2.1
  exact hs.caught h.1 h.2 hℓ (by positivity) (hl.return_price hQ hM) (hl.contact hQ) hw

end FPP3
