module

public import FPP3.Braids.EarlyModulus
public import FPP3.Braids.EndpointModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One modulus in probability for every record index
-/

public section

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
variable {η v t' u' : ℝ}
variable {η' : ℝ}

theorem endpoint_modulus_mono {D : BraidCost} (h : HasEndpointModulus D t u t' u' B η ε) (hη : η' ≤ η) :
    HasEndpointModulus D t u t' u' B η' ε :=
  fun x y p q hx hy hp hq hxp hyq => h x y p q hx hy hp hq (hxp.trans hη) (hyq.trans hη)

theorem finite_slopes (K : ℕ → ℝ) (hK : ∀ j, 0 < K j) (N : ℕ)
    (hη : 0 < η) (hε : 0 < ε) :
    ∃ η' : ℝ, 0 < η' ∧ η' ≤ η ∧ ∀ j < N, K j * η' ≤ ε := by
  let L := 1 + ∑ j ∈ Finset.range N, K j
  have hp : 0 ≤ ∑ j ∈ Finset.range N, K j := Finset.sum_nonneg fun j _ => (hK j).le
  have hl : 0 < L := add_pos_of_pos_of_nonneg zero_lt_one hp
  refine ⟨min η (ε/L),lt_min hη (div_pos hε hl),min_le_left _ _,?_⟩
  intro j hj
  have hh : K j ≤ L := by
    have hu := Finset.single_le_sum (f := K) (fun k _ => (hK k).le)
      (Finset.mem_range.mpr hj)
    exact hu.trans (le_add_of_nonneg_left zero_le_one)
  exact (mul_le_mul hh (min_le_right _ _) (lt_min hη (div_pos hε hl)).le hl.le).trans_eq
    (mul_div_cancel₀ _ hl.ne')

theorem record_uniform_modulus (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ j : ℕ, ∀ t u t' u' : ℝ,
      u-t ∈ Icc c d → u'-t' ∈ Icc c d → |t-t'| ≤ η → |u-u'| ≤ η →
      μ.real {ω | ¬ HasEndpointModulus (recordField f σ L M j ω) t u t' u' B η ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨η,hη,hh⟩ := record_endpoint_modulus hμ hrad hf hσ ha hb hX h hc hd hB hε hδ
  obtain ⟨N,hN⟩ := eventually_atTop.mp hh
  have hb₀ := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hk (j : ℕ) : 0 < earlySlope (L j) (recordScale M j (L j)) (recordWidth M j (L j)) b :=
    earlySlope_pos (critical_length_pos h j) (recordScale_pos h.1 j (critical_length_pos h j))
      (recordWidth_pos h.1 j (critical_length_pos h j)) hb₀
  obtain ⟨η',hη',hle,hk'⟩ := finite_slopes _ hk N hη hε
  refine ⟨η',hη',?_⟩
  intro j t u t' u' htu htu' ht hu
  rcases le_or_gt N j with hj|hj
  · refine (measureReal_mono ?_).trans (hN j hj t u t' u' htu htu' (ht.trans hle) (hu.trans hle))
    exact fun _ hω hg => hω (endpoint_modulus_mono hg hle)
  have hl := critical_length_pos h j
  have he (ω : WhiteNoiseConfig (Pt 2)) : HasEndpointModulus (recordField f σ L M j ω) t u t' u' B η' ε := by
    have hm : Measurable (convolutionDensity f σ ω) :=
      (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
    exact early_modulus hm hb₀ (fun _ => (hb _).2) hl (recordScale_pos h.1 j hl)
      (recordWidth_pos h.1 j hl) ht hu (hk' j hj) B
  simp only [he,not_true_eq_false,Set.ofPred_false,measureReal_empty]
  exact hδ.le

end FPP3
