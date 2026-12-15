module

public import FPP3.Braids.MeshTime
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A tail estimate for the correction on a single pair of cells
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}

def HasCellBound (D : BraidCost) (t u : ℝ) (p q : BraidSpace) (r ε : ℝ) : Prop :=
  ∀ x y, dist x p ≤ r → dist y q ≤ r → |fieldCorrection D t u x y| ≤ ε

theorem cell_error_tail [IsProbabilityMeasure P] {U : Ω → ℝ}
    (hk : 1 ≤ k) (hC : 0 < C) (hε : 0 < ε)
    (hU : IsOs P 1 (C*(k:ℝ)⁻¹) U) :
    P.real {ω | ε ≤ U ω} ≤ 2*exp (-(ε/C)*(k:ℝ)) := by
  have hp : (0:ℝ) < k := by exact_mod_cast hk
  have hh := measure_ge_le_of_isOs hU zero_lt_one (by positivity)
    (by positivity : 0 ≤ ε/C*(k:ℝ))
  have he : C*(k:ℝ)⁻¹ * (ε/C*(k:ℝ)) = ε := by field_simp
  rw [he,rpow_one,← neg_mul] at hh
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hh).trans_eq (ENNReal.toReal_ofReal (by positivity))

theorem cell_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ k : ℕ, 1 ≤ k → ∀ B : ℝ,
      ∀ᶠ j in atTop, ∀ (t u : ℝ), u-t ∈ Icc (meshTime k) (2*meshTime k) →
      ∀ p q : BraidSpace, ‖p‖ ≤ B → ‖q‖ ≤ B →
        μ.real {ω | ¬ HasCellBound (recordField f σ L M j ω) t u p q (meshRadius k) ε} ≤ 2*exp (-(ε/C)*(k:ℝ)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := cell_correction hμ hrad hf hσ ha hb hX h
  refine ⟨C,hC,?_⟩
  intro k hk B
  filter_upwards [hh _ (meshTime_pos hk) (meshTime_le_one hk) B] with j hj
  intro t u htu p q hp hq
  obtain ⟨U,hU,_,hs⟩ := hj t u p q htu hp hq
  rw [meshTime_scale] at hU
  rw [meshTime_width] at hs
  refine (measureReal_mono ?_).trans (cell_error_tail hk hC hε hU)
  intro ω hω
  exact le_of_not_gt fun he => hω fun x y hx hy => (hs ω x y hx hy).trans he.le

end FPP3
