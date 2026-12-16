module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Braids.LimitStationarity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translation invariance of the limiting law
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}

noncomputable def slowPhysicalShift (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (s : ℝ)
    (v : BraidSpace) : Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  AffineIsometryEquiv.constVAdd ℝ (Pt 2) (slowPoint L M j s v)

theorem slow_physicalShift_point (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (s : ℝ)
    (v : BraidSpace) (t : ℝ) (x : BraidSpace) :
    slowPhysicalShift L M j s v (slowPoint L M j t x) = slowPoint L M j (t+s) (x+v) :=
  (braidPoint_add _ _ _ _ _ _).symm

theorem slowRecord_shift_cost (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (s : ℝ) (v : BraidSpace) (ω : WhiteNoiseConfig (Pt 2))
    (t u : ℝ) (x y : BraidSpace) :
    slowField f σ L M j (whiteAct (slowPhysicalShift L M j s v) ω) (t+s) (u+s) (x+v) (y+v) =
      slowField f σ L M j ω t u x y := by
  have he := white_motion_passage hrad σ (slowPhysicalShift L M j s v) ω
    (slowPoint L M j t x) (slowPoint L M j u y)
  rw [slow_physicalShift_point,slow_physicalShift_point] at he
  unfold slowPoint at he
  rw [slowField,directedCost,he,add_sub_add_right_eq_sub]
  rfl

theorem slowRational_shift (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ)
    (s : ℚ) (v : BraidSpace) :
    (translateRational s v ∘ slowRational hf hσ hb L M j) ∘ whiteAct (slowPhysicalShift L M j s v) = slowRational hf hσ hb L M j := by
  funext ω i
  apply ContinuousMap.ext
  intro p
  change slowField f σ L M j (whiteAct (slowPhysicalShift L M j s v) ω)
    (stepStart (translateStep s i)) (stepEnd (translateStep s i)) (p.1+v) (p.2+v) =
    slowField f σ L M j ω (stepStart i) (stepEnd i) p.1 p.2
  rw [translateStep_start,translateStep_end,slowRecord_shift_cost hrad]

theorem slowLawAt_shift (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (s : ℚ) (v : BraidSpace) :
    (slowLawAt hμ hf hσ ha hb L M j).map (translateRational s v) = slowLawAt hμ hf hσ ha hb L M j := by
  apply ProbabilityMeasure.toMeasure_injective
  have hm := slowRational_measurable hf hσ ha hb L M j
  have hg := white_motion_preserving hμ (slowPhysicalShift L M j s v)
  have hv := (translateRational_continuous s v).measurable
  rw [ProbabilityMeasure.toMeasure_map,slowLawAt_measure,Measure.map_map hv hm]
  calc
    _ = (μ.map (whiteAct (slowPhysicalShift L M j s v))).map
        (translateRational s v ∘ slowRational hf hσ hb L M j) := by rw [hg.map_eq]
    _ = _ := by
      rw [Measure.map_map (hv.comp hm) hg.measurable,
        slowRational_shift hrad hf hσ hb]

theorem slow_rational_stationary (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalStationary ν := by
  intro s v
  have hc := translateRational_continuous s v
  have he := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hν hc
  let : T2Space (ProbabilityMeasure RationalField) := ProbabilityMeasure.t2Space _
  have hh : ν.map (translateRational s v) = ν := by
    refine tendsto_nhds_unique he ?_
    exact hν.congr fun j => (slowLawAt_shift hμ hrad hf hσ ha hb L M (φ j) s v).symm
  exact ⟨hc.measurable,congrArg ProbabilityMeasure.toMeasure hh⟩

end FPP3
