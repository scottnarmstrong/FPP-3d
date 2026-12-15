module

public import FPP3.Braids.LocalSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The meeting property in the original coordinates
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


theorem MeetingLayer.world (h : MeetingLayer (localField ν hr t z X) a b 0 R M K)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) :
    MeetingLayer X (worldTime r t a) (worldTime r t b) z (R*localWidth ν r)
      (M*localGauge ν r) (K*localGauge ν r) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  constructor
  · intro l u w D hw
    have hh := h.1 _ _ _ _ (hw.localize hr hW hQ)
    rwa [le_div_iff₀ hQ,segment_deficit hν hr hr' _ _ hw.2.1] at hh
  intro l u w D hw hd l' u' w' D' hw' hd'
  obtain ⟨p,hp,hp'⟩ := h.2 _ _ _ _ (hw.localize hr hW hQ)
    (by rwa [div_le_iff₀ hQ,segment_deficit hν hr hr' _ _ hw.2.1])
    _ _ _ _ (hw'.localize hr hW hQ)
    (by rwa [div_le_iff₀ hQ,segment_deficit hν hr hr' _ _ hw'.2.1])
  exact ⟨_,localTrack_graph hr hW t z l u w hp,localTrack_graph hr hW t z l' u' w' hp'⟩

theorem MarkMove.layer (h : MarkMove ν hr H ε ζ y₀ X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1)
    (hH : 8 ≤ H) (hε : ε ≤ 1) (hζ : ζ ≤ 1)
    (hy : centerValid r y₀) (hM : markError L₀ H ≤ H)
    (hY : MarkErrorControl ν r L₀ H y₀ Y) :
    MeetingLayer Z₀ (worldTime r (centerTime r y₀) (-5)) (worldTime r (centerTime r y₀) (-4))
      (centerPosition (localWidth ν r) y₀) (H/2*localWidth ν r)
      ((1+ζ)*H*localGauge ν r) ((1-ε)*H*localGauge ν r) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  let t := centerTime r y₀
  let z := centerPosition (localWidth ν r) y₀
  let Z := localField ν hr t z Z₀
  have hz : GlobalEnvelope Z := (h.2.1.1.in_local hν hr hr' t z).2.1
  have hf : Z ∉ confinedFailure (-5) H ε ζ := h.2.2.2.2.2
  have ha := hY.crossing hν hr hr' (by linarith only [hH]) hy
  have hg : (-5:ℚ)+1 = -4 := by norm_num
  have hd : DetourControl (localField ν hr t z Y) Z (-5) H ((1+ζ)*H) := by
    refine ⟨hH,?_,hz,fun he => hf (Or.inl he),
      SameSpatialActions.ball hr hW hQ t h.2.2.2.2.1.2.2.2,?_⟩
    · nlinarith only [hH,hζ]
    rw [hg]
    exact ha.mono le_rfl le_rfl le_rfl hM
  have hk : 0 ≤ (1-ε)*H := mul_nonneg (by linarith only [hε]) (by linarith only [hH])
  have hh := hd.layer hk (fast_contact hz (fun h' => hf (Or.inr h')))
  rw [hg] at hh
  exact hh.world hν hr'

end FPP3
