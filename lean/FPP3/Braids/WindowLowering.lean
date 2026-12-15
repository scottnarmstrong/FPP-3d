module

public import FPP3.Braids.ActionWindow
public import FPP3.Braids.LocalLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local conditioning for closed constraints with no prescribed modulus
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

def windowHit (E : Set BraidSpace) (V : Set RationalTrajectory) (a b : ℚ) (D : ℝ) :
    Set RationalField :=
  ⋃ n : ℕ, actionHit (V ∩ pathWindow (Icc a b) E n n) (Icc a b) a b D

theorem windowHit_spatial (hE : IsClosed E) (hV : IsClosed V) (hab : a < b) (D : ℝ) :
    MeasurableSet[spatialActionInfo E] (windowHit E V a b D) := by
  refine MeasurableSet.iUnion fun n => actionHit_spatial hab
    (by positivity : 0 ≤ (n:ℝ)) ?_ (inter_subset_right (s := V)
      (t := pathWindow (Icc a b) E n n)) D
  exact (pathWindow_compact hE _ _ _).inter_left hV

theorem windowHit_lower (E : Set BraidSpace) (V : Set RationalTrajectory) (a b : ℚ) (D : ℝ) :
    LowerField (windowHit E V a b D) := by
  intro X Y h hY
  obtain ⟨n,hn⟩ := mem_iUnion.mp hY
  exact mem_iUnion.mpr ⟨n, actionHit_lower _ _ _ _ _ X Y h hn⟩

theorem windowHit_restrict (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t)
    (E : Set BraidSpace) (V : Set RationalTrajectory) (D : ℝ) :
    restrictRational s t ⁻¹' windowHit E V a b D = windowHit E V a b D := by
  unfold windowHit
  rw [preimage_iUnion]
  exact iUnion_congr fun _ => actionHit_restrict hs ht _ _

theorem windowHit_iff (hX : GlobalEnvelope X) (hab : a ≤ b)
    (hl : LocalTrajectories (Icc a b) V) (hE : ∀ w ∈ V, ∀ i ∈ Icc a b, w i ∈ E) :
    X ∈ windowHit E V a b D ↔ X ∈ actionHit V (Icc a b) a b D := by
  obtain ⟨K,hK,h⟩ := hX a b
  have ht : 0 ≤ (b:ℝ)-(a:ℝ) := sub_nonneg.mpr (by exact_mod_cast hab)
  exact mem_iUnion.trans (action_witness_exhaustion h hK ht le_rfl (Subset.refl _)
    (left_mem_Icc.mpr hab) (right_mem_Icc.mpr hab) hl hE).symm

theorem actionHit_window_ae (hν : InterpolatedLimit ν) (hab : a ≤ b)
    (hl : LocalTrajectories (Icc a b) V) (hE : ∀ w ∈ V, ∀ i ∈ Icc a b, w i ∈ E) :
    actionHit V (Icc a b) a b D =ᵐ[(ν : Measure RationalField)] windowHit E V a b D :=
  hν.global_envelope.mono fun _ hX => propext (windowHit_iff hX hab hl hE).symm

theorem window_lowering (hν : InterpolatedLimit ν) (hδ : 0 < δ)
    (hd : ∀ x ∈ E, ∀ y ∈ E', 3*δ < dist x y) (hE : IsClosed E) (hE' : IsClosed E')
    (hV : IsClosed V) (hab : a < b) (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t)
    (hl : LocalTrajectories (Icc a b) V) (hv : ∀ w ∈ V, ∀ i ∈ Icc a b, w i ∈ E)
    (hp : (ν : Measure RationalField) (actionHit V (Icc a b) a b D) ≠ 0) :
    ∃ R, LocalLowering ν (windowHit E V a b D) s t E' R := by
  rw [measure_congr (actionHit_window_ae hν hab.le hl hv)] at hp
  exact local_lowering hν.2.2.2.1 hν.1.2.2.2.2.2.1 hν.2.1 hδ hd hE'
    (windowHit_spatial hE hV hab D) (windowHit_restrict hs ht E V D)
    (windowHit_lower _ _ _ _ _) hp

end FPP3
