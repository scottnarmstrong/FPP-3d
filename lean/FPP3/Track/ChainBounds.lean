module

public import FPP3.Track.RootScales
public import FPP3.Track.ChordTail
public import FPP3.Track.VolumeTail
public import FPP3.Track.Balanced
public import FPP3.Track.BillMin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous control of all four-height competitors at large dyadic scales
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem SlowLaw.chain_bounds (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ C : ℝ, 2 ≤ C ∧ ∀ (ν : ProbabilityMeasure RationalField),
      SlowBase ν ρ → ∀ (n M : ℕ), M = 2^(1099*n/50) →
      ∀ (W : ℚ) (H : ℝ), 1 ≤ H → C*(H+(n:ℝ))^8 ≤ (W:ℝ) →
      FutureMoment ν (2*(W:ℝ)*M) →
      ∃ r : ℝ, TrackScale W M ((2:ℝ)^n) r H ∧ 80*((1099*n/50:ℕ):ℝ) ≤ r ∧
        (ν : Measure RationalField).real {X | ¬TrackChords X W M ((2:ℝ)^n) r} ≤
          (2*(M:ℝ))⁻¹ := by
  obtain ⟨C,hC,hh⟩ := SlowLaw.chord_tail hρ hr
  have hc : 2 ≤ (10000*C)^8 :=
    le_trans (by linarith : 2 ≤ 10000*C) (le_self_pow₀ (by linarith) (by decide))
  refine ⟨(10000*C)^8,hc,?_⟩
  intro ν hν n M hm W H hH hw hf
  obtain ⟨v,hv,hn,hv',he⟩ := track_root_exists hC hH hw
  obtain ⟨hs,hb⟩ := track_scales_of_root (by linarith : 10000 ≤ v) he hm hn hH hv'
  exact ⟨v^2,hs,hb,(hh ν hν _ _ _ _ _ hs (track_blocks_root hm) hf).trans
    (track_tail_volume hC hv he hm hn)⟩

end FPP3
