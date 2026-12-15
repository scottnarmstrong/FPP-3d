module

public import FPP3.Prism.AdjacentBlockEnergy
public import FPP3.Prism.ProfileSupport
public import FPP3.Prism.ReferenceAdjacent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Off-strip first coefficients of adjacent normalized prices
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
variable {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {β : Finset ι}
    {L : ℝ}

theorem adjacent_age_strips [DecidableEq ι] (C : ι → Pt 2) (t : ℝ) (hv : v ≤ h) (hh : h ≤ R) :
    ageStrip C t v h ∪ ageStrip C t h R = ageStrip C t v R ∧
      Disjoint (ageStrip C t v h) (ageStrip C t h R) := by
  constructor
  · ext i
    rw [Finset.mem_union,mem_ageStrip,mem_ageStrip,mem_ageStrip]
    exact ⟨fun x => x.elim (fun a => ⟨a.1,a.2.trans_le hh⟩) (fun b => ⟨hv.trans b.1,b.2⟩),
      fun x => (lt_or_ge (t-Pt.lon (C i)) h).imp (fun a => ⟨x.1,a⟩) (fun b => ⟨b,x.2⟩)⟩
  exact Finset.disjoint_left.mpr fun _ hi hj =>
    (mem_ageStrip.mp hi).2.not_ge (mem_ageStrip.mp hj).1

theorem profileIncrement_double (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p v h R r : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    profileIncrement U C p v R (2*r) f σ Q δ W c u t d w =
      fun x => (profileIncrement U C p v h r f σ Q δ W c u t d w x +
        profileIncrement U C p h R r f σ Q δ W c u t d w x) / √2 := by
  rw [profileIncrement_reference,profileIncrement_reference,profileIncrement_reference]
  exact funext fun x => referenceChange_double U C p (t+10) (t-v) (t-h) (t-R) r
    f σ Q δ W c u t d _ x

theorem profileIncrement_off_strip (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hD : ∀ t, |deriv σ t| ≤ D) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hp : 0 < p) (hr : W ≤ 4*r) (hv : 0 ≤ v) (hv' : v ≤ h) (hh : h ≤ R) (hR : R ≤ 4*r)
    (t : ℝ) (u : ℝ) (d : CrossingRecord N J) (w : WhiteNoiseConfig (Pt 2)) :
    blockEnergy (ageStrip C t v h) (profileIncrement U C p h R r f σ Q δ W c u t d w) ≤
      (((π/2)^2 * stripEnergy f a b c D 4 / 2) * (√(p*r)/Q))^2 := by
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hu' := profileIncrement_lip hf hσ ha hb hU hu hD hc hW hQ hδ hδ' hp hr
    (hv.trans hv') hh hR u d w (t := t)
  refine blockEnergy_splice (S := {i | t-h < Pt.lon (C i)}) ?_ (by positivity) hu' ?_
  · intro i hi
    have hi' := (mem_ageStrip.mp hi).2
    exact show t-h < Pt.lon (C i) by linarith only [hi']
  intro x
  rw [profileIncrement_reference]
  exact referenceChange_conditional_mean hf hσ ha hb hU hu hD hc hW hQ hδ hδ'
    hp (sub_le_sub_left hh t) (by linarith only [hv,hv'] : t-h ≤ t+10) hr
    (sub_le_sub_left hR t) u d _ x

end FPP3
