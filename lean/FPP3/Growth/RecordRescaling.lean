module

public import FPP3.Slow.PowerRecords
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# From a record to an arbitrary starting point

For a continuous radius Q write Rᵦ(t) = Q(t) / t^β. A maximum of Rᵦ
after a ρ-record is a ρ-record if ρ ≤ β. The past-window obstruction
therefore bounds the distance from the given record to this maximum.
-/

public section

open Real Set Filter

namespace FPP3

variable {Q F : ℝ → ℝ} {a b d ρ α β m n u D : ℝ}

theorem upper_peak_location {Q : ℝ → ℝ} {β B : ℝ}
    (hc : ContinuousOn Q (Ici 1)) (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t)
    (hρ : ρ ≤ β) (hD : 1 < D)
    (hno : ∀ u, PowerRecord Q ρ u → B ≤ powerRatio Q ρ u →
      ¬ ∀ t, t ≤ u → u ≤ D*t → powerRatio Q β t ≤ powerRatio Q β u)
    (hu : PowerRecord Q ρ u) (hh : B ≤ powerRatio Q ρ u) (hn : u ≤ n) :
    ∃ t ∈ Icc u (D*u), powerRatio Q β n ≤ powerRatio Q β t := by
  obtain ⟨v,hv,he⟩ := powerRatio_peak hc β hu.1 hn
  refine ⟨v,⟨hv.1,?_⟩,he n (right_mem_Icc.mpr hn)⟩
  have hm := hu.extend (hQ _ (hu.1.trans hv.1)) hv.1 hρ
    (fun s hs => he _ ⟨hs.1,hs.2.trans hv.2⟩)
  by_contra! h
  apply hno _ hm (hh.trans (hm.2 _ ⟨hu.1,hv.1⟩))
  intro t ht ht'
  have hu' := (mul_lt_mul_iff_right₀ (zero_lt_one.trans hD)).mp (h.trans_le ht')
  exact he _ ⟨hu'.le,ht.trans hv.2⟩

theorem powerRatio_rescale (Q : ℝ → ℝ) (α : ℝ) (hu : 0 < u) (hn : 0 < n) :
    powerRatio Q α u * n^α = (n/u)^α * Q u := by
  rw [powerRatio, Real.div_rpow hn.le hu.le]
  have hp := Real.rpow_pos_of_pos hu α
  field_simp

/-- At a maximizing point u for the small power, the lower estimate forces
m/u to be bounded. This converts the upper bound based at u to one based at m. -/
theorem power_upper_from_record (hQ : 0 < Q u)
    (hu : 0 < u) (hum : u ≤ m) (hmn : m ≤ n)
    (ha : 0 < a) (hb : 1 ≤ b) (hd : 1 ≤ d)
    (hρ : 0 < ρ) (hr : ρ < α) (hβ : β < 1/3)
    (hpow : √2 / a < d^(α-ρ))
    (hfm : F m ≤ √2 * Q m) (hfn : F n ≤ √2 * Q n)
    (hrec : powerRatio Q ρ m ≤ powerRatio Q ρ u)
    (hlo : a * powerRatio Q α u * m^α ≤ F m)
    (hup : powerRatio Q β n ≤ b * powerRatio Q β u) :
    F n ≤ (√2 * b * d / a) * (n/m)^β * F m := by
  have hm := hu.trans_le hum
  have hn := hm.trans_le hmn
  have hx : 1 ≤ m/u := (one_le_div hu).mpr hum
  have hx' := zero_lt_one.trans_le hx
  have hc : Q m ≤ (m/u)^ρ * Q u := by
    rw [← powerRatio_rescale _ _ hu hm]
    exact (div_le_iff₀ (Real.rpow_pos_of_pos hm _)).mp hrec
  rw [mul_assoc, powerRatio_rescale _ _ hu hm] at hlo
  have hratio : (m/u)^(α-ρ) ≤ √2/a := by
    rw [Real.rpow_sub hx',div_le_div_iff₀ (Real.rpow_pos_of_pos hx' _) ha]
    apply (mul_le_mul_iff_left₀ hQ).mp
    convert hlo.trans (hfm.trans (mul_le_mul_of_nonneg_left hc (Real.sqrt_nonneg _))) using 1 <;> ring
  have hmd : m/u < d :=
    lt_of_not_ge fun h => hpow.not_ge ((Real.rpow_le_rpow
      (zero_le_one.trans hd) h (sub_pos.mpr hr).le).trans hratio)
  have hβ' : (m/u)^β ≤ d :=
    (Real.rpow_le_rpow_of_exponent_le hx (hβ.le.trans (by norm_num : (1:ℝ)/3 ≤ 1))).trans
      ((Real.rpow_one _).le.trans hmd.le)
  have hcomp : Q u ≤ F m / a := by
    rw [le_div_iff₀ ha, mul_comm]
    exact (mul_le_mul_of_nonneg_left
      (le_mul_of_one_le_left hQ.le (Real.one_le_rpow hx (hρ.trans hr).le)) ha.le).trans hlo
  have hub := (div_le_iff₀ (Real.rpow_pos_of_pos hn β)).mp hup
  rw [mul_assoc,powerRatio_rescale _ _ hu hn] at hub
  have hnp : 0 < (n/m)^β := Real.rpow_pos_of_pos (div_pos hn hm) _
  have hb' := zero_lt_one.trans_le hb
  calc
    F n ≤ √2 * (b * ((n/u)^β * Q u)) :=
      hfn.trans (mul_le_mul_of_nonneg_left hub (Real.sqrt_nonneg _))
    _ = √2 * b * (n/m)^β * ((m/u)^β * Q u) := by
      rw [show n/u = n/m * (m/u) by field_simp,
        Real.mul_rpow (div_pos hn hm).le hx'.le]
      ring
    _ ≤ √2 * b * (n/m)^β * (d * (F m / a)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul hβ' hcomp hQ.le (zero_le_one.trans hd)) (by positivity)
    _ = _ := by ring

end FPP3
