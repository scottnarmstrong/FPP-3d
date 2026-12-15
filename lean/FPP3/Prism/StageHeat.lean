module

public import FPP3.Prism.StageSwitch
public import FPP3.Prism.EnergyProxy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The heat derivative as a normalized fine price response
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
variable {z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))}

theorem stageSwitch_profile (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B : ℝ)
    (hp : 0 < p) (he : p*ρ = s) (r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) :
    normalSlice (1-ρ) (profileValue U C A B p r f σ Q δ W c u t d (stageSwitch U C A p s z).1)
        (stageSwitch U C A p s z).2 =
      (fun x => (1/√(p*r))*finePrice U C A B p s f σ Q δ W c u t d z x) := by
  funext x
  rw [normalSlice,stageSwitch_mix hp he,profileValue,referencePrice,← revealNoise_nested U C A B hp]
  rfl

theorem stageSwitch_response (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B : ℝ)
    (hp : 0 < p) (hρ : 0 < ρ) (he : p*ρ = s) (hr : 0 < r) (hR : 0 < R)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) (i : ι) :
    heatSlope (1-ρ) (profileValue U C A B p r f σ Q δ W c u t d (stageSwitch U C A p s z).1)
        (stageSwitch U C A p s z).2 i = √(R/r) * normalFirst (unitFinePrice U C A B p s R f σ Q δ W c u t d z) i := by
  unfold unitFinePrice
  rw [heatSlope,stageSwitch_profile U C A B hp he,normalFirst_scale,sub_sub_cancel,
    normalFirst_scale,sqrt_div hR.le,sqrt_mul hp.le,sqrt_mul hR.le,← he,
    sqrt_mul hp.le]
  field_simp

theorem stageSwitch_initial (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A B : ℝ)
    (hp : 0 < p) (hr : 0 < r) (hR : 0 < R)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) (i : ι) :
    normalFirst (profileValue U C A B p r f σ Q δ W c u t d z.1) i = √(R/r) * normalFirst (unitFinePrice U C A B p p R f σ Q δ W c u t d z) i := by
  have hh := stageSwitch_response U C A B hp zero_lt_one (mul_one p) hr hR
    f σ Q δ W c u t d z i
  rwa [stageSwitch_same,sub_self,heatSlope_zero] at hh

end FPP3
