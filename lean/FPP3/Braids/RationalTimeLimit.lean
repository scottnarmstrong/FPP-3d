module

public import FPP3.Braids.DyadicInterpolation
public import FPP3.Braids.MovingRecord
public import FPP3.Braids.RationalTransfer
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Continuity in probability at deterministic rational times
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}

noncomputable def rationalCost (X : RationalField) (a b : ℚ) (x y : BraidSpace) : ℝ :=
  if h : a < b then X (rationalStep a b h) (x,y) else 0

noncomputable def rationalError (X : RationalField) (a b : ℚ) (x y : BraidSpace) : ℝ :=
  rationalCost X a b x y - kinetic ((b:ℝ)-(a:ℝ)) x y

theorem rationalCost_apply (X : RationalField) (hab : a < b) (x y : BraidSpace) :
    rationalCost X a b x y = X (rationalStep a b hab) (x,y) :=
  dite_eq_left hab

theorem rationalError_apply (X : RationalField) (hab : a < b) (x y : BraidSpace) :
    rationalError X a b x y = rationalCorrection (rationalStep a b hab) X (x,y) := by
  rw [rationalError,rationalCost_apply _ hab]
  rfl

theorem rationalCost_continuous (hab : a < b) (x y : BraidSpace) :
    Continuous (fun X => rationalCost X a b x y) := by
  simp only [rationalCost_apply _ hab]
  exact continuous_rational_eval _ _

theorem rationalError_spatial (X : RationalField) (hab : a < b) :
    Continuous (fun p : BraidPair => rationalError X a b p.1 p.2) := by
  simp only [rationalError_apply _ hab]
  exact (rationalCorrection_continuous _).comp (continuous_const.prodMk continuous_id)

def RationalTimeContinuous (ν : ProbabilityMeasure RationalField) : Prop :=
  ∀ (a b : ℚ), a < b → ∀ (τ υ : ℕ → ℚ), Tendsto (fun n => (τ n:ℝ)) atTop (𝓝 (a:ℝ)) →
    Tendsto (fun n => (υ n:ℝ)) atTop (𝓝 (b:ℝ)) → ∀ x y : BraidSpace,
    TendstoInMeasure (ν : Measure RationalField)
      (fun n X => rationalCost X (τ n) (υ n) x y) atTop (fun X => rationalCost X a b x y)

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}

theorem rational_time_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalTimeContinuous ν := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  intro s t hst τ υ hs ht x y
  have he : (s:ℝ) < t := by exact_mod_cast hst
  obtain ⟨c,d,B,hc,hd,hB,hcd,hxB,hyB,hw⟩ :=
    moving_window he hs ht (tendsto_const_nhds (x := x)) (tendsto_const_nhds (x := y))
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  rw [Metric.tendsto_nhds]
  intro δ hδ
  obtain ⟨η,hη,hh⟩ := record_uniform_modulus hμ hrad hf hσ ha hb hX h hc hd hB
    (half_pos hε) (half_pos hδ)
  filter_upwards [hw,Metric.tendsto_nhds.mp hs _ hη,Metric.tendsto_nhds.mp ht _ hη]
    with n hn hs' ht'
  have hn' : τ n < υ n := by exact_mod_cast sub_pos.mp (hc.trans_le hn.1.1)
  have ho : IsOpen {X | ε/2 < |rationalCost X (τ n) (υ n) x y - rationalCost X s t x y|} :=
    isOpen_lt continuous_const
      (((rationalCost_continuous hn' x y).sub (rationalCost_continuous hst x y)).abs)
  rw [Real.dist_eq,sub_zero,abs_of_nonneg measureReal_nonneg]
  refine lt_of_le_of_lt (le_trans (measureReal_mono ?_)
    (rational_open_real hμ hf hσ ha hb hφ hν ho (half_pos hδ).le ?_)) (half_lt_self hδ)
  · intro X hX
    rw [Set.mem_ofPred_eq,Real.norm_eq_abs] at hX
    exact (half_lt_self hε).trans_le hX
  rw [Real.dist_eq] at hs' ht'
  refine Eventually.of_forall fun j => (measureReal_mono ?_).trans
    (hh j _ _ _ _ hn.1 hcd hs'.le ht'.le)
  intro ω hω h₀
  simp only [Set.mem_ofPred_eq,rationalCost_apply _ hn',rationalCost_apply _ hst,
    recordRational_apply] at hω
  exact hω.not_ge (h₀ x y x y hxB hyB hxB hyB (by simpa using hη.le) (by simpa using hη.le))

end FPP3
