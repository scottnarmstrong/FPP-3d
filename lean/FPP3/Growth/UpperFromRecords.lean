module

public import FPP3.Growth.RecordRescaling

/-!
# Transport of a bounded jump at records to arbitrary pairs of distances
-/

public section

open Real Set Filter

namespace FPP3

variable {u t A D ρ α : ℝ} {Q F : ℝ → ℝ} {β B Z c k r N : ℝ}

theorem bounded_record_price (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t)
    (hu : 1 ≤ u) (hut : u ≤ t) (htk : t ≤ k*u)
    (hβ : 0 ≤ β) (hα : 0 ≤ α) (hc : 0 < c) (hZ : 1 ≤ Z)
    (hlo : c * powerRatio Q α t * (k*u)^α ≤ F (k*u))
    (hhi : F (k*u) ≤ √2 * Q (k*u)) (hj : Q (k*u) ≤ Z * Q u) :
    powerRatio Q β t ≤ max 1 (√2 * Z / c) * powerRatio Q β u := by
  have hu₀ := zero_lt_one.trans_le hu
  have ht := hu.trans hut
  have ht₀ := zero_lt_one.trans_le ht
  have ht' := ht₀.trans_le htk
  have hQ' := zero_lt_one.trans_le (hQ t ht)
  have hQ₀ := zero_lt_one.trans_le (hQ u hu)
  have hp := Real.one_le_rpow ((one_le_div ht₀).mpr htk) hα
  have hZ₀ := zero_lt_one.trans_le hZ
  let A := max 1 (√2 * Z / c)
  have hA : 0 < A := zero_lt_one.trans_le (le_max_left _ _)
  have hmm : Q t ≤ A * Q u := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_max_right _ _) hQ₀.le)
    rw [div_mul_eq_mul_div,le_div_iff₀ hc,mul_comm]
    rw [mul_assoc,powerRatio_rescale Q _ ht₀ ht'] at hlo
    exact (mul_le_mul_of_nonneg_left (le_mul_of_one_le_left hQ'.le hp) hc.le).trans
      (hlo.trans (hhi.trans ((mul_le_mul_of_nonneg_left hj (Real.sqrt_nonneg _)).trans_eq
        (mul_assoc _ _ _).symm)))
  rw [powerRatio,powerRatio,← mul_div_assoc]
  exact div_le_div₀ (mul_pos hA hQ₀).le hmm (Real.rpow_pos_of_pos hu₀ _)
    (Real.rpow_le_rpow hu₀.le hut hβ)

theorem upper_from_window (hcQ : ContinuousOn Q (Ici 1))
    (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t) (hg : Tendsto (powerRatio Q ρ) atTop atTop)
    (hf : ∀ t, 1 ≤ t → F t ≤ √2 * Q t)
    (hρ : 0 < ρ) (hr : ρ < α) (hρβ : ρ ≤ β) (hβ : β < 1/3)
    (hc : 0 < c) (hd : 1 ≤ r) (hpow : √2/c < r^(α-ρ))
    (hD : 1 < D) (hk : D ≤ k) (hZ : 1 ≤ Z)
    (hN : 1 ≤ N)
    (hlo : ∀ n : ℝ, N ≤ n → ∀ t ∈ Icc 1 n, c * powerRatio Q α t * n^α ≤ F n)
    (hno : ∀ u, PowerRecord Q ρ u → B ≤ powerRatio Q ρ u →
      ¬ ∀ t, t ≤ u → u ≤ D*t → powerRatio Q β t ≤ powerRatio Q β u)
    (hj : ∀ u, PowerRecord Q ρ u → A ≤ powerRatio Q ρ u → Q (k*u) ≤ Z * Q u) :
    ∃ M : ℝ, N ≤ M ∧ ∀ m : ℝ, M ≤ m → ∀ n : ℝ, m ≤ n →
      F n ≤ (√2 * max 1 (√2 * Z / c) * r / c) * (n/m)^β * F m := by
  obtain ⟨z,hz,hz'⟩ := powerRatio_peak hcQ ρ le_rfl hN
  obtain ⟨M,hM⟩ := eventually_atTop.mp
    ((eventually_ge_atTop N).and ((hg.eventually (eventually_ge_atTop B)).and
      ((hg.eventually (eventually_ge_atTop A)).and
      (hg.eventually (eventually_gt_atTop (powerRatio Q ρ z))))))
  refine ⟨M,(hM M le_rfl).1,?_⟩
  intro m hm n hmn
  obtain ⟨hm',hmB,hmA,hmz⟩ := hM m hm
  have hm₁ := hN.trans hm'
  obtain ⟨u,hu,hmax⟩ := powerRatio_peak hcQ ρ le_rfl hm₁
  have hrec : PowerRecord Q ρ u :=
    ⟨hu.1,fun t hv => hmax _ ⟨hv.1,hv.2.trans hu.2⟩⟩
  have htop := hmax m (right_mem_Icc.mpr hm₁)
  have hu' : N ≤ u := le_of_not_gt fun h => (hmz.trans_le htop).not_ge (hz' _ ⟨hu.1,h.le⟩)
  have hu₀ := zero_lt_one.trans_le hu.1
  obtain ⟨t,ht,ht'⟩ := upper_peak_location hcQ hQ hρβ hD hno hrec (hmB.trans htop)
    (hu.2.trans hmn)
  have htk := ht.2.trans (mul_le_mul_of_nonneg_right hk hu₀.le)
  have hNk := hu'.trans (ht.1.trans htk)
  have hup := bounded_record_price hQ hu.1 ht.1 htk (hρ.le.trans hρβ)
    (hρ.trans hr).le hc hZ (hlo _ hNk t ⟨hu.1.trans ht.1,htk⟩)
    (hf _ (hN.trans hNk)) (hj _ hrec (hmA.trans htop))
  exact power_upper_from_record (zero_lt_one.trans_le (hQ u hu.1)) hu₀ hu.2 hmn
    hc (le_max_left _ _) hd hρ hr hβ hpow (hf m hm₁) (hf n (hm₁.trans hmn)) htop
    (hlo m hm' u hu) (ht'.trans hup)

end FPP3
