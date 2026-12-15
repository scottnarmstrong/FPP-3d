module

public import FPP3.Braids.RegularTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable variational tests under continuous prices and closed path constraints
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}


abbrev CutTrial := RationalTrajectory × ℝ × ℝ

def cutTrialWindow (a b : ℚ) (B : ℝ) (Y₀ : Set RationalTrajectory) (n : ℕ) :
    Set CutTrial :=
  (pathWindow (Icc a b) univ n n ∩ {w | TracksIn a b B w} ∩ Y₀) ×ˢ
    Icc (-(n:ℝ)) n ×ˢ Icc (-(n:ℝ)) n

theorem cutTrialWindow_compact (a b : ℚ) (B : ℝ) (hY : IsClosed Y₀) (n : ℕ) :
    IsCompact (cutTrialWindow a b B Y₀ n) :=
  (((pathWindow_compact isClosed_univ _ _ _).inter_right
    (tracksIn_closed _ _ _)).inter_right hY).prod (isCompact_Icc.prod isCompact_Icc)

def trialFits (a u b : ℚ) (G : RationalTrajectory → ℝ) (D : ℝ)
    (V : RationalField × RationalField) (t : CutTrial) : Prop :=
  ActionLe V.1 t.1 (Icc a u) a u t.2.1 ∧ ActionLe V.2 t.1 (Icc u b) u b t.2.2 ∧
  t.2.1 + t.2.2 ≤ D-G t.1

theorem trialFits_closed (a u b : ℚ) (hG : Continuous G) (D : ℝ) :
    IsClosed {z : (RationalField × RationalField) × CutTrial | trialFits a u b G D z.1 z.2} := by
  have hw : Continuous (fun z : (RationalField × RationalField) × CutTrial => z.2.1) :=
    continuous_snd.fst
  refine ((actionLe_epigraph_closed (Icc a u) a u).preimage
      (((continuous_fst.fst).prodMk hw).prodMk continuous_snd.snd.fst)).inter ?_
  refine ((actionLe_epigraph_closed (Icc u b) u b).preimage
      (((continuous_fst.snd).prodMk hw).prodMk continuous_snd.snd.snd)).inter ?_
  exact isClosed_le (continuous_snd.snd.fst.add continuous_snd.snd.snd)
    (continuous_const.sub (hG.comp hw))

def cutTest (a u b : ℚ) (G : RationalTrajectory → ℝ) (B : ℝ)
    (Y₀ : Set RationalTrajectory) (D : ℝ) : Set (RationalField × RationalField) :=
  {V | ∃ w, RegularTrack a b w ∧ TracksIn a b B w ∧ w ∈ Y₀ ∧ CutAction V a u b w (D-G w)}

theorem cutTest_exhaustion (a u b : ℚ) (G : RationalTrajectory → ℝ) (B : ℝ)
    (Y₀ : Set RationalTrajectory) (D : ℝ) :
    cutTest a u b G B Y₀ D =
      ⋃ n : ℕ, {V | ∃ t ∈ cutTrialWindow a b B Y₀ n, trialFits a u b G D V t} := by
  ext V
  constructor
  · rintro ⟨w,hw,hb,hy,c,d,hc,hd,h⟩
    obtain ⟨m,hm⟩ := hw.window
    obtain ⟨n,hn⟩ := exists_nat_ge (max (m:ℝ) (max |c| |d|))
    obtain ⟨h₁,h₂⟩ := max_le_iff.mp hn
    obtain ⟨h₂,h₃⟩ := max_le_iff.mp h₂
    exact mem_iUnion.mpr ⟨n,(w,c,d),⟨⟨⟨pathWindow_mono h₁ h₁ hm,hb⟩,hy⟩,
      abs_le.mp h₂,abs_le.mp h₃⟩,hc,hd,h⟩
  intro h
  obtain ⟨n,t,ht,h₁,h₂,h₃⟩ := mem_iUnion.mp h
  exact ⟨t.1,⟨_,_,ht.1.1.1⟩,ht.1.1.2,ht.1.2,t.2.1,t.2.2,h₁,h₂,h₃⟩

theorem cutTest_measurable (a u b : ℚ) (hG : Continuous G) (B : ℝ)
    (hY : IsClosed Y₀) (D : ℝ) : MeasurableSet (cutTest a u b G B Y₀ D) := by
  rw [cutTest_exhaustion]
  exact MeasurableSet.iUnion fun n =>
    (closed_witness (A := trialFits a u b G D) (cutTrialWindow_compact a b B hY n)
      (trialFits_closed a u b hG D)).measurableSet

end FPP3
