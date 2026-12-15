module

public import FPP3.Braids.BandControl
public import FPP3.Braids.GuideBudget
public import FPP3.Braids.InnerProgram
public import FPP3.Braids.LocalUnits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two ordinary prices at a nested record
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}


def FreshEstimate (D₄ M ξ : ℝ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
  ∀ t₀ : ℚ, 0 < t₀ → (t₀:ℝ) ≤ 1 → ∀ a b : ℚ, b ≤ a+t₀ → ∀ z,
    (ν : Measure RationalField).real {Y |
      ¬ FreshBand Y a b (closedBall z (2*(D₄*localWidth ν t₀))) t₀ M (localGauge ν t₀)}
      ≤ ξ/20

theorem fresh_estimate (hD : 0 ≤ D₄) (hξ : 0 < ξ) :
    ∃ M : ℝ, 0 ≤ M ∧ FreshEstimate D₄ M ξ := by
  obtain ⟨M,hm,hf⟩ := fresh_band_tail (show 0 ≤ 2*D₄ by positivity)
    (show 0 < ξ/20 by positivity)
  refine ⟨M,hm,?_⟩
  intro ν hν t₀ ht ht' a b hb z
  rw [← mul_assoc]
  exact hf ν hν t₀ ht ht' a b hb z

def RecordBand (ν : ProbabilityMeasure RationalField) (t₀ a b : ℚ) (z : BraidSpace)
    (D₄ J L₀ M H D δ η ε p₀ ξ : ℝ) : Prop :=
  let W₀ := localWidth ν t₀
  let Q₀ := localGauge ν t₀
  BandControl ν a b z (D₄*W₀) (J*W₀) (L₀*W₀/(t₀:ℝ))
    t₀ M Q₀ (H*Q₀) (D*Q₀) (δ*(t₀:ℝ)) (η*W₀) (ε*Q₀) p₀ ξ

theorem NestedProgram.recordBand
    (h : NestedProgram ν t₀ r (localWidth ν t₀) (localGauge ν t₀)
      (√((r:ℝ)*gaugeEnvelope ν (1/10) r)) (gaugeEnvelope ν (1/10) r)
      T (f T) α D₄ J L₀ M H D δ η ε p₀)
    (hν : MomentLimit ν) (ht : 0 < t₀) (ht' : (t₀:ℝ) ≤ 1)
    (hD : 0 ≤ D₄) (hm : 0 ≤ M)
    (hf : FreshEstimate D₄ M ξ) (hp : OrdinaryBudget f T (ξ/20))
    (hα : BandDuration t₀ a b α) (z : BraidSpace) :
    RecordBand ν t₀ a b z D₄ J L₀ M H D δ η ε p₀ ξ := by
  obtain ⟨k,hs,hk,hd,hh⟩ := h.2 a b hα z
  have ht'' : 0 < (t₀:ℝ) := by exact_mod_cast ht
  have hb : b ≤ a+t₀ := by
    have hu : b-a ≤ t₀ := by exact_mod_cast hα.2
    linarith
  have hb' : b-a ≤ 1 := by exact_mod_cast hα.2.trans ht'
  refine hh.control hν hs.1 ht hb (mul_nonneg hD (localWidth_pos hν ht'' ht').le)
    hm (localGauge_pos hν ht'' ht').le ?_ (hf ν hν t₀ ht ht' a b hb z)
    (hp ν hν a b r k hs hb' hk z _ h.1)
  have he : 0 < (r:ℝ) := by exact_mod_cast hs.2.1
  have hu : (r:ℝ) ≤ 1 := by
    have hl : 0 < k := hs.2.2.1
    have h₁ := hs.range (show (⟨0,by omega⟩ : Fin (k+1)) < ⟨1,by omega⟩ by exact Nat.zero_lt_one)
    exact_mod_cast h₁.1.trans (h₁.2.trans hb')
  have hq := gaugeEnvelope_pos hν (show (1:ℝ)/10 ≤ 1/3 by norm_num) he hu
  linarith only [hd,mul_nonneg hq.le (Nat.cast_nonneg k)]

end FPP3
