module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowShortTubes
public import FPP3.Slow.SlowSpatialRegion
public import FPP3.Slow.SlowTail
public import FPP3.Braids.SpaceTimeMesh
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximation by costs in space-time boxes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

theorem slow_band_length (h : SlowEnvelope P F M L)
    (he : b*s < a*δ) (H : ℝ) :
    ∀ᶠ j in atTop, b * (s * L j + slowWidth M j (L j) * (H*√s)) + 1 ≤ a*(δ*L j) := by
  have ht := ((tendsto_const_nhds (x := s)).add
    ((slow_width_ratio h).mul_const (H*√s))).const_mul b
  have hu := ht.add ((tendsto_slow_length h).inv_tendsto_atTop)
  rw [zero_mul,add_zero,add_zero] at hu
  filter_upwards [hu.eventually (ge_mem_nhds he)] with j hj
  have hl := slow_length_pos h j
  change b*(s+slowWidth M j (L j)/L j*(H*√s)) + (L j)⁻¹ ≤ a*δ at hj
  field_simp at hj
  linarith only [hj]

theorem slow_short_time_band (h : SlowEnvelope P F M L)
    (ha : 0 < a) (hb : 0 ≤ b) (hδ : 0 < δ) (hA : 0 < A) (H : ℝ) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, ∀ t u : ℝ, u-t = A/N →
      ∀ x y : BraidSpace, dist x y ≤ H*√(A/N) →
        ∀ ρ : Pt 2 → ℝ, (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
          PriceClearance (timeBand (L j) δ t) ρ (slowPoint L M j t x) (slowPoint L M j u y) := by
  have ht := ((tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop A).const_mul b
  rw [mul_zero] at ht
  filter_upwards [ht.eventually (gt_mem_nhds (mul_pos ha hδ)),eventually_gt_atTop 0] with N he hN
  filter_upwards [slow_band_length h he H] with j hj
  intro t u hu x y hxy ρ hρ
  have htu : t ≤ u := by rw [← sub_nonneg,hu]; positivity
  have hl := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hl
  have hh := braidPoint_dist_upper hl.le hw.le htu x y
  rw [hu] at hh
  refine timeBand_clearance ha hρ (braidPoint_lon _ _ _ _) ?_
  exact le_trans (add_le_add (mul_le_mul_of_nonneg_left (hh.trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left hxy hw.le))) hb) le_rfl) hj

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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
variable {η₀ : ℝ}

def SlowBoxClearance (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (δ B H s t u : ℝ)
    (ρ : Pt 2 → ℝ) : Prop :=
  ∀ x y : BraidSpace, ‖x‖ ≤ B → dist x y ≤ H*√s →
    PriceClearance (spaceTimeBox (L j) (slowWidth M j (L j)) δ t x) ρ (slowPoint L M j t x) (slowPoint L M j u y)

theorem slow_box_clearance_failure [IsFiniteMeasure μ] (hw : 0 ≤ slowWidth M j (L j))
    (hH : 0 ≤ H) (hN : 1 ≤ N) (hB : B ≤ (R:ℝ)) (hR : meshRadius N ≤ √s)
    (hs : √s ≤ δ/2) (ha : 0 ≤ A) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : ∀ x y : BraidSpace, dist x y ≤ H*√s →
      ∀ ρ : Pt 2 → ℝ, (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
        PriceClearance (timeBand (L j) δ t) ρ (slowPoint L M j t x) (slowPoint L M j u y))
    (h : ∀ v : BraidSpace, μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v))} ≤ ENNReal.ofReal A) :
    μ.real {ω | ¬ SlowBoxClearance L M j δ B H s t u (convolutionDensity f σ ω)} ≤ (Fintype.card (WindowMesh R N) : ℝ) * A := by
  let D (v : BraidSpace) : Set (WhiteNoiseConfig (Pt 2)) := {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v))}
  refine finite_failure_union (A := fun i => D (windowPoint R N i)) ?_ ?_
  · intro ω hω
    by_contra he
    apply hω
    intro x y hx hy
    refine (ht x y hy (convolutionDensity f σ ω) (fun z => hb _)).inter ?_
    have hf : SlowStepClearance L M j (spatialRegion (slowWidth M j (L j)) δ {x}) {x} B H s t u
        (convolutionDensity f σ ω) := by
      refine slow_step_clearance hw hH hN hB hR hs ?_
      intro i p q hp hq
      by_contra h'
      exact he (mem_iUnion.mpr ⟨i,p,q,hp,hq,h'⟩)
    have hh := hf x (mem_singleton x) hx y hy
    simpa only [spatialRegion,mem_singleton_iff,exists_eq_left,ofPred_mem_eq] using hh
  · intro i
    exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top (h _)).trans_eq (ENNReal.toReal_ofReal ha)

theorem slow_box_step_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hA : 0 < A) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = A/N →
        μ.real {ω | ¬ SlowBoxClearance L M j δ B H (A/N) t u (convolutionDensity f σ ω)} ≤ D/(N:ℝ)^2 := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨R,hR⟩ := exists_nat_ge B
  obtain ⟨C,hC,hc⟩ := slow_small_shifted_tube hμ hrad hf hσ ha hb hX h (by positivity : 0 < H+1)
  obtain ⟨D,hD,hd⟩ := slow_spatial_union_tail h.1.1 hC hδ R hA
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  refine ⟨D,hD,?_⟩
  filter_upwards [short_grid hA hδ,slow_short_time_band h ha hb' hδ hA H] with N hN ht
  obtain ⟨hN,hp,hq,hw,hm⟩ := hN
  filter_upwards [hc _ hp hq,ht] with j hj ht'
  intro t u he
  refine le_trans ?_ (hd N hN _ rfl)
  apply slow_box_clearance_failure (slowWidth_pos h.1 j (slow_length_pos h j)).le
    hH hN hR hm hw (by positivity) hb (ht' _ _ he)
  exact fun v => hj _ _ he v _ (by positivity)


end

end FPP3
