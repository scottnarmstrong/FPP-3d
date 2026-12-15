module

public import FPP3.Braids.GuideSchedule
public import FPP3.Braids.ShortGuideGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Enclosing arbitrary subintervals by anchor blocks
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}


theorem GuideSchedule.bracket (h : GuideSchedule a b r k) (hs : s ∈ Icc a b) :
    ∃ i < k, uniformTimes a b k i ≤ s ∧ s ≤ uniformTimes a b k (i+1) := by
  let D := (Finset.range k).filter (fun i => uniformTimes a b k i ≤ s)
  have he : D.Nonempty := by
    refine ⟨0,Finset.mem_filter.mpr ⟨Finset.mem_range.mpr h.2.2.1,?_⟩⟩
    rw [uniformTimes_zero]
    exact hs.1
  let i := D.max' he
  obtain ⟨hi,hs'⟩ := Finset.mem_filter.mp (D.max'_mem he)
  have hi' := Finset.mem_range.mp hi
  refine ⟨i,hi',hs',?_⟩
  rcases Nat.eq_or_lt_of_le hi' with hk|hk
  · rw [show i+1=k from hk,uniformTimes_end _ _ h.2.2.1]
    exact hs.2
  by_contra! hlt
  have hh : i+1 ∈ D := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hk,hlt.le⟩
  have hh' : i+1 ≤ i := Finset.le_max' D _ hh
  omega

theorem GuideSchedule.enclose (h : GuideSchedule a b r k) (hs : a ≤ s) (hst : s < t)
    (ht : t ≤ b) :
    ∃ i j : Fin (k+1), i < j ∧ uniformTimes a b k i.val ≤ s ∧
      t ≤ uniformTimes a b k j.val ∧
      stepSpan r (uniformTimes a b k i.val) (uniformTimes a b k j.val) ≤
        20*(1+stepSpan r s t) := by
  obtain ⟨i,hi,his,hsi⟩ := h.bracket (show s ∈ Icc a b from ⟨hs,hst.le.trans ht⟩)
  obtain ⟨j,hj,hjt,htj⟩ := h.bracket (show t ∈ Icc a b from ⟨hs.trans hst.le,ht⟩)
  have he : uniformTimes a b k i < uniformTimes a b k (j+1) :=
    his.trans_lt (hst.trans_le htj)
  have hij := (uniformTimes_strict h.1 h.2.2.1).lt_iff_lt.mp he
  refine ⟨⟨i,by omega⟩,⟨j+1,by omega⟩,hij,his,htj,?_⟩
  have h₁ := stepSpan_le (a := uniformTimes a b k i) (b := s) h.2.1
    (by linarith only [hsi,h.duration i])
  have h₂ := stepSpan_le (a := t) (b := uniformTimes a b k (j+1)) h.2.1
    (by linarith only [hjt,h.duration j])
  dsimp only
  rw [← stepSpan_add r _ s,← stepSpan_add r s t]
  linarith only [h₁,h₂,stepSpan_nonneg h.2.1 hst.le]

theorem GuideSchedule.range (h : GuideSchedule a b r k)
    {i j : Fin (k+1)} (hij : i < j) :
    let l := uniformTimes a b k i.val
    let u := uniformTimes a b k j.val
    r ≤ u-l ∧ u-l ≤ b-a := by
  have ht := (uniformTimes_strict h.1 h.2.2.1).monotone
  have hi := ht (Nat.zero_le i.val)
  have hj := ht (show j.val ≤ k by omega)
  rw [uniformTimes_zero] at hi
  rw [uniformTimes_end _ _ h.2.2.1] at hj
  have hl := (h.2.2.2.1.trans_eq (uniformTimes_step a b k i.val).symm)
  exact ⟨by linarith only [hl,h.2.1,ht (show i.val+1 ≤ j.val from hij)],sub_le_sub hj hi⟩

end FPP3
