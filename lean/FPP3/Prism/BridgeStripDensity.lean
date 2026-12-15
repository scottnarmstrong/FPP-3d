module

public import FPP3.Prism.BridgeDirection
public import FPP3.Prism.SampledDrift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The observed likelihood and the scaled drift on the Gaussian strip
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


theorem boundedTest_likelihood {Ω : Type*} [MeasurableSpace Ω] {q : Ω → ℝ}
    (hq : UnitLikelihood q) : BoundedTest q :=
  boundedTest_of_bound hq.1 fun x => (abs_of_nonneg (hq.2 x).1).le.trans (hq.2 x).2

theorem boundedTest_observation {Ω X Y : Type*}
    [MeasurableSpace Ω] [MeasurableSpace X] [MeasurableSpace Y]
    {F : X → Y → ℝ} {M : Ω → Y → X}
    (hf : BoundedTest (Function.uncurry F)) (hm : Measurable (Function.uncurry M)) (w : Ω) :
    BoundedTest (Function.uncurry (fun z => F (M w z))) :=
  hf.comp (((hm.of_uncurry_left (x := w)).comp measurable_fst).prodMk measurable_snd)

theorem boundedTest_terminal (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) :
    BoundedTest (Function.uncurry (terminalLikelihood U C A p q)) :=
  (boundedTest_likelihood hq).comp (measurable_bridgeNoise U C A p)

theorem stripTranslation_terminal (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ) (hp : p < 1) (hq : UnitLikelihood q)
    (ν : WhiteNoiseConfig (Pt 2)) (V : Finset ι) :
    StripTranslation V (observationDirection (bridgeScale p))
      (fun z => terminalLikelihood U C A p q (bridgeNoise U C A 1 ν z)) := by
  exact ⟨boundedTest_observation (boundedTest_terminal U C A p hq)
    (measurable_bridgeNoise U C A 1) ν,
    fun i _ h z x => congrArg q (bridgeNoise_direction hU C A hp ν i h z x)⟩

theorem stripDensity_bridgeLikelihood (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ) (hp : p < 1) (hq : UnitLikelihood q)
    (ν : WhiteNoiseConfig (Pt 2)) (V : Finset ι) :
    StripDensity (bridgeScale p) V (fun z => bridgeLikelihood U C A p q (bridgeNoise U C A 1 ν z))
      (fun z => normalFirst (terminalLikelihood U C A p q (bridgeNoise U C A 1 ν z))) :=
  (stripTranslation_terminal hU C A hp hq ν V).density

theorem bridgeDrift_scaled (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A : ℝ) (hp : 0 < p) (hq : UnitLikelihood q)
    (w : WhiteNoiseConfig (Pt 2)) (i : ι) :
    normalFirst (terminalLikelihood U C A p q w) i =
      bridgeLikelihood U C A p q w * (√p * bridgeDrift U C A p q w i) := by
  rw [mul_left_comm,bridgeDrift_weight U C A p hq,bridgeScore,mul_div_cancel₀ _ (sqrt_pos.mpr hp).ne']

theorem bridgeDrift_scaled_energy (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (V : Finset ι) (w : WhiteNoiseConfig (Pt 2)) :
    bridgeLikelihood U C A p q w * stripNormSq V (fun i => √p * bridgeDrift U C A p q w i) =
      p * driftEnergy U C A p q V w := by
  simp only [stripNormSq,mul_pow,sq_sqrt hp,← Finset.mul_sum,driftEnergy]
  rw [mul_left_comm]

end FPP3
