module

public import FPP3.Braids.MeasuredTrack
public import FPP3.Braids.FreeMinimum
public import FPP3.Braids.MarkedMeeting
public import FPP3.Braids.PriceSeparation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measuring pairs of near paths using compact windows
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}


theorem measurable_track_pair (a b : ℚ) (h : ∀ L, CompactObservation L J₁) :
    MeasurableSet {ω | ∃ w w', RegularTrack a b w ∧ RegularTrack a b w' ∧ J₁ ω (w,w')} := by
  let T (n : ℕ) := pathWindow (Icc a b) univ n n
  have he : {ω | ∃ w w', RegularTrack a b w ∧ RegularTrack a b w' ∧ J₁ ω (w,w')} =
      ⋃ i : ℕ × ℕ, {ω | ∃ z ∈ T i.1 ×ˢ T i.2, J₁ ω z} := by
    ext ω
    rw [mem_iUnion]
    constructor
    · rintro ⟨w,w',hw,hw',hj⟩
      obtain ⟨n,hn⟩ := hw.window
      obtain ⟨m,hm⟩ := hw'.window
      exact ⟨(n,m),(w,w'),⟨hn,hm⟩,hj⟩
    rintro ⟨i,⟨w,w'⟩,⟨hw,hw'⟩,hj⟩
    exact ⟨w,w',⟨_,_,hw⟩,⟨_,_,hw'⟩,hj⟩
  have ht (n : ℕ) : IsCompact (T n) := pathWindow_compact isClosed_univ _ _ _
  rw [he]
  exact MeasurableSet.iUnion fun i => (h _).measurable ((ht i.1).prod (ht i.2))

def NearTest (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (K : ℝ)
    (w : RationalTrajectory) :=
  ActionLe X w (Icc 0 1) 0 1 (freeMinimum X ℓ p + K - initialPrice ℓ p w)

theorem NearTest.observe (ℓ : ℝ) (p : BraidSpace) (K : ℝ)
    {f : U₀ → RationalTrajectory} (hf : Continuous f) (S : Set U₀) :
    CompactObservation S (fun X => fun u => NearTest X ℓ p K (f u)) := by
  let T (v : RationalField × ℝ) (u : U₀) : Prop :=
    ActionLe v.1 (f u) (Icc 0 1) 0 1 (v.2 - initialPrice ℓ p (f u))
  have ht : IsClosed {z : (RationalField × ℝ) × U₀ | T z.1 z.2} := by
    exact (actionLe_epigraph_closed _ _ _).preimage
      (((continuous_fst.comp continuous_fst).prodMk (hf.comp continuous_snd)).prodMk
        ((continuous_snd.comp continuous_fst).sub
          ((initialPrice_continuous ℓ p).comp (hf.comp continuous_snd))))
  exact CompactObservation.closed (T:=T) ht
    (measurable_id.prodMk ((freeMinimum_measurable ℓ p).add_const K)) S

end FPP3
