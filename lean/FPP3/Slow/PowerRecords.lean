module

public import FPP3.Slow.SlowRecords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting records of a continuous radius
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Q : ℝ → ℝ} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

noncomputable def powerRatio (Q : ℝ → ℝ) (ρ t : ℝ) : ℝ := Q t / t^ρ

def PowerRecord (Q : ℝ → ℝ) (ρ u : ℝ) : Prop :=
  1 ≤ u ∧ ∀ t ∈ Icc 1 u, powerRatio Q ρ t ≤ powerRatio Q ρ u

def LongRecords (Q : ℝ → ℝ) (ρ α : ℝ) : Prop :=
  ∀ A : ℝ, 1 ≤ A → ∃ u, PowerRecord Q ρ u ∧ A ≤ powerRatio Q ρ u ∧
    ∀ t ∈ Icc u (A*u), powerRatio Q α t ≤ 2 * powerRatio Q α u

theorem powerRatio_pos (hQ : 1 ≤ Q t) (ht : 1 ≤ t) (ρ : ℝ) :
    0 < powerRatio Q ρ t :=
  div_pos (zero_lt_one.trans_le hQ) (Real.rpow_pos_of_pos (zero_lt_one.trans_le ht) _)

theorem powerRatio_shift (Q : ℝ → ℝ) (ρ α : ℝ) (ht : 0 < t) :
    powerRatio Q ρ t = powerRatio Q α t * t^(α-ρ) := by
  rw [powerRatio,powerRatio,Real.rpow_sub ht]
  have hp := Real.rpow_pos_of_pos ht α
  field_simp

theorem powerRatio_lower (hQ : 1 ≤ Q t) (ht : 1 ≤ t) (hρα : ρ ≤ α) :
    powerRatio Q α t ≤ powerRatio Q ρ t :=
  div_le_div_of_nonneg_left (zero_le_one.trans hQ)
    (Real.rpow_pos_of_pos (zero_lt_one.trans_le ht) _)
    (Real.rpow_le_rpow_of_exponent_le ht hρα)

theorem powerRatio_le_of_le (hQ : 1 ≤ Q u) (ht : 1 ≤ t) (htu : t ≤ u)
    (hρα : ρ ≤ α) (h : powerRatio Q α t ≤ powerRatio Q α u) :
    powerRatio Q ρ t ≤ powerRatio Q ρ u := by
  have hp := zero_lt_one.trans_le ht
  rw [powerRatio_shift Q ρ α hp,powerRatio_shift Q ρ α (hp.trans_le htu)]
  exact mul_le_mul h (Real.rpow_le_rpow hp.le htu (sub_nonneg.mpr hρα))
    (by positivity) (powerRatio_pos hQ (ht.trans htu) α).le

theorem powerRatio_continuous (hc : ContinuousOn Q (Ici 1)) (ρ : ℝ) :
    ContinuousOn (powerRatio Q ρ) (Ici 1) := by
  exact hc.div (fun t ht => (Real.continuousAt_rpow_const t ρ
    (Or.inl (zero_lt_one.trans_le ht).ne')).continuousWithinAt)
    (fun t ht => (Real.rpow_pos_of_pos (zero_lt_one.trans_le ht) ρ).ne')

theorem powerRatio_peak (hc : ContinuousOn Q (Ici 1)) (ρ : ℝ) (hs : 1 ≤ s) (ht : s ≤ t) :
    ∃ u ∈ Icc s t, ∀ v ∈ Icc s t, powerRatio Q ρ v ≤ powerRatio Q ρ u := by
  obtain ⟨u,hu,hh⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr ht)
    ((powerRatio_continuous hc ρ).mono (show Icc s t ⊆ Ici 1 from fun _ hx => hs.trans hx.1))
  exact ⟨u,hu,fun _ hv => hh hv⟩

theorem PowerRecord.weaken (h : PowerRecord Q α u) (hQ : 1 ≤ Q u) (hρα : ρ ≤ α) :
    PowerRecord Q ρ u :=
  ⟨h.1,fun t ht => powerRatio_le_of_le hQ ht.1 ht.2 hρα (h.2 t ht)⟩

theorem PowerRecord.extend (h : PowerRecord Q ρ s) (hQ : 1 ≤ Q u) (hsu : s ≤ u)
    (hρα : ρ ≤ α) (hp : ∀ t ∈ Icc s u, powerRatio Q α t ≤ powerRatio Q α u) :
    PowerRecord Q ρ u := by
  have hs := powerRatio_le_of_le hQ h.1 hsu hρα (hp s (left_mem_Icc.mpr hsu))
  refine ⟨h.1.trans hsu,?_⟩
  intro t ht
  rcases le_total t s with hts | hst
  · exact (h.2 t ⟨ht.1,hts⟩).trans hs
  exact powerRatio_le_of_le hQ ht.1 ht.2 hρα (hp t ⟨hst,ht.2⟩)

theorem PowerRecord.upper (h : PowerRecord Q ρ u) (ht : t ∈ Icc 1 u) :
    Q t ≤ powerRatio Q ρ u * t^ρ := by
  have hp := Real.rpow_pos_of_pos (zero_lt_one.trans_le ht.1) ρ
  exact (div_le_iff₀ hp).mp (h.2 _ ht)

theorem powerRatio_mul (Q : ℝ → ℝ) (ρ : ℝ) (ht : 0 < t) :
    powerRatio Q ρ t * t^ρ = Q t :=
  div_mul_cancel₀ _ (Real.rpow_pos_of_pos ht _).ne'

end FPP3
