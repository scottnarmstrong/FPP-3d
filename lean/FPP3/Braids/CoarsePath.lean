module

public import FPP3.Braids.RetainedMeetings
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Full near paths tested on one coarse cylinder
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
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}


def CoarsePath (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (R K Λ τ : ℝ) (r : ℚ) (y : MarkCenter)
    (w : RationalTrajectory) :=
  FreeNear X ℓ p (min 1 τ * localGauge ν r) w ∧
  TracksIn (testStart r y) (testStop r y) R (testTrack ν r y w) ∧
  TrackHolder (testStart r y) (testStop r y) Λ (testTrack ν r y w) ∧
  ActionLe X w (Icc (markStart r y) (markStop r y)) (markStart r y) (markStop r y)
    (K*localGauge ν r)

def CoarseStable (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (R K Λ τ δ : ℝ) (r : ℚ) (y : MarkCenter) :=
  ∀ w v, CoarsePath ν X ℓ p R K Λ τ r y w → CoarsePath ν X ℓ p R K Λ τ r y v →
    (∀ l ∈ Icc (testStart r y) (testStop r y),
      dist (testTrack ν r y w l) (testTrack ν r y v l) < δ) ∧
    MeetsEvery (testStart r y) (testStop r y) (1/5) (testTrack ν r y w) (testTrack ν r y v)

def TestOffer (ν : ProbabilityMeasure RationalField) (Y : RationalField)
    (ℓ : ℝ) (p : BraidSpace) (R K τ : ℝ) {r : ℚ} (hr : 0 < r) (y : MarkCenter)
    (w : RationalTrajectory) :=
  NearPrice (testField ν hr y Y) (testStart r y) (testStop r y)
    (endpointPrice (testStart r y) (testStop r y) (testPrices ν ℓ p r y Y))
    (2*R) (3*R) (2*τ) w ∧
  ActionLe (testField ν hr y Y) w (Icc (testStart r y) (testStop r y))
    (testStart r y) (testStop r y) (K+3)

def TestMove (ν : ProbabilityMeasure RationalField) (X Y : RationalField)
    (R C : ℝ) (r : ℚ) (y : MarkCenter) (a b : ℚ) (U : Set BraidSpace) :=
  PassageTransfer X Y a b U C ∧ PassageTransfer Y X a b U C ∧
  markStart r y ≤ a ∧ b ≤ markStop r y ∧
  ∀ x ∈ U, ‖localPoint (localWidth ν r) (testPoint ν r y) x‖ ≤ 2*R

theorem PathChange.tracksIn (h : PathChange a b s t (closedBall 0 (2*R)) w w')
    (hR : 0 ≤ R) (hw : TracksIn s t R w) :
    TracksIn s t (2*R) w' := by
  intro l hl
  rcases h.2.2 _ hl with he|he
  · rw [he]
    exact (hw _ hl).trans (by linarith only [hR])
  simpa only [mem_closedBall,dist_zero_right] using he.2

end FPP3
