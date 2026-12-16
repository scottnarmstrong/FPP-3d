module

public import FPP3.Slow.PowerRecords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Increasing the power in a fixed record window

Two successive gains by a factor of three halves give a gain by more than two.
The window is squared, but it is still common to all the laws.

If raising the power loses a factor of at most 4/3 on the window,
a doubling still gains a factor of 3/2. Maximize the new ratio over
the interval reached so far and repeat at that record.
-/

public section

open Set Real Filter
open scoped Topology

namespace FPP3

variable {Q : ℝ → ℝ} {D B α β ρ u v : ℝ}

theorem slightly_larger_power (hD : 1 ≤ D) (α : ℝ) :
    ∃ β : ℝ, α < β ∧ D^(β-α) ≤ 4/3 := by
  have hc : ContinuousAt (fun t : ℝ => D^(t-α)) α :=
    (Real.continuousAt_const_rpow (zero_lt_one.trans_le hD).ne').comp
      (continuousAt_id.sub continuousAt_const)
  have he : D^(α-α) < (4:ℝ)/3 := by rw [sub_self,Real.rpow_zero]; norm_num
  have ht := (hc.eventually (gt_mem_nhds he)).filter_mono (nhdsWithin_le_nhds
    (s := Ioi α))
  obtain ⟨β,hβ,hh⟩ := ((show ∀ᶠ x in 𝓝[>] α, α < x from self_mem_nhdsWithin).and ht).exists
  exact ⟨β,hβ,le_of_lt hh⟩

theorem gain_relax (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t) (hα : α < β) (hD : D^(β-α) ≤ 4/3)
    (hu : 1 ≤ u) (hv : v ∈ Icc u (D*u))
    (h : powerRatio Q β v ≤ 3/2 * powerRatio Q β u) :
    powerRatio Q α v ≤ 2 * powerRatio Q α u := by
  have hu₀ := zero_lt_one.trans_le hu
  have hv₀ := hu₀.trans_le hv.1
  have hp := powerRatio_pos (hQ u hu) hu β
  have ht := (Real.rpow_le_rpow (div_pos hv₀ hu₀).le
    ((div_le_iff₀ hu₀).mpr hv.2) (sub_pos.mpr hα).le).trans hD
  rw [Real.div_rpow hv₀.le hu₀.le,div_le_iff₀ (Real.rpow_pos_of_pos hu₀ _)] at ht
  rw [powerRatio_shift Q α β hv₀,powerRatio_shift Q α β hu₀]
  exact (mul_le_mul h ht (Real.rpow_pos_of_pos hv₀ _).le
    (by positivity)).trans_eq (by ring)

theorem gain_twice (hc : ContinuousOn Q (Ici 1)) (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t)
    (hr : ρ ≤ α) (hα : α < β) (hD : D^(β-α) ≤ 4/3) (hd : 1 ≤ D)
    (hgain : ∀ u, PowerRecord Q ρ u → B ≤ powerRatio Q ρ u →
      ¬ ∀ t ∈ Icc u (D*u), powerRatio Q α t ≤ 2 * powerRatio Q α u) :
    ∀ u, PowerRecord Q ρ u → B ≤ powerRatio Q ρ u →
      ¬ ∀ t ∈ Icc u (D^2*u), powerRatio Q β t ≤ 2 * powerRatio Q β u := by
  intro u hu hb hf
  have hd' := zero_le_one.trans hd
  have hp := powerRatio_pos (hQ u hu.1) hu.1 β
  obtain ⟨v,hv,hm⟩ := powerRatio_peak hc β hu.1
    (le_mul_of_one_le_left (zero_le_one.trans hu.1) hd)
  have hrec := hu.extend (hQ _ (hu.1.trans hv.1)) hv.1 (hr.trans hα.le)
    (fun s hs => hm _ ⟨hs.1,hs.2.trans hv.2⟩)
  have he : 3/2 * powerRatio Q β u < powerRatio Q β v :=
    lt_of_not_ge fun h => hgain u hu hb fun t ht =>
      gain_relax hQ hα hD hu.1 ht ((hm t ht).trans h)
  refine hgain v hrec (hb.trans (hrec.2 _ ⟨hu.1,hv.1⟩)) fun t ht =>
    gain_relax hQ hα hD hrec.1 ht ?_
  have hle : t ≤ D^2*u := by
    rw [sq,mul_assoc]
    exact ht.2.trans (mul_le_mul_of_nonneg_left hv.2 hd')
  linarith only [hf t ⟨hv.1.trans ht.1,hle⟩,hp,he]

end FPP3
