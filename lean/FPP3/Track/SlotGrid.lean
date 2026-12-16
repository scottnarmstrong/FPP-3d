module

public import FPP3.Track.CompactLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common finite grid under the independent block law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ}

variable {X Y : RationalField} {x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ} {i : Fin M}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}
variable {p q : Fin (M+1) → BraidSpace} {G : Finset BraidSpace}
    {U V' : Fin M → RationalField} {f g : ℕ → BraidSpace}

/-- The selected grid is deterministic. Off an event of probability at most
the reciprocal of the number of blocks, its minimum stays in the central
interval and every competitor within three heights has short steps. -/
theorem SlowLaw.slot_grid (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (ν : ProbabilityMeasure RationalField),
      SlowBase ν ρ → ∀ (n M : ℕ), 1 ≤ n → M = 2^(1099*n/50) →
      ∀ (W : ℚ) (H S R : ℝ), 1 ≤ H → C*(H+(n:ℝ))^8 ≤ (W:ℝ) →
        C*(H+(n:ℝ))*(W:ℝ)*2^n ≤ S →
        C*(H+(n:ℝ))*(W:ℝ)^2*√((M:ℝ)*2^n) ≤ R →
        FutureMoment ν (2*(W:ℝ)*M) →
        ∃ G : Finset BraidSpace, 0 ∈ G ∧ (∀ x ∈ G, dist x 0 ≤ R) ∧
          (Measure.pi (fun _ : Fin M => (ν : Measure RationalField))).real
            {X | ¬SlotSafe X G W H S} ≤ 1 / (M:ℝ) := by
  obtain ⟨C,hC,hh⟩ := SlowLaw.chain_bounds hρ hr
  have hc : 1 ≤ C := by linarith only [hC]
  refine ⟨C,hc,?_⟩
  intro ν hν n M _ hm W H S R hH hw hS hR hf
  obtain ⟨r,hs,hr',he⟩ := hh ν hν n M hm W H hH hw hf
  obtain ⟨E,hk,hx,hp⟩ := track_law_compact hν.composes hs.blocks he
  obtain ⟨G,hG,hg,hu⟩ := track_grid_compact hk hx hs hm hr'
    (hs.target_budget hC hS) (hs.target_radius hc hR)
  refine ⟨G,hG,hg,?_⟩
  rw [track_slot_failure hν.independent hν.stationary hs.width_pos]
  refine le_trans (measureReal_mono ?_) hp
  intro X h hX
  exact h (hu X hX)

end FPP3
