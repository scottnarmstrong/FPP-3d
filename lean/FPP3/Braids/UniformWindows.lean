module

public import FPP3.Braids.NormalizedCellMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One countable family of controls for all rational windows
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
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

def UniformWindows (A : Set RationalField) (ρ C : ℝ) (V : ℚ → ℝ) : Prop :=
  0 < ρ ∧ 0 < C ∧ (∀ o, 0 ≤ V o) ∧
  ∀ X ∈ A, RationalComposes X ∧ ∀ o, RationalInterpolation X o ρ C (V o)

theorem UniformWindows.composes (h : UniformWindows A ρ C V) (hX : X ∈ A) :
    RationalComposes X := (h.2.2.2 X hX).1

theorem UniformWindows.unit (h : UniformWindows A ρ C V) (hX : X ∈ A) (o : ℚ) :
    RationalInterpolation X o ρ C (V o) := (h.2.2.2 X hX).2 o

theorem UniformWindows.envelope (h : UniformWindows A ρ C V) (a b : ℚ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ X ∈ A, LinearEnvelope X a b K := by
  have hh (n : ℕ) : ∃ K : ℝ, 0 ≤ K ∧ ∀ X ∈ A, LinearEnvelope X a (a+n) K := by
    induction n with
    | zero =>
      refine ⟨0,le_rfl,?_⟩
      intro _ _ s t hs hst ht
      rw [Nat.cast_zero,add_zero] at ht
      exact (hst.not_ge (ht.trans hs)).elim
    | succ n ih =>
      obtain ⟨K,hK,hl⟩ := ih
      let L := interpolationFactor ρ C * (V (a+n)+32)
      rw [Nat.cast_succ,← add_assoc]
      have ht : ((a + n + 1:ℚ):ℝ) - (a:ℝ) ≤ (n:ℝ)+1 := by push_cast; linarith
      have hk : 0 ≤ max K L := hK.trans (le_max_left _ _)
      refine ⟨6*max K L + 2*((n:ℝ)+1)*(max K L)^2,by positivity,?_⟩
      intro X hX
      have hr := rational_linear_envelope h.1 h.2.1.le (h.2.2.1 _) (h.unit hX (a+n))
      exact join_envelopes (h.composes hX) hk ht (by positivity)
        ((hl _ hX).enlarge (le_max_left K L)) (hr.enlarge (le_max_right K L))
  obtain ⟨n,hn⟩ := exists_nat_ge (b-a)
  obtain ⟨K,hK,hg⟩ := hh n
  exact ⟨K,hK,fun _ hX => (hg _ hX).restrict le_rfl (sub_le_iff_le_add'.mp hn)⟩

theorem UniformWindows.short (h : UniformWindows A ρ C V) (a b : ℚ) (H : ℝ)
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ X ∈ A, ShortCorrection X a b H δ ε := by
  obtain ⟨m,hm⟩ := pow_unbounded_of_one_lt H (by norm_num : (1:ℝ)<2)
  have hh (o : ℚ) : ∃ δ : ℝ, 0 < δ ∧ ∀ X ∈ A, ShortCorrection X o (o+1) H δ ε := by
    obtain ⟨n,hn⟩ := ((enlargedBudget_tendsto h.1 C (V o) m).eventually (ge_mem_nhds hε)).exists
    exact ⟨dyadicSize n,dyadicSize_pos n,fun _ hX d e ha hde hb ht x y hx hy =>
      (h.unit hX o m n d e ha hde hb ht x y (hx.trans hm.le) (hy.trans hm.le)).trans hn⟩
  have he (n : ℕ) : ∃ δ : ℝ, 0 < δ ∧ ∀ X ∈ A, ShortCorrection X a (a+n/2+1) H δ ε := by
    induction n with
    | zero => simpa only [Nat.cast_zero,zero_div,add_zero] using hh a
    | succ n ih =>
      obtain ⟨r,hr,h₁⟩ := ih
      obtain ⟨s,hs,h₂⟩ := hh (a+(n+1:ℕ)/2)
      refine ⟨min (1/2) (min r s),by positivity,?_⟩
      intro X hX d e ha hde hb ht
      obtain ⟨hδ,hδ'⟩ := le_min_iff.mp ht
      rcases le_or_gt e (a+n/2+1) with hu | hu
      · exact h₁ _ hX d e ha hde hu (hδ'.trans (min_le_left _ _))
      have hu' : ((a+n/2+1:ℚ):ℝ) < e := by exact_mod_cast hu
      have hl : ((a+(n+1:ℕ)/2:ℚ):ℝ) ≤ d := by
        push_cast at hu' ⊢
        linarith only [hδ,hu']
      exact h₂ _ hX d e (by exact_mod_cast hl) hde hb (hδ'.trans (min_le_right _ _))
  obtain ⟨n,hn⟩ := exists_nat_ge (2*(b-a))
  obtain ⟨δ,hδ,hr⟩ := he n
  exact ⟨δ,hδ,fun _ hX d e ha hde hb => hr _ hX d e ha hde (by linarith only [hb,hn])⟩

end FPP3
