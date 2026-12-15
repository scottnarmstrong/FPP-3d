module

public import FPP3.Prism.PriceDriftBlock
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The drift cost splits into a physical pairing, entropy and the slope error
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {η : ℝ} {V : Finset ι}

theorem priceDriftBlock_le [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (hs : 0 < s) (hs' : s ≤ 1) (hR : 0 < R)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1) (hF : ∀ i, ∃ L, ∀ w, |F w i| ≤ L)
    (hτ : τ ∈ Icc (0:ℝ) 1) (hη : 0 < η) (V : Finset ι)
    (Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) (B p W c u : ℝ) :
    (-τ/√R)*priceDriftBlock μ Y U C A B p s V f σ Q δ W c u t ≤
      recordDriftProxy μ (planePast 1 (1*t+12)) Y U C A s V F +
      (1/η)*(s*recordDriftEnergy μ (planePast 1 (1*t+12)) Y U C A s V) +
      (η*τ^2)*recordSlopeError μ (normalVector ι) (planePast 1 (1*t+12)) Y U C A s V F
        (unitFinePrice U C A B p s R f σ Q δ W c u t) := by
  have hm (d : CrossingRecord N J) : Measurable (Function.uncurry (unitFinePrice U C A B p s R f σ Q δ W c u t d)) :=
    measurable_product_extension (sup_le_sup (MeasurableSpace.comap_mono (crossingInfo_le 1 t 12)) le_rfl)
      (regional_unitFinePrice hf hσ ha hb hu hA B p s R Q δ W c u d)
  have he := record_slope_proxy (μ := μ) hU C A hs hs' (planePast 1 (1*t+12)) Y hF hm
    (unitFinePrice_bound hf hσ ha hb U C A B p s R hQ hδ hδ' W c u t) hτ hη V
  have hi := unit_priceDriftBlock μ Y U C A B p s V f σ Q δ W c u t R
  refine le_trans (le_of_eq ?_) he
  unfold crossingInfo at hi
  rw [hi]
  rw [sqrt_mul hR.le]
  field_simp

end FPP3
