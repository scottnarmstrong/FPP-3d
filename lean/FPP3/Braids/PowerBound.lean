module

public import FPP3.Braids.ChordResolution
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial bounds for the sizes of finite meshes
-/

@[expose] public section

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
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

def PowerBound (f : ℝ → ℝ) : Prop :=
  ∃ α : ℝ, 0 ≤ α ∧ ∀ᶠ t : ℝ in atTop, 0 ≤ f t ∧ f t ≤ t^α

theorem powerBound_id : PowerBound (fun t => t) := by
  refine ⟨1,zero_le_one,?_⟩
  filter_upwards [eventually_ge_atTop (0:ℝ)] with t ht
  exact ⟨ht,(Real.rpow_one t).ge⟩

theorem powerBound_const (hK : 0 ≤ K) : PowerBound (fun _ => K) := by
  refine ⟨1,zero_le_one,?_⟩
  filter_upwards [eventually_ge_atTop K] with t ht
  exact ⟨hK,ht.trans_eq (Real.rpow_one t).symm⟩

theorem PowerBound.mono (h : PowerBound g) (hf : ∀ᶠ t : ℝ in atTop, 0 ≤ f t ∧ f t ≤ g t) :
    PowerBound f := by
  obtain ⟨α,hα,hg⟩ := h
  refine ⟨α,hα,?_⟩
  filter_upwards [hf,hg] with t ht ht'
  exact ⟨ht.1,ht.2.trans ht'.2⟩

theorem PowerBound.mul (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => f t * g t) := by
  obtain ⟨α,hα,hf'⟩ := hf
  obtain ⟨β,hβ,hg'⟩ := hg
  refine ⟨α+β,add_nonneg hα hβ,?_⟩
  filter_upwards [hf',hg',eventually_gt_atTop (0:ℝ)] with t ht hu ht'
  rw [Real.rpow_add ht']
  exact ⟨mul_nonneg ht.1 hu.1,mul_le_mul ht.2 hu.2 hu.1 (by positivity)⟩

theorem PowerBound.add (hf : PowerBound f) (hg : PowerBound g) :
    PowerBound (fun t => f t + g t) := by
  obtain ⟨α,hα,hf'⟩ := hf
  obtain ⟨β,hβ,hg'⟩ := hg
  refine ⟨max α β + 1,by positivity,?_⟩
  filter_upwards [hf',hg',eventually_ge_atTop (2:ℝ)] with t ht hu ht'
  have ht₀ : 0 < t := by linarith
  have ht₁ : 1 ≤ t := by linarith
  have hl := ht.2.trans (Real.rpow_le_rpow_of_exponent_le ht₁ (le_max_left α β))
  have hr := hu.2.trans (Real.rpow_le_rpow_of_exponent_le ht₁ (le_max_right α β))
  rw [Real.rpow_add ht₀,Real.rpow_one]
  have hh := mul_le_mul_of_nonneg_left ht' (by positivity : 0 ≤ t^(max α β))
  exact ⟨add_nonneg ht.1 hu.1,by linarith only [hl,hr,hh]⟩

theorem PowerBound.rpow (hf : PowerBound f) (hρ : 0 ≤ ρ) :
    PowerBound (fun t => (f t)^ρ) := by
  obtain ⟨α,hα,hf'⟩ := hf
  refine ⟨α*ρ,mul_nonneg hα hρ,?_⟩
  filter_upwards [hf',eventually_ge_atTop (0:ℝ)] with t ht ht'
  rw [Real.rpow_mul ht']
  exact ⟨Real.rpow_nonneg ht.1 _,Real.rpow_le_rpow ht.1 ht.2 hρ⟩

theorem PowerBound.pow (hf : PowerBound f) (n : ℕ) :
    PowerBound (fun t => (f t)^n) := by
  simpa only [Real.rpow_natCast] using hf.rpow (Nat.cast_nonneg n)

theorem PowerBound.abs (hf : PowerBound f) : PowerBound (fun t => |f t|) := by
  obtain ⟨α,hα,hh⟩ := hf
  refine ⟨α,hα,?_⟩
  filter_upwards [hh] with t ht
  exact ⟨abs_nonneg _,(abs_of_nonneg ht.1).trans_le ht.2⟩

theorem PowerBound.ceil (hf : PowerBound f) : PowerBound (fun t => (⌈f t⌉₊:ℝ)) := by
  refine (hf.add (powerBound_const zero_le_one)).mono ?_
  obtain ⟨_,_,hh⟩ := hf
  filter_upwards [hh] with t ht
  exact ⟨Nat.cast_nonneg _,(Nat.ceil_lt_add_one ht.1).le⟩

end FPP3
