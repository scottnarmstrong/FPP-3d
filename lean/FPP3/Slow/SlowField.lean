module

public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.RecordSlice
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From passage times to the parabolically rescaled fields
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {L Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}

noncomputable def slowPoint (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (t : ℝ) (x : BraidSpace) : Pt 2 :=
  braidPoint (L j) (slowWidth M j (L j)) t x

noncomputable def slowField (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) : BraidCost :=
  directedCost (convolutionDensity f σ ω) (L j) (slowScale M j (L j)) (slowWidth M j (L j))

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}

noncomputable def slowExcess (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) : BraidCost :=
  distanceExcess (L j) (slowScale M j (L j)) (slowWidth M j (L j))

noncomputable def slowMetricError (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) : BraidCost :=
  fun t u x y =>
    (passageTime (convolutionDensity f σ ω) (slowPoint L M j t x) (slowPoint L M j u y) -
      dist (slowPoint L M j t x) (slowPoint L M j u y)) / slowScale M j (L j)

theorem slow_euclidean (h : SlowEnvelope P F M L)
    (hδ : 0 < δ) (B : ℝ) (hε : 0 < ε) :
    ∀ᶠ j in atTop, ∀ t u : ℝ, ∀ x y : BraidSpace,
      δ ≤ u-t → ‖x‖ ≤ B → ‖y‖ ≤ B →
      |slowExcess L M j t u x y - kinetic (u-t) x y| ≤ ε := by
  have hh := (slow_scale_ratio h).mul_const ((2*B^2/δ)^2/(2*δ))
  rw [zero_mul] at hh
  filter_upwards [hh.eventually (ge_mem_nhds hε)] with j hj
  intro t u x y hs hx hy
  have hl := slow_length_pos h j
  exact (distanceExcess_window hl (slowScale_pos h.1 j hl)
    (slowWidth_square h.1 j hl) hδ hs hx hy).trans hj

theorem slowRecord_field_split (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2))
    (t u : ℝ) (x y : BraidSpace) :
    slowField f σ L M j ω t u x y = slowMetricError f σ L M j ω t u x y + slowExcess L M j t u x y := by
  unfold slowField directedCost slowMetricError slowPoint slowExcess distanceExcess
  rw [← add_div,sub_add_sub_cancel]

theorem slow_correction (h : SlowEnvelope P F M L)
    (hδ : 0 < δ) (B : ℝ) (hε : 0 < ε)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) :
    ∀ᶠ j in atTop, ∀ t u : ℝ, ∀ x y : BraidSpace,
      δ ≤ u-t → ‖x‖ ≤ B → ‖y‖ ≤ B →
      ∀ ω, |fieldCorrection (slowField f σ L M j ω) t u x y - slowMetricError f σ L M j ω t u x y| ≤ ε := by
  filter_upwards [slow_euclidean h hδ B hε] with j hj
  intro t u x y hs hx hy ω
  rw [fieldCorrection,slowRecord_field_split,sub_right_comm,add_sub_cancel_left]
  exact hj t u x y hs hx hy

theorem slowRecord_compose (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) :
    CostComposes (slowField f σ L M j ω) := by
  have hm : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  have hl := slow_length_pos h j
  exact directed_compose hm ha (fun _ => hb _) hl
    (slowScale_pos h.1 j hl) (slowWidth_pos h.1 j hl)

theorem slowRecord_exact_iff (h : SlowEnvelope μ (axialError f σ) M L) {ω : WhiteNoiseConfig (Pt 2)} :
    slowField f σ L M j ω t u x y =
      slowField f σ L M j ω t s x z + slowField f σ L M j ω s u z y ↔
      passageTime (convolutionDensity f σ ω) (slowPoint L M j t x) (slowPoint L M j u y) =
      passageTime (convolutionDensity f σ ω) (slowPoint L M j t x) (slowPoint L M j s z) +
      passageTime (convolutionDensity f σ ω) (slowPoint L M j s z) (slowPoint L M j u y) :=
  directed_exact_iff (slowScale_pos h.1 j (slow_length_pos h j))

theorem slowField_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (t u : ℝ) (x y : BraidSpace) :
    Measurable fun ω => slowField f σ L M j ω t u x y :=
  ((configuration_passage_measurable hf hσ ha hb (slowPoint L M j t x)
    (slowPoint L M j u y)).sub measurable_const).div_const _

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {E : Type*} [TopologicalSpace E] {τ υ : E → ℝ} {ξ η : E → BraidSpace}

theorem slowField_continuous (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2))
    (hτ : Continuous τ) (hυ : Continuous υ) (hξ : Continuous ξ) (hη : Continuous η) :
    Continuous fun e => slowField f σ L M j ω (τ e) (υ e) (ξ e) (η e) := by
  have hm : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  exact directedCost_continuous hm (fun _ => hb _) _ _ _ hτ hυ hξ hη

end

section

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

noncomputable def slowSlice (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (t u : ℝ) (ω : WhiteNoiseConfig (Pt 2)) : BraidSlice :=
  ⟨spatialSlice (slowField f σ L M j ω) t u,
    slowField_continuous hf hσ (fun z => (hb z).2) L M j ω
      continuous_const continuous_const continuous_fst continuous_snd⟩

theorem slowSlice_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (t u : ℝ) :
    Measurable (slowSlice hf hσ hb L M j t u) :=
  ContinuousMap.measurable_iff_eval.mpr fun p =>
    slowField_measurable hf hσ ha hb L M j t u p.1 p.2

end

end FPP3
