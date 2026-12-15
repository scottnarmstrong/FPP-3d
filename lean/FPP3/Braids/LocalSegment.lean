module

public import FPP3.Braids.MeetingLayer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Graph contact and price deficits under a parabolic rescaling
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}


theorem localTrack_graph (hr : 0 < r) (hW : 0 < W) (t : ℚ) (z : BraidSpace)
    (a b : ℚ) (w : RationalTrajectory) :
    trackGraph (localTime r t a) (localTime r t b) (localTrack W r t z w) ⊆
      (fun p : ℝ × BraidSpace => ((r:ℝ)*p.1+t,worldPoint W z p.2)) ⁻¹' trackGraph a b w := by
  have hc : Continuous (fun p : ℝ × BraidSpace => worldPoint W z p.2) := by
    unfold worldPoint
    apply Continuous.add
    · exact continuous_snd.const_smul W
    exact continuous_const
  refine closure_minimal ?_ (isClosed_closure.preimage
    (((continuous_const.mul continuous_fst).add continuous_const).prodMk hc))
  rintro _ ⟨i,hi,rfl⟩
  have he := trackGraph_mem (worldTime_mem hr hi) w
  rw [mem_preimage]
  dsimp only [localTrack]
  rw [worldPoint_local hW]
  simpa only [worldTime,Rat.cast_add,Rat.cast_mul] using he

theorem InteriorSegment.localize (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r)
    (h : InteriorSegment X (worldTime r t a) (worldTime r t b)
      z (R*localWidth ν r) a' b' w D) :
    InteriorSegment (localField ν hr t z X) a b 0 R (localTime r t a') (localTime r t b')
      (localTrack (localWidth ν r) r t z w) (D/localGauge ν r) := by
  obtain ⟨hl,hab,hu,hx,hy,hw⟩ := h
  have ht := localTime_strict hr t
  have hl' := ht.monotone hl
  have hu' := ht.monotone hu
  rw [localTime_world hr] at hl' hu'
  refine ⟨hl',ht hab,hu',?_,?_,?_⟩
  · rwa [localTrack_at hr,dist_zero_right,localPoint_norm hW,div_le_iff₀ hW]
  · rwa [localTrack_at hr,dist_zero_right,localPoint_norm hW,div_le_iff₀ hW]
  exact localTrack_action hr hW hQ t z (ht hab).le
    (by rwa [worldTime_local hr,worldTime_local hr])

theorem segment_deficit (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (t : ℚ) (z : BraidSpace) (hab : a < b) (w : RationalTrajectory) (K : ℝ) :
    (kineticLink (localTrack (localWidth ν r) r t z w) (localTime r t a) (localTime r t b)
      - K) * localGauge ν r = kineticLink w a b - K*localGauge ν r := by
  rw [sub_mul,localTrack_kinetic hν hr hr' _ _ (localTime_strict hr t hab),
    worldTime_local hr,worldTime_local hr]

end FPP3
