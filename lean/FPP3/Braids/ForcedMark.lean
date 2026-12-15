module

public import FPP3.Braids.MarkContact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The deterministic meeting mark after a successful change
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


noncomputable def markingRadius (L M : ℝ) := markReach L (2*M) M

theorem markingRadius_nonneg (L : ℝ) (hM : 1 ≤ M) : 0 ≤ markingRadius L M :=
  markReach_nonneg L _ hM

theorem ControlledMove.marked (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hl : MarkLevel L₀ H ε ζ θ) (hM : H ≤ M)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (hw : RivalPrefixes X ℓ p₀ q₀ t z B V) (hV : V ≤ localGauge ν r)
    (hB : B ≤ localWidth ν r) :
    MarkedMeeting Z₀ ℓ p₀ q₀ (θ*H*localGauge ν r) (markingRadius L₀ M) r
      (localWidth ν r) (markCenter r (localWidth ν r) t z) := by
  let W := localWidth ν r
  let Q := localGauge ν r
  let y := markCenter r W t z
  have hp := h.priced hν hr' hL ht hl hM hy hx
  have hQ : 0 < Q := localGauge_pos hν (by exact_mod_cast hr) hr'
  have hs {p : BraidSpace} {f : RationalTrajectory} (hf : FreeNear X ℓ p V f)
      (hd : dist (f t) z ≤ B) :
      PrefixSaving X Z₀ ℓ p (markStart r y) (markSaving L₀ H Q) f := by
    obtain ⟨hH,_,_,hε,hζ,_,he,hb,_⟩ := hl
    exact h.saving hν hr' hL ht hH hM hy hε.le hζ.2 he hx hℓ hb hv hf hV (hd.trans hB)
  obtain ⟨w,w',hw,hw',hd,hd',hh⟩ := hw
  obtain ⟨ha,hb,hc⟩ := hp.changes hl hL hQ hM (hs hw hd) (hs hw' hd') hℓ
    (innerStart_nonneg hr hy) (siteTime_in_mark hr ht z W).1 hh
  unfold MarkedMeeting
  rw [← markStart_eq hy,← innerStop_eq]
  refine ⟨ha,hb,?_⟩
  intro f hf
  exact (hc f hf).position h.1.1 hℓ hν hr hr' ht h.2.2 hL
    (by linarith only [hl.1]) hM hv rfl hy

end FPP3
