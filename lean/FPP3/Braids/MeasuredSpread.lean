module

public import FPP3.Braids.TotalMeshMass
public import FPP3.Braids.MeshConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Borel tests for a spread among global near minimizers
-/

@[expose] public section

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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}


def measuredSpread (ℓ : ℝ) (p : BraidSpace) (K δ : ℝ) : Set RationalField :=
  ⋃ l : Icc (0:ℚ) 1, ⋃ n : ℕ, {X | ∃ w w', RegularTrack 0 1 w ∧ RegularTrack 0 1 w' ∧
    NearTest X ℓ p K w ∧ NearTest X ℓ p K w' ∧ δ + dyadicSize n ≤ dist (w l) (w' l)}

theorem measurableSet_measuredSpread (ℓ : ℝ) (p : BraidSpace) (K δ : ℝ) :
    MeasurableSet (measuredSpread ℓ p K δ) := by
  refine MeasurableSet.iUnion fun l => MeasurableSet.iUnion fun n => ?_
  let U := RationalTrajectory × RationalTrajectory
  let J (X : RationalField) (w : U) :=
    NearTest X ℓ p K w.1 ∧ NearTest X ℓ p K w.2 ∧
      δ + dyadicSize n ≤ dist (w.1 l) (w.2 l)
  refine measurable_track_pair (J₁:=J) 0 1 fun L => ?_
  refine (NearTest.observe ℓ p K continuous_fst L).and
    ((NearTest.observe ℓ p K continuous_snd L).and ?_)
  exact CompactObservation.closed
    (T:=fun (_ : Unit) (w : U) => δ + dyadicSize n ≤ dist (w.1 l) (w.2 l))
    (isClosed_le continuous_const
      (((continuous_apply (l:ℚ)).comp (continuous_fst.comp continuous_snd)).dist
        ((continuous_apply (l:ℚ)).comp (continuous_snd.comp continuous_snd))))
    (show Measurable (fun _ : RationalField => ()) from measurable_const) L

theorem measuredSpread_iff (hx : TypicalField X) (hℓ : 1 ≤ ℓ) :
    X ∈ measuredSpread ℓ p₀ K δ ↔ X ∈ freeSpread ℓ p₀ K δ := by
  obtain ⟨hX,hu⟩ := hx
  simp only [measuredSpread,mem_iUnion,mem_ofPred_eq]
  constructor
  · rintro ⟨l,n,w,w',_,_,hp,hq,hd⟩
    exact ⟨w,w',(freeNear_iff_action hX.1 hu hℓ).mpr hp,
      (freeNear_iff_action hX.1 hu hℓ).mpr hq,l,l.property,
      (lt_add_of_pos_right δ (dyadicSize_pos n)).trans_le hd⟩
  rintro ⟨w,w',hp,hq,l,hl,hd⟩
  obtain ⟨z,hz,h₁,he⟩ := hp.near_test hX hu hℓ
  obtain ⟨z',hz',h₂,he'⟩ := hq.near_test hX hu hℓ
  rw [he hl,he' hl] at hd
  obtain ⟨n,hn⟩ := (dyadicSize_tendsto.eventually (gt_mem_nhds (sub_pos.mpr hd))).exists
  exact ⟨⟨l,hl⟩,n,z,z',hz,hz',h₁,h₂,
    by rw [add_comm]; exact le_sub_iff_add_le.mp (le_of_lt hn)⟩

end FPP3
