module

public import FPP3.Directed.FlatDouble
public import FPP3.Indices.BiasRatios
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Strict subadditivity of the mean correction in every limit
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

theorem FlatSheet.iterate (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    {ht : 0 < t} (hf : FlatSheet ν ht) (n : ℕ) :
    let hn : 0 < (2:ℝ)^n*t := by positivity
    FlatSheet ν hn ∧ fieldBias ν hn = 2^n * fieldBias ν ht := by
  induction n with
  | zero => simpa only [pow_zero,one_mul] using And.intro hf (rfl : fieldBias ν ht = _)
  | succ n ih =>
    obtain ⟨hl,he⟩ := ih
    have hh := hl.double h hp
    rw [he] at hh
    simpa only [pow_succ,mul_assoc,← two_mul,
      show (2:ℝ) * (2^n * t) = 2^n * (2*t) by ring,
      show (2:ℝ) * (2^n * fieldBias ν ht) = 2^n * (2*fieldBias ν ht) by ring] using hh

theorem DirectedLaw.not_flat (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (ht : 0 < t) : ¬ FlatSheet ν ht := by
  intro hf
  have hb := hp.bias_pos hc₁ ht
  rw [limitBias,dite_eq_left ht] at hb
  have h₂ : (1:ℝ) < 2 := by norm_num
  have he : 1 < 2/(2:ℝ)^β :=
    (one_lt_div (by positivity)).mpr
      ((rpow_lt_rpow_of_exponent_lt h₂ hβ).trans_eq (rpow_one 2))
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt
    (2*c⁻¹*fieldFluctuation ν ht / (c₀*fieldBias ν ht)) he
  have hnt : 0 < (2:ℝ)^n*t := by positivity
  have hle : t ≤ (2:ℝ)^n*t := le_mul_of_one_le_left ht.le (one_le_pow₀ h₂.le)
  obtain ⟨ha,_,_,_,_,hw⟩ := hp.2 t ht
  have hu := (div_le_iff₀ ha).mp (hw _ hnt hle).2
  rw [mul_div_cancel_right₀ _ ht.ne',← rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 2),
    mul_comm (n:ℝ) β,rpow_mul_natCast (by norm_num : (0:ℝ) ≤ 2)] at hu
  have hv := (hp.2 _ hnt).2.2.2.2.1
  rw [(hf.iterate h hp n).2] at hv
  rw [div_pow,div_lt_div_iff₀ (by positivity) (by positivity)] at hn
  linarith only [hn,hu,hv]

theorem DirectedLaw.strict_bias (h : DirectedLaw ν) (hp : ProfileBounds ν c c₀ c₁ α β)
    (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : 0 < s) (ht : 0 < t) :
    fieldBias ν (add_pos hs ht) < fieldBias ν hs + fieldBias ν ht :=
  lt_of_not_ge fun hm => h.not_flat hp hc₀ hc₁ hβ hs (h.equality_flat hp hs ht hm)

end FPP3
