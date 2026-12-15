module

public import FPP3.Braids.ShortTubes
public import FPP3.Braids.SpatialRegion
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Time and space constraints for short near minimizers
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {E E₁ E₂ : Set BraidSpace} {N R : ℕ} {A : ℝ}
variable {D : ℝ}

def timeBand (D δ t : ℝ) : Set (Pt 2) :=
  {z | |Pt.lon z - t*D| ≤ δ*D + 1}

def spaceTimeBox (D W δ t : ℝ) (x : BraidSpace) : Set (Pt 2) :=
  timeBand D δ t ∩ transverseTube W δ x

theorem timeBand_disjoint (hD : 0 < D) (hw : 2 ≤ δ*D) (he : 3*δ < |t-u|) :
    Disjoint (timeBand D δ t) (timeBand D δ u) := by
  rw [Set.disjoint_left]
  intro z ht hu
  change |Pt.lon z - t*D| ≤ δ*D + 1 at ht
  change |Pt.lon z - u*D| ≤ δ*D + 1 at hu
  rw [abs_sub_comm] at ht
  have hh := (abs_sub_le _ (Pt.lon z) _).trans (add_le_add ht hu)
  rw [← sub_mul,abs_mul,abs_of_pos hD] at hh
  linarith only [hh,hw,mul_lt_mul_of_pos_right he hD]

theorem spaceTimeBox_disjoint (hD : 0 < D) (hw : 2 ≤ δ*D)
    (hW : 0 < W) (hw' : 2 ≤ δ*W) (he : 3*δ < |t-u| ∨ 3*δ < dist x y) :
    Disjoint (spaceTimeBox D W δ t x) (spaceTimeBox D W δ u y) := by
  rcases he with he | he
  · exact (timeBand_disjoint hD hw he).mono inter_subset_left inter_subset_left
  · have hh := spatialRegion_disjoint (E₁ := {x}) (E₂ := {y}) hW hw'
      (by simpa using he)
    rw [Set.disjoint_left] at hh ⊢
    intro z hz hz'
    exact hh (a := z) ⟨x,mem_singleton _,hz.2⟩ ⟨y,mem_singleton _,hz'.2⟩

theorem lon_dist (p q : Pt 2) : |Pt.lon p - Pt.lon q| ≤ dist p q := by
  rw [← Pt.lon_sub,dist_eq_norm]
  exact abs_lon_le_norm _

theorem timeBand_clearance (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hl : Pt.lon u₁ = t*D) (he : b * dist u₁ u₂ + 1 ≤ a*(δ*D)) :
    PriceClearance (timeBand D δ t) ρ u₁ u₂ := by
  have hh (p q : Pt 2) : a*dist p q ≤ passageTime ρ p q ∧ passageTime ρ p q ≤ b*dist p q := by
    rw [← Infra.TimeConstant.passage_eq_surface]
    exact Infra.TimeConstant.passage_bounds ha.le hb p q
  intro z hz p hp
  have hn := (mul_nonneg ha.le dist_nonneg).trans (hh z u₂).1
  have hd : dist z u₁ ≤ δ*D := by
    rw [dist_comm]
    apply le_of_mul_le_mul_left _ ha
    linarith only [he,hz,hn,(hh u₁ z).1,(hh u₁ u₂).2]
  change |Pt.lon p - t*D| ≤ δ*D+1
  rw [← hl,add_comm]
  exact (lon_dist _ _).trans ((dist_triangle _ z _).trans (add_le_add (mem_closedBall.mp hp) hd))

theorem PriceClearance.inter {T : Set (Pt 2)}
    (h : PriceClearance S ρ u₁ u₂) (h' : PriceClearance T ρ u₁ u₂) :
    PriceClearance (S ∩ T) ρ u₁ u₂ :=
  fun z hz => subset_inter (h z hz) (h' z hz)

theorem band_length (h : CriticalRecords P F M L)
    (he : b*s < a*δ) (H : ℝ) :
    ∀ᶠ j in atTop, b * (s * L j + recordWidth M j (L j) * (H*√s)) + 1 ≤ a*(δ*L j) := by
  have ht := ((tendsto_const_nhds (x := s)).add
    ((critical_width_ratio h).mul_const (H*√s))).const_mul b
  have hu := ht.add ((tendsto_critical_length h).inv_tendsto_atTop)
  rw [zero_mul,add_zero,add_zero] at hu
  filter_upwards [hu.eventually (ge_mem_nhds he)] with j hj
  have hl := critical_length_pos h j
  change b*(s+recordWidth M j (L j)/L j*(H*√s)) + (L j)⁻¹ ≤ a*δ at hj
  field_simp at hj
  linarith only [hj]

theorem short_time_band (h : CriticalRecords P F M L)
    (ha : 0 < a) (hb : 0 ≤ b) (hδ : 0 < δ) (hA : 0 < A) (H : ℝ) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, ∀ t u : ℝ, u-t = A/N →
      ∀ x y : BraidSpace, dist x y ≤ H*√(A/N) →
        ∀ ρ : Pt 2 → ℝ, (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
          PriceClearance (timeBand (L j) δ t) ρ (recordPoint L M j t x) (recordPoint L M j u y) := by
  have ht := ((tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop A).const_mul b
  rw [mul_zero] at ht
  filter_upwards [ht.eventually (gt_mem_nhds (mul_pos ha hδ)),eventually_gt_atTop 0] with N he hN
  filter_upwards [band_length h he H] with j hj
  intro t u hu x y hxy ρ hρ
  have htu : t ≤ u := by rw [← sub_nonneg,hu]; positivity
  have hl := critical_length_pos h j
  have hw := recordWidth_pos h.1 j hl
  have hh := braidPoint_dist_upper hl.le hw.le htu x y
  rw [hu] at hh
  refine timeBand_clearance ha hρ (braidPoint_lon _ _ _ _) ?_
  exact le_trans (add_le_add (mul_le_mul_of_nonneg_left (hh.trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left hxy hw.le))) hb) le_rfl) hj

end FPP3
