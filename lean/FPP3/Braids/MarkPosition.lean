module

public import FPP3.Braids.CaughtSegment
public import FPP3.Braids.PathLocalPosition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A position bound from any visit inside the mark window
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


theorem markTime_subset (r : ℚ) (y : MarkCenter) :
    Icc (markStart r y) (markStop r y) ⊆ Icc (0:ℚ) 1 :=
  Icc_subset_Icc (le_max_left _ _) (min_le_left _ _)

theorem siteTime_in_mark (hr : 0 < r) (ht : t ∈ Icc (0:ℚ) 1) (z : BraidSpace) (W : ℝ) :
    t ∈ Icc (markStart r (markCenter r W t z)) (markStop r (markCenter r W t z)) := by
  obtain ⟨hl,hu⟩ := markCenter_time hr W t z
  exact ⟨max_le ht.1 (by linarith only [hr,hl]),le_min ht.2 (by linarith only [hr,hu])⟩

theorem markTime_local (hr : 0 < r) (ht : t ∈ Icc (0:ℚ) 1)
    (hs : s ∈ Icc (markStart r (markCenter r W t z)) (markStop r (markCenter r W t z))) :
    |(localTime r t s:ℝ)| ≤ 13 := by
  have hh := mark_horizon hr ht z W
  have he := hh.sub ((localTime_strict hr t).monotone hs.1)
    ((localTime_strict hr t).monotone hs.2)
  exact abs_le.mpr ⟨he.2.2.2.1,he.2.2.2.2⟩

noncomputable def markReach (L K B : ℝ) :=
  mobilityFactor L K * pathScale B 26 + 1

theorem markReach_nonneg (L K : ℝ) (hB : 1 ≤ B) : 0 ≤ markReach L K B := by
  have h₁ := zero_le_one.trans (mobilityFactor_one L K)
  have h₂ := zero_le_one.trans (pathScale_one hB (by norm_num : (0:ℝ) ≤ 26))
  unfold markReach
  positivity

theorem FreeNear.in_mark (hw : FreeNear X ℓ p₀ V w) (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hc : LocalCorrection (localField ν hr t z X) r L₀)
    (hL : 0 ≤ L₀) (hK : 0 ≤ K) (hV : V ≤ K*localGauge ν r)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100)) (hB : 1 ≤ B)
    (hy : y₀ = markCenter r (localWidth ν r) t z)
    (hs : s ∈ Icc (markStart r y₀) (markStop r y₀))
    (hl : l ∈ Icc (markStart r y₀) (markStop r y₀))
    (he : dist (w s) z ≤ B*localWidth ν r) :
    dist (w l) (centerPosition (localWidth ν r) y₀) ≤ markReach L₀ K B*localWidth ν r := by
  subst y₀
  have hs' := markTime_local hr ht hs
  have hl' := markTime_local hr ht hl
  have hd : arcDuration s l / (r:ℝ) ≤ 26 := by
    rw [← localTime_duration hr t,arcDuration,abs_le]
    constructor <;> linarith only [(abs_le.mp hs').1,(abs_le.mp hs').2,
      (abs_le.mp hl').1,(abs_le.mp hl').2]
  have hu := hw.local_position hx.1 hx.2 hℓ hν hr hr' ht
    (hx.1.in_local hν hr hr' t z).2.1 hc hL hK hV hv (markTime_subset _ _ hs)
    hB (by norm_num : (1:ℝ) ≤ 26) (hs'.trans (by norm_num)) he (markTime_subset _ _ hl)
  rw [max_eq_left hd] at hu
  rw [markReach,add_mul,one_mul]
  exact (dist_triangle _ z _).trans (add_le_add hu
    (markCenter_position (localWidth_pos hν (by exact_mod_cast hr) hr') r t z))

end FPP3
