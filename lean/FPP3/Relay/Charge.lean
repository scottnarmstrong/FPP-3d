module

public import FPP3.Relay.Crossing
public import FPP3.Relay.Tangent
import Mathlib.Tactic.Ring

/-!
# Integral bound for the envelope of the tail tests

At a fixed level the crossing events partition the output tail. On each
event the linear test can be evaluated after conditioning on its record.
Integration over levels then contributes the full width of that record.
-/

@[expose] public section

open MeasureTheory Set Real Filter

namespace FPP3

variable {Ω : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] {μ : Measure Ω}
  {N : ℕ} {a b H s M q : ℝ} {f g : Ω → ℝ} {S : Set Ω} (r : RelayRecords μ N H)

/-- Maximum of the eight tests and zero, conditional on record `j`. -/
noncomputable def RelayRecords.cap (M q : ℝ) (f g : Ω → ℝ) (j : Fin N) (ω : Ω) : ℝ :=
  relayCap M q (μ[f | r.past j] ω) (μ[g | r.past j] ω)

/-- Total cost of the tests at level `s`. -/
noncomputable def RelayRecords.charge (a b M q : ℝ) (f g : Ω → ℝ) (s : ℝ) : ℝ :=
  ∑ j : Fin N, ∫ ω in r.crossing a b g j s, r.cap M q f g j ω ∂μ

theorem RelayRecords.charge_nonneg (a b M q : ℝ) (f g : Ω → ℝ) (s : ℝ) :
    0 ≤ r.charge a b M q f g s :=
  Finset.sum_nonneg fun _ _ => integral_nonneg fun _ => le_max_left _ _

variable [IsFiniteMeasure μ]

theorem relayTangent_integral (hM : 0 ≤ M) (hq : 0 ≤ q) (hm : m ≤ mΩ)
    (hf : RelayBound μ f 1) (hg : RelayBound μ g 1) (hS : MeasurableSet[m] S) (i : Fin 8) :
    relayTangent M q i (∫ ω in S, f ω ∂μ) (∫ ω in S, g ω ∂μ) ≤
      ∫ ω in S, relayCap M q (μ[f | m] ω) (μ[g | m] ω) ∂μ := by
  have hi : Integrable (μ[f | m]) (μ.restrict S) := integrable_condExp.integrableOn
  have hj : Integrable (μ[g | m]) (μ.restrict S) := integrable_condExp.integrableOn
  rw [← setIntegral_condExp hm hf.integrable hS, ← setIntegral_condExp hm hg.integrable hS,
    relayTangent, ← integral_const_mul, ← integral_const_mul,
    ← integral_sub (hi.const_mul _) (hj.const_mul _)]
  refine integral_mono ((hi.const_mul _).sub (hj.const_mul _))
    (relayBound_cap hM hq (hf.cond hm) (hg.cond hm)).integrable.integrableOn ?_
  exact fun ω => relayTangent_le_cap M q _ _ i

theorem RelayRecords.charge_tangent (hM : 0 ≤ M) (hq : 0 ≤ q)
    (w : RelayWindow N a b) (hf : RelayBound μ f 1) (hg : RelayBound μ g 1)
    (hs : 0 < s) (i : Fin 8) :
    relayTangent M q i (∫ ω in {ω | s ≤ r.level a b g ω}, f ω ∂μ)
      (∫ ω in {ω | s ≤ r.level a b g ω}, g ω ∂μ) ≤ r.charge a b M q f g s := by
  rw [← r.sum_crossing w hg hf.integrable hs, ← r.sum_crossing w hg hg.integrable hs,
    relayTangent, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
  exact Finset.sum_le_sum fun j _ => relayTangent_integral hM hq (r.le j) hf hg
    (r.crossing_meas a b g j s) i

theorem RelayRecords.cap_bound (hM : 0 ≤ M) (hq : 0 ≤ q)
    (hf : RelayBound μ f 1) (hg : RelayBound μ g 1) (j : Fin N) :
    RelayBound μ (r.cap M q f g j) (q * 64) :=
  relayBound_cap hM hq (hf.cond (r.le j)) (hg.cond (r.le j))

theorem RelayRecords.cap_weight (hM : 0 ≤ M) (hq : 0 ≤ q)
    (hf : RelayBound μ f 1) (hg : RelayBound μ g 1) (j : Fin N) :
    M * (∫ ω, r.cap M q f g j ω * r.weight j g ω ∂μ) ≤
      ∫ ω, f ω * r.weight j f ω ∂μ := by
  rw [r.integral_weight j hf, ← integral_const_mul]
  have hi := ((r.cap_bound hM hq hf hg j).mul (r.weight_bound j hg)).integrable
  refine integral_mono_ae (hi.const_mul _)
    ((r.density_bound j).mul (hf.cond (r.le j)).sq).integrable ?_
  filter_upwards [r.pos j] with ω hd
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left
    (relayCap_square M q (μ[f | r.past j] ω) (μ[g | r.past j] ω)) hd.le)
  unfold RelayRecords.weight RelayRecords.cap
  ring

theorem RelayRecords.integral_charge (hM : 0 ≤ M) (hq : 0 ≤ q)
    (w : RelayWindow N a b) (hf : RelayBound μ f 1) (hg : RelayBound μ g 1) :
    IntegrableOn (r.charge a b M q f g) (Ioc 0 (b - a)) ∧
      M * (∫ s in Ioc 0 (b - a), r.charge a b M q f g s) ≤ r.budget a b f := by
  have he (j : Fin N) := r.integral_crossing w hg (r.cap_bound hM hq hf hg j).integrable j
  unfold RelayRecords.charge
  refine ⟨integrable_finsetSum _ (fun j _ => (he j).1), ?_⟩
  rw [integral_finsetSum _ (fun j _ => (he j).1), Finset.mul_sum]
  refine Finset.sum_le_sum fun j _ => ?_
  rw [(he j).2, mul_left_comm M]
  exact mul_le_mul_of_nonneg_left (r.cap_weight hM hq hf hg j) (relayLength_nonneg _ _ _)

end FPP3
