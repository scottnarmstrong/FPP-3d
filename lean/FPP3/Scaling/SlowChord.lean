module

public import FPP3.Scaling.GridError
public import FPP3.Braids.DirectedTriangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform bounds on the cost of each grid link
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def slowChord (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2))
    (p q : TimePoint) : ℝ := slowField f σ L M j ω p.1 q.1 p.2 q.2

theorem slowChord_triangle (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) :
    ChordTriangle (slowChord f σ L M j ω) := by
  let ρ := convolutionDensity f σ ω
  have hm : Measurable ρ :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  have hu : ∀ x, ρ x ≤ b := fun _ => (hb _).2
  have hp := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have he (x) : passageTime ρ x x = 0 := le_antisymm
    ((passageTime_le_mul_dist hu hp x x).trans_eq (by simp)) (passageTime_nonneg _ _ _)
  refine ⟨fun p q z => directed_triangle hm hu
    (slowScale_pos h.1 j (slow_length_pos h j)) _ _ p.1 q.1 z.1 p.2 z.2 q.2,?_,?_⟩
  · intro p
    simp only [slowChord,slowField,directedCost,show convolutionDensity f σ ω = ρ from rfl,he,
      sub_self,zero_mul,zero_div]
  exact slowField_continuous hf hσ (fun z => (hb z).2) L M j ω
    continuous_fst.fst continuous_snd.fst continuous_fst.snd continuous_snd.snd

theorem slow_grid_link (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L)
    (hA : 1 ≤ slowAmplitude M j) (hw : slowWidth M j (L j) ≤ L j) (hk : 8*timeMesh k ≤ 1)
    (hj : GridJump k p q) :
    μ.real {ω | (8*(b+1)+5)*(timeMesh k)^(slowIndex M/2) < slowChord f σ L M j ω p q} ≤
      2 * exp (-(1/((timeMesh k)^2)^(slowIndex M/4))) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let x := slowPoint L M j p.1 p.2
  let y := slowPoint L M j q.1 q.2
  let T (ω) := passageTime (convolutionDensity f σ ω) x y
  let ρ := slowIndex M
  let Q := slowScale M j (L j)
  have hl := slow_length_pos h j
  have hQ : 0 < Q := slowScale_pos h.1 j hl
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hl' : dist x y ≤ 8*timeMesh k*L j :=
    gridJump_length hj hl (slowWidth_pos h.1 j hl).le hw
  have hT (ω) : T ω ≤ b * dist x y :=
    passageTime_le_mul_dist (fun _ => (hb _).2) hb' _ _
  have hU (hs : dist x y ∈ Icc 1 (L j)) :
      IsOs μ 1 (slowAmplitude M j * dist x y ^ ρ) (fun ω => T ω - dist x y) :=
    profileScale_upper (by decide : 1 ≤ 2) (slowAmplitude_pos h.1 j)
      (h.profile hμ hrad hf hσ ha hb j) x y hs
  have he := grid_error_tail h.1.1 h.1.le_one hb' hA hl dist_nonneg hl' hk hT hU
  have hex : slowExcess L M j p.1 q.1 p.2 q.2 ≤ 5*timeMesh k :=
    gridJump_excess hj hl hQ (slowWidth_square h.1 j hl)
  have hm : timeMesh k ≤ (timeMesh k)^(ρ/2) :=
    (Real.rpow_one _).ge.trans (Real.rpow_le_rpow_of_exponent_ge
      (timeMesh_pos k) (timeMesh_le_one k) (by linarith only [show ρ ≤ 1 from h.1.le_one]))
  refine (measureReal_mono ?_).trans he
  intro ω hω
  change (8*(b+1)+5)*(timeMesh k)^(ρ/2) < slowField f σ L M j ω p.1 q.1 p.2 q.2 at hω
  rw [slowRecord_field_split] at hω
  change _ < (T ω - dist x y)/Q + _ at hω
  exact (lt_div_iff₀ hQ).mp (by linarith only [hex,hm,hω])

end FPP3
