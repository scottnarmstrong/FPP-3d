module

public import FPP3.Prism.ProfileIncrement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regional measurability of the fresh linear projection and its error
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
variable {v h θ : ℝ} {w : WhiteNoiseConfig (Pt 2)}

theorem regional_profileIncrement (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (p v h r Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (profileIncrement U C p v h r f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact (regional_profileValue (t := t) hf hσ ha hb hu le_rfl (t-h) p r Q δ W c u d).sub
    (regional_profileValue (t := t) hf hσ ha hb hu le_rfl (t-v) p r Q δ W c u d)

theorem regional_profileRemainder (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (p v h r Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (profileRemainder U C p v h r f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact measurable_blockRemainder (regional_profileIncrement hf hσ ha hb hu p v h r Q δ W c u t d) _

theorem regional_profileLinear (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (p v h r Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable[(crossingInfo 1 t 12).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (profileLinear U C p v h r f σ Q δ W c u t d)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact measurable_blockLinear (regional_profileIncrement hf hσ ha hb hu p v h r Q δ W c u t d) _

theorem regional_profileEnergy (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (p v h r Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable[crossingInfo 1 t 12] (profileEnergy U C p v h r f σ Q δ W c u t d) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact measurable_blockEnergy (regional_profileIncrement hf hσ ha hb hu p v h r Q δ W c u t d) _

theorem regional_profileHeatMoment (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (p v h r Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (β : Finset ι) (m : ℕ) :
    Measurable[crossingInfo 1 t 12] (fun w => heatMoment β m (profileRemainder U C p v h r f σ Q δ W c u t d w)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact measurable_heatMoment (regional_profileRemainder hf hσ ha hb hu p v h r Q δ W c u t d) β m

end FPP3
