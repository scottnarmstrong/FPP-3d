module

public import FPP3.Prism.Occupation
public import IsotropicVariance.Paper.Proofs.Classical.NearOptimal

/-!
# Chord bounds for near-minimizing paths

The additive error on every subarc is at most that of the whole path.
We work with the extended costs until the last step, as in the
occupation estimate.
-/

@[expose] public section

open MeasureTheory IsotropicVariance Set
open IsotropicVariance.Infra.Measurability
open scoped ENNReal

namespace FPP3

variable {m : ℕ} {ρ : Pt m → ℝ} {a b ε s t : ℝ} {γ : RectifiableCurve (Pt m)}

def NearCurve (ρ : Pt m → ℝ) (ε : ℝ) (γ : RectifiableCurve (Pt m)) : Prop :=
  γ.cost (fun x => ENNReal.ofReal (ρ x)) ≤
    Infra.Measurability.passageTime (fun x => ENNReal.ofReal (ρ x)) (γ.toFun 0) (γ.toFun 1) +
      ENNReal.ofReal ε

theorem nearCurve_subarc (hρ : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (hγ : NearCurve ρ ε γ) (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    NearCurve ρ ε (γ.subcurve s t hs hst ht) := by
  let q := fun z => ENNReal.ofReal (ρ z)
  have hq : Measurable q := hρ.ennreal_ofReal
  let l := γ.subcurve 0 s le_rfl hs (hst.trans ht)
  let d := γ.subcurve s t hs hst ht
  let r := γ.subcurve t 1 (hs.trans hst) ht le_rfl
  have hf (δ : RectifiableCurve (Pt m)) : δ.cost q ≠ ⊤ :=
    δ.cost_ne_top ENNReal.ofReal_ne_top (fun z => ENNReal.ofReal_le_ofReal (hb z))
  have hl := passageTime_le_cost q l (γ.subcurve_start le_rfl hs (hst.trans ht))
    (γ.subcurve_end le_rfl hs (hst.trans ht))
  have hr := passageTime_le_cost q r (γ.subcurve_start (hs.trans hst) ht le_rfl)
    (γ.subcurve_end (hs.trans hst) ht le_rfl)
  have h := (passageTime_triangle hq (γ.toFun 0) (γ.toFun s) (γ.toFun 1)).trans
    (add_le_add hl ((passageTime_triangle hq (γ.toFun s) (γ.toFun t) (γ.toFun 1)).trans
      (add_le_add le_rfl hr)))
  unfold NearCurve
  rw [RectifiableCurve.subcurve_start, RectifiableCurve.subcurve_end]
  apply ENNReal.le_of_add_le_add_left (hf l)
  apply ENNReal.le_of_add_le_add_right (hf r)
  calc
    l.cost q + d.cost q + r.cost q = γ.cost q := by
      unfold l d r
      rw [γ.cost_subcurve_add hq le_rfl hs hst ht,
        γ.cost_subcurve_add hq le_rfl (hs.trans hst) ht le_rfl,
        Paper.Proofs.Classical.cost_full_subcurve]
    _ ≤ _ := hγ
    _ ≤ _ := add_le_add h (le_refl (ENNReal.ofReal ε))
    _ = _ := by simp only [q, add_assoc, add_comm (ENNReal.ofReal ε)]

/-- Arc length times the ellipticity lower bound cannot exceed chord
length times the upper bound by more than the global cost error. -/
theorem nearCurve_chord (hρ : Measurable ρ) (ha : 0 ≤ a)
    (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε)
    (hγ : NearCurve ρ ε γ) (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    a * (γ.cumulativeLength t - γ.cumulativeLength s) ≤ b * dist (γ.toFun s) (γ.toFun t) + ε := by
  let q := fun z => ENNReal.ofReal (ρ z)
  have hb : 0 ≤ b := ha.trans ((hab 0).1.trans (hab 0).2)
  have hq (z) : q z ≤ ENNReal.ofReal b := ENNReal.ofReal_le_ofReal (hab z).2
  have h := nearCurve_subarc hρ (fun z => (hab z).2) hγ hs hst ht
  unfold NearCurve at h
  rw [RectifiableCurve.subcurve_start, RectifiableCurve.subcurve_end] at h
  have hl := (γ.subcurve s t hs hst ht).mul_length_le_cost
    (fun z => ENNReal.ofReal_le_ofReal (hab z).1)
  rw [γ.length_subcurve, γ.arcLengthMeasure_Icc] at hl
  rw [← ENNReal.ofReal_le_ofReal_iff (add_nonneg (mul_nonneg hb dist_nonneg) hε),
    ENNReal.ofReal_add (mul_nonneg hb dist_nonneg) hε, ENNReal.ofReal_mul ha,
    ENNReal.ofReal_mul hb, ← edist_dist]
  exact hl.trans (h.trans (add_le_add (passageTime_le_edist hq _ _) le_rfl))

theorem dist_le_arc {E : Type*} [MetricSpace E] (γ : RectifiableCurve E)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    dist (γ.toFun s) (γ.toFun t) ≤ γ.cumulativeLength t - γ.cumulativeLength s := by
  have h := (γ.subcurve s t hs hst ht).edist_endpoints_le_length
  rw [RectifiableCurve.subcurve_start, RectifiableCurve.subcurve_end,
    γ.length_subcurve, γ.arcLengthMeasure_Icc, edist_dist,
    ENNReal.ofReal_le_ofReal_iff (sub_nonneg.mpr (γ.monotone_cumulativeLength hst))] at h
  exact h

end FPP3
