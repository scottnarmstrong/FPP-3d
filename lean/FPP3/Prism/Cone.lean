module

public import FPP3.Prism.Remaining
public import FPP3.Prism.Aligned
import Mathlib.Tactic.Linarith

/-!
# Restricted paths to an arrival plane

The parameter R in ConeArc is the length to be appended after this
piece. Keeping this length explicit makes the cone restriction stable
under cuts and extensions.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

def coneAllowance (d W L : ℝ) (x : Pt 2) (r : ℝ) : Prop :=
  Pt.lon x ≤ d + 4 ∧ r ≤ L * (d - Pt.lon x + 2 * W)

def ConeArc (d W L : ℝ) (γ : RectifiableCurve (Pt 2)) (R : ℝ) : Prop :=
  ∀ t ∈ Icc (0 : ℝ) 1, coneAllowance d W L (γ.toFun t) (remainingLength γ t + R)

def ConePath (W L : ℝ) (y : Pt 2) (γ : RectifiableCurve (Pt 2)) : Prop :=
  γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧ ConeArc (Pt.lon y) W L γ 0

variable {γ δ : RectifiableCurve (Pt 2)} {d d' W L R R' a b : ℝ} {x y : Pt 2}

theorem coneAllowance_mono (h : coneAllowance d W L x R) (hr : R' ≤ R) :
    coneAllowance d W L x R' := ⟨h.1, hr.trans h.2⟩

theorem coneArc_advance (h : ConeArc d W L γ R) (hd : d ≤ d') (hr : R' ≤ R + L * (d' - d)) :
    ConeArc d' W L γ R' := by
  intro t ht
  obtain ⟨h₁, h₂⟩ := h t ht
  exact ⟨by linarith, by linarith⟩

theorem coneArc_subarc (h : ConeArc d W L γ R) (ha : 0 ≤ a) (hab : a ≤ b) (hb : b ≤ 1)
    (hr : R' ≤ remainingLength γ b + R) : ConeArc d W L (γ.subcurve a b ha hab hb) R' := by
  intro t ht
  have hp := Icc_subset_Icc ha hb (subParam_mapsTo hab ht)
  refine coneAllowance_mono (h _ hp) ?_
  rw [remaining_subarc _ _ _ _ ht]
  unfold remainingLength at hr ⊢
  linarith

theorem coneArc_concat (hend : γ.toFun 1 = δ.toFun 0)
    (hγ : ConeArc d W L γ (δ.length.toReal + R)) (hδ : ConeArc d W L δ R) :
    ConeArc d W L (γ.concat δ hend) R := by
  intro t ht
  change coneAllowance d W L (γ.concatFun δ t)
    ((γ.concat δ hend).length.toReal - (γ.concat δ hend).cumulativeLength t + R)
  rw [concat_length]
  rcases le_total t (1 / 2) with hl|hr
  · have hu : 2 * t ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.1], by linarith⟩
    rw [γ.concatFun_left δ hl, γ.clamped_eq hu, concat_length_left γ δ hend ⟨ht.1, hl⟩]
    refine coneAllowance_mono (hγ _ hu) ?_
    unfold remainingLength
    linarith
  have hu : 2 * t - 1 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [ht.2]⟩
  rw [γ.concatFun_right δ hend hr, δ.clamped_eq hu, concat_length_right γ δ hend ⟨hr, ht.2⟩]
  refine coneAllowance_mono (hδ _ hu) ?_
  unfold remainingLength
  linarith

theorem conePath_length (h : ConePath W L y γ) :
    γ.length.toReal ≤ L * (Pt.lon y + 2 * W) := by
  have hh := (h.2.2 0 (by simp)).2
  rwa [h.1, Pt.lon_zero, sub_zero, remaining_zero, add_zero] at hh

theorem conePath_extend (h : ConePath W L x γ) (h0 : δ.toFun 0 = x) (h1 : δ.toFun 1 = y)
    (hd : Pt.lon x ≤ Pt.lon y) (hl : δ.length.toReal ≤ L * (Pt.lon y - Pt.lon x))
    (hδ : ConeArc (Pt.lon y) W L δ 0) : ConePath W L y (γ.concat δ (h.2.1.trans h0.symm)) := by
  refine ⟨(γ.concat_start _ _).trans h.1, (γ.concat_end _ _).trans h1,
    coneArc_concat _ (coneArc_advance h.2.2 hd ?_) hδ⟩
  simpa using hl

end FPP3
