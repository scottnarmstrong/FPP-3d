module

public import FPP3.Braids.MeetingNet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A meeting in each short interval forces a small uniform diameter
-/

public section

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
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


theorem TrackHolder.graph (hm : TrackHolder a b R w) (hR : 0 ≤ R)
    (hc : a ≤ c) (hd : d ≤ b) (hl : l ∈ Icc c d) :
    trackGraph c d w ⊆ {p | dist (w l) p.2 ≤ R * √((d:ℝ)-c)} := by
  refine closure_minimal ?_ (isClosed_le (continuous_const.dist continuous_snd) continuous_const)
  rintro _ ⟨o,ho,rfl⟩
  have hh := Icc_subset_Icc hc hd
  exact (hm l (hh hl) o (hh ho)).trans
    (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (interval_time_gap hl ho)) hR)

theorem local_meeting_diameter (hm : TrackHolder a b R w) (hm' : TrackHolder a b R w')
    (hR : 0 ≤ R) (hc : a ≤ c) (hd : d ≤ b) (hl : l ∈ Icc c d)
    (hg : ¬ Disjoint (trackGraph c d w) (trackGraph c d w')) :
    dist (w l) (w' l) ≤ 2*R*√((d:ℝ)-c) := by
  by_contra! hh
  refine hg (disjoint_left.mpr ?_)
  intro p hp hp'
  have hu : dist (w l) p.2 ≤ R * √((d:ℝ)-c) := hm.graph hR hc hd hl hp
  have hv : dist (w' l) p.2 ≤ R * √((d:ℝ)-c) := hm'.graph hR hc hd hl hp'
  rw [dist_comm] at hv
  linarith only [hu,hv,hh,dist_triangle (w l) p.2 (w' l)]

theorem short_interval_around (hh : 0 ≤ h) (ht : 4*h ≤ b-a)
    (hl : l ∈ Icc a b) :
    ∃ c d : ℚ, a ≤ c ∧ d ≤ b ∧ l ∈ Icc c d ∧ d-c = 2*h := by
  rcases le_total (l+2*h) b with he|he
  · exact ⟨l,l+2*h,hl.1,he,⟨le_rfl,by linarith⟩,by ring⟩
  exact ⟨l-2*h,l,by linarith,hl.2,⟨by linarith,le_rfl⟩,by ring⟩

theorem MeetsEvery.diameter (hg : MeetsEvery a b (2*(h:ℝ)) w w')
    (hh : 0 ≤ h) (ht : 4*h ≤ b-a) (hR : 0 ≤ R)
    (hm : TrackHolder a b R w) (hm' : TrackHolder a b R w') (hl : l ∈ Icc a b) :
    dist (w l) (w' l) ≤ 2*R*√(2*(h:ℝ)) := by
  obtain ⟨c,d,hc,hd,hl',he⟩ := short_interval_around hh ht hl
  have he' : (d:ℝ)-c = 2*(h:ℝ) := by exact_mod_cast he
  have hp := local_meeting_diameter hm hm' hR hc hd hl' (hg c d hc hd he'.symm.le)
  rwa [he'] at hp

theorem MeetsEvery.mono (hg : MeetsEvery a b s w w') (hs : s ≤ t) :
    MeetsEvery a b t w w' :=
  fun _ _ hc hd he => hg _ _ hc hd (hs.trans he)

end FPP3
