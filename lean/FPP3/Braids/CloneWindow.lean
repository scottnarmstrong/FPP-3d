module

public import FPP3.Braids.ActionWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact exhaustion of pairs with a positive graph gap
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}
variable {A : Set RationalField} {Q : ProbabilityMeasure (RationalField × RationalField)}
variable {G : Set (RationalTrajectory × RationalTrajectory)}
variable {I : Type} {l₀ l₁ : I × Bool → ℚ}
    {F : I → Set (RationalTrajectory × RationalTrajectory)}
    {A₀ : I × Bool → RationalTrajectory → ℝ}

def RationalGraphGap (a b d e : ℚ) (δ : ℝ) (w w' : RationalTrajectory) : Prop :=
  ∀ l ∈ Icc a b, ∀ m ∈ Icc d e,
    δ ≤ max |(l:ℝ)-(m:ℝ)| (dist (w l) (w' m))

theorem RationalGraphGap.separated (h : RationalGraphGap a b d e δ w w') (hδ : 0 < δ) :
    GraphSeparated (δ/4) a b d e w w' := by
  intro l hl m hm
  exact lt_max_iff.mp ((show 3*(δ/4) < δ by linarith only [hδ]).trans_le (h l hl m hm))

theorem RationalGraphGap.mono (h : RationalGraphGap a b d e δ w w') (hη : η ≤ δ) :
    RationalGraphGap a b d e η w w' :=
  fun l hl m hm => hη.trans (h l hl m hm)

theorem RationalGraphGap.eqOn (h : RationalGraphGap a b d e δ w w')
    (h₁ : (Icc a b).EqOn w w₁) (h₂ : (Icc d e).EqOn w' w₂) :
    RationalGraphGap a b d e δ w₁ w₂ := by
  intro l hl m hm
  rw [← h₁ hl,← h₂ hm]
  exact h l hl m hm

theorem rationalGraphGap_closed (a b d e : ℚ) (δ : ℝ) :
    IsClosed {z : RationalTrajectory × RationalTrajectory | RationalGraphGap a b d e δ z.1 z.2} := by
  refine closed_all fun l => closed_all fun _ => closed_all fun m => closed_all fun _ => ?_
  exact isClosed_le continuous_const (continuous_const.max
    (((continuous_apply l).comp continuous_fst).dist ((continuous_apply m).comp continuous_snd)))

def cloneWindow (G : Set (RationalTrajectory × RationalTrajectory))
    (a b d e : ℚ) (n : ℕ) : Set (RationalTrajectory × RationalTrajectory) :=
  ((pathWindow (Icc a b) univ n n) ×ˢ (pathWindow (Icc d e) univ n n)) ∩
    (G ∩ {z | RationalGraphGap a b d e (1/((n:ℝ)+1)) z.1 z.2})

theorem cloneWindow_compact (hG : IsClosed G) (a b d e : ℚ) (n : ℕ) :
    IsCompact (cloneWindow G a b d e n) :=
  ((pathWindow_compact isClosed_univ _ _ _).prod (pathWindow_compact isClosed_univ _ _ _))
    |>.inter_right (hG.inter (rationalGraphGap_closed _ _ _ _ _))

theorem cloneWindow_exhaustion {B' H' : ℝ} (hw : w ∈ pathWindow (Icc a b) univ B H)
    (hw' : w' ∈ pathWindow (Icc d e) univ B' H')
    (hG : (w,w') ∈ G) (hδ : 0 < δ) (hg : RationalGraphGap a b d e δ w w') :
    ∀ᶠ n in atTop, (w,w') ∈ cloneWindow G a b d e n := by
  filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (ge_mem_nhds hδ),
    tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop B),
    tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop B'),
    tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop H),
    tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop H')] with n hn h₁ h₂ h₃ h₄
  exact ⟨⟨pathWindow_mono h₁ h₃ hw,pathWindow_mono h₂ h₄ hw'⟩,hG,hg.mono hn⟩

end FPP3
