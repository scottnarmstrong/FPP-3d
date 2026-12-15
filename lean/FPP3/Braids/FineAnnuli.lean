module

public import FPP3.Braids.CoarseAnnuli
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fine ranges from records after subtracting a fixed linear trend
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
variable {η : ℝ} {i₀ : RationalStep}
variable {A : ℕ → Prop} {F : ℕ → ℝ} {a₀ b₀ p₀ q₀ : ℝ}

theorem LinearActivity.trend_record (h : LinearActivity A F s C D)
    (hs : 0 < s) (M : ℕ) :
    ∃ n : ℕ, M ≤ n ∧ ∀ m ≤ n, s/2 * ((n:ℝ)-m) ≤ F n-F m := by
  let G (j : ℕ) := F j - s/2*j
  obtain ⟨B,hB⟩ := ((Set.finite_Iic M).image G).bddAbove
  obtain ⟨N,hN⟩ := (eventually_nat_linear (half_pos hs) (B+D+1)).exists
  obtain ⟨n,hn,hh⟩ := Finset.exists_max_image (Finset.range (N+1)) G (by simp)
  have he : G N ≤ G n := hh N (Finset.mem_range.mpr (Nat.lt_succ_self _))
  have hg : B < G N := by unfold G; linarith only [(h.1 N).1,hN]
  have hm : M ≤ n := le_of_not_gt fun h' => (hg.trans_le he).not_ge
    (hB (mem_image_of_mem G (show n ∈ Iic M from h'.le)))
  refine ⟨n,hm,?_⟩
  intro m hmn
  have hh' := hh m (Finset.mem_range.mpr (lt_of_le_of_lt hmn (Finset.mem_range.mp hn)))
  unfold G at hh'
  linarith only [hh']

theorem LinearActivity.fine (h : LinearActivity A F s C D)
    (hs : 0 < s) (hC : 0 < C) (ha : 0 ≤ a₀) (hab : a₀ < b₀) (hb : b₀ ≤ 1) :
    ∃ c : ℝ, 0 < c ∧ ∃ᶠ n in atTop, ManyAnnuli A a₀ b₀ n c := by
  have hp := sub_pos.mpr hab
  have hq := ha.trans_lt hab
  refine ⟨(s*(b₀-a₀)/4)/C,by positivity,frequently_atTop.2 ?_⟩
  intro M
  obtain ⟨M',hM'⟩ := eventually_atTop.1 (eventually_nat_linear hp 4)
  obtain ⟨n,hn,hg⟩ := h.trend_record hs (max M M')
  let N := ⌈(n:ℝ)/b₀⌉₊
  let m := ⌈a₀*N⌉₊
  have hN : (n:ℝ) ≤ b₀*N := (div_le_iff₀' hq).mp (Nat.le_ceil _)
  have hN' : n ≤ N := by
    exact_mod_cast hN.trans (mul_le_of_le_one_left (Nat.cast_nonneg _) hb)
  have ht := hM' N ((max_le_iff.mp hn).2.trans hN')
  have hl : (m:ℝ) < a₀*N + 1 := Nat.ceil_lt_add_one (by positivity)
  have hr : (N:ℝ) < (n:ℝ)/b₀ + 1 := Nat.ceil_lt_add_one (by positivity)
  have hr' : ((N:ℝ)-1)*b₀ < n := (lt_div_iff₀ hq).mp (sub_lt_iff_lt_add.mpr hr)
  have hd : (b₀-a₀)*N/2 ≤ (n:ℝ)-m := by linarith only [hr',hl,ht,hb]
  have hmn : m ≤ n := by exact_mod_cast (show (m:ℝ) ≤ n by linarith only [hd,ht])
  refine ⟨N,(max_le_iff.mp hn).1.trans hN',h.many hC hmn (Nat.le_ceil _) hN ?_⟩
  linarith only [hg m hmn,mul_le_mul_of_nonneg_left hd hs.le]

theorem fine_records (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ < 1/3)
    (ha : 0 ≤ a₀) (hab : a₀ < b₀) (hb : b₀ ≤ 1) :
    ∃ c : ℝ, 0 < c ∧ ∃ᶠ n in atTop, ManyAnnuli (ActiveAnnulus ν ρ) a₀ b₀ n c := by
  obtain ⟨_,_,_,hs,hC,h⟩ := gaugeHeight_activity hν hρ hr
  exact h.fine hs hC ha hab hb

end FPP3
