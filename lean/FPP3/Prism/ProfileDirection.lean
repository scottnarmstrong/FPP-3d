module

public import FPP3.Prism.BridgeLinear
public import FPP3.Prism.ProfileSupport
public import FPP3.Prism.RegionalRemainder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Strip translations of normalized prices in the cone experiment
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
variable {i : ι} {α : ℝ} {ν : WhiteNoiseConfig (Pt 2)} {V : Finset ι}
    {z : ι → ℝ}


theorem revealNoise_direction (hU : OrthoTests U) (hp : p < 1)
    (hi : B < Pt.lon (C i)) (hi' : Pt.lon (C i) ≤ A)
    (ν : WhiteNoiseConfig (Pt 2)) (h : ℝ) (z x : ι → ℝ) :
    revealNoise U C p A B (observedCenter U C p A (bridgeNoise U C A 1 ν (observationDirection (bridgeScale p) i h z))) x =
      revealNoise U C p A B (observedCenter U C p A (bridgeNoise U C A 1 ν z)) (x + h • Pi.basisFun ℝ ι i) := by
  classical
  have he (j) (hj : (h • Pi.basisFun ℝ ι i) j ≠ 0) : B < Pt.lon (C j) ∧ Pt.lon (C j) ≤ A := by
    by_cases hji : j = i
    · exact hji.symm ▸ (show B < Pt.lon (C i) ∧ Pt.lon (C i) ≤ A from ⟨hi,hi'⟩)
    simp [Pi.basisFun_apply,hji] at hj
  rw [observedCenter_direction hU hp hi',revealNoise_shift_supported U C A B p _ x he]
  unfold revealNoise
  rw [noiseShift_add,noiseShift_add,add_comm]

theorem profileValue_direction (hU : OrthoTests U) (hp : p < 1)
    (hi : B < Pt.lon (C i)) (hi' : Pt.lon (C i) ≤ A)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (r Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (ν : WhiteNoiseConfig (Pt 2)) (h : ℝ) (z x : ι → ℝ) :
    profileValue U C A B p r f σ Q δ W c u t d (bridgeNoise U C A 1 ν (observationDirection (bridgeScale p) i h z)) x =
      profileValue U C A B p r f σ Q δ W c u t d (bridgeNoise U C A 1 ν z) (x + h • Pi.basisFun ℝ ι i) := by
  unfold profileValue referencePrice
  rw [revealNoise_direction hU hp hi hi']

theorem bounded_profileValue (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (B p r W c u t : ℝ) (d : CrossingRecord N J) :
    BoundedTest (Function.uncurry (profileValue U C (t+10) B p r f σ Q δ W c u t d)) :=
  boundedTest_of_bound (measurable_product_extension (crossingInfo_le 1 t 12)
    (regional_profileValue (t := t) hf hσ ha hb hu le_rfl B p r Q δ W c u d))
    (fun z => profileValue_bound hf hσ ha hb U C _ _ _ _ hQ hδ hδ' _ _ _ _ d z.1 z.2)

end FPP3
