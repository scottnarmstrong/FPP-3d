module

public import FPP3.Braids.IndexedPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Absorbing the random change of units in a deterministic power
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


theorem powerBound_pairMesh (hf : PowerBound f) (C : ℝ) (hα : 0 ≤ α) :
    PowerBound (fun t => pairMesh C α (f t)) :=
  ((powerBound_const (by positivity)).mul (hf.pow 3)).mul (hf.rpow hα)

theorem pairMesh_mono (C : ℝ) (hα : 0 ≤ α) (hs : 0 ≤ s) (hst : s ≤ t) :
    pairMesh C α s ≤ pairMesh C α t := by
  have ht := hs.trans hst
  unfold pairMesh
  gcongr

theorem pairMesh_threshold (C : ℝ) (hα : 0 ≤ α) (hD : 0 < D) (hγ : 0 < γ) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ s : ℝ in atTop, ∀ t : ℝ, s ≤ t → t ≤ D*(s^3)^γ →
      ∀ δ : ℝ, 0 ≤ δ → δ ≤ 1/s^r → δ * pairMesh C α t ≤ 1 := by
  have hp := (powerBound_const hD.le).mul ((powerBound_id.pow 3).rpow hγ.le)
  obtain ⟨r,hr,h⟩ := powerBound_pairMesh hp C hα
  refine ⟨r+1,by positivity,?_⟩
  filter_upwards [h,eventually_ge_atTop (1:ℝ)] with s h' hs
  intro t hst ht δ hδ hδ'
  have ht' := zero_le_one.trans (hs.trans hst)
  have he : pairMesh C α t ≤ s^(r+1) :=
    (pairMesh_mono C hα ht' ht).trans (h'.2.trans
      (Real.rpow_le_rpow_of_exponent_le hs (by linarith)))
  exact (mul_le_mul_of_nonneg_left he hδ).trans
    ((le_div_iff₀ (by positivity)).mp hδ')

theorem record_pair_power (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hab : a < b)
    (hB : 0 ≤ B) (D : ℝ) :
    ∃ r : ℝ, 0 < r ∧ ∀ M : ℝ, 0 ≤ M → ∀ᶠ s : ℝ in atTop,
    ∀ δ : ℝ, 0 ≤ δ → δ ≤ 1/s^r →
    ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      (fieldPairLaw ν).real (closePair a b B D δ) ≤ 1/s^M := by
  obtain ⟨C,Z,γ,hC,hZ,hγ,hi⟩ := indexed_record hρ hr
  obtain ⟨α,hα,hp⟩ := indexed_pair hρ hr hab hB D hC
  obtain ⟨r,hr',hm⟩ := pairMesh_threshold C hα hZ hγ
  refine ⟨r,hr',?_⟩
  intro M hM
  obtain ⟨L,hL⟩ := eventually_atTop.mp (hp M hM)
  filter_upwards [eventually_ge_atTop L,eventually_ge_atTop (1:ℝ),hm] with s hls hs hh
  intro δ hδ hδ' ν hν
  obtain ⟨u,hu,W,Q,hW,hQ,hl,hk,hu',hq,hw,hν'⟩ := hi ν hν s hs
  have h := hL _ (hls.trans hl) ν hν u hu W Q δ rfl hu' hW hQ hq hw hν' hδ
    (hh _ hl hk δ hδ hδ')
  exact h.trans (one_div_le_one_div_of_le (by positivity)
    (Real.rpow_le_rpow (by positivity) hl hM))

end FPP3
