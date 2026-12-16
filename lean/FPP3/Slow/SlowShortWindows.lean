module

public import FPP3.Slow.SlowCellMoments
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowTail
public import FPP3.Braids.ShortFailure
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Short-time corrections on bounded windows
-/

public section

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
variable {C : ℝ}
variable {R k : ℕ}

theorem slow_cell_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ k : ℕ, 1 ≤ k → ∀ B : ℝ,
      ∀ᶠ j in atTop, ∀ (t u : ℝ), u-t ∈ Icc (meshTime k) (2*meshTime k) →
      ∀ p q : BraidSpace, ‖p‖ ≤ B → ‖q‖ ≤ B →
        μ.real {ω | ¬ HasCellBound (slowField f σ L M j ω) t u p q (meshRadius k) ε} ≤ C*(meshTime k)^6 := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slow_cell_correction hμ hrad hf hσ ha hb hX h
  obtain ⟨K,hK,hk'⟩ := slow_exponential_majorant h.1.1 (div_pos hε hC)
  refine ⟨2*K,by positivity,?_⟩
  intro k hk B
  filter_upwards [hh _ (meshTime_pos hk) (meshTime_le_one hk) B] with j hj
  intro t u htu p q hp hq
  obtain ⟨U,hU,_,hs⟩ := hj t u p q htu hp hq
  rw [meshTime_width] at hs
  let r := meshTime k
  have hr : 0 < r := meshTime_pos hk
  have ht := measure_ge_le_of_isOs hU zero_lt_one
    (by positivity : 0 < C * r^(slowIndex M)) (by positivity : 0 ≤ ε/C/r^(slowIndex M))
  have he : C*r^(slowIndex M)*(ε/C/r^(slowIndex M)) = ε := by field_simp
  rw [he,Real.rpow_one] at ht
  have ht' := (ENNReal.toReal_mono ENNReal.ofReal_ne_top ht).trans_eq
    (ENNReal.toReal_ofReal (by positivity))
  rw [mul_assoc (2:ℝ)]
  refine (measureReal_mono ?_).trans (ht'.trans
    (mul_le_mul_of_nonneg_left (hk' _ hr) (by norm_num)))
  intro ω hω
  exact le_of_not_gt fun he => hω fun x y hx hy => (hs ω x y hx hy).trans he.le

theorem slowRecord_short_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (B : ℝ) (hε : 0 < ε) (hδ : 0 < δ) :
    ∀ᶠ k in atTop, ∀ᶠ j in atTop, ∀ (t u : ℝ), u-t ∈ Icc (meshTime k) (2*meshTime k) →
      μ.real {ω | ¬ HasWindowBound (slowField f σ L M j ω) t u B ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slow_cell_failure hμ hrad hf hσ ha hb hX h hε
  obtain ⟨R,hR⟩ := exists_nat_ge B
  filter_upwards [slow_mesh_tail R hC hδ,eventually_ge_atTop 1] with k hk hk'
  obtain ⟨H,hH⟩ := windowPoint_bound R k
  filter_upwards [hh k hk' H] with j hj
  intro t u htu
  refine (mesh_failure (D := slowField f σ L M j) hk' hR ?_).trans hk
  exact fun i l => hj t u htu _ _ (hH i) (hH l)

end FPP3
