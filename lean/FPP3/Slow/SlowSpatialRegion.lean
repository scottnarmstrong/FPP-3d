module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowShortTubes
public import FPP3.Slow.SlowTail
public import FPP3.Braids.RegionalStepBound
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximation by exterior-measurable costs on a fine grid
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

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

theorem tendsto_slow_width (h : SlowEnvelope P F M L) :
    Tendsto (fun j => slowWidth M j (L j)) atTop atTop :=
  Real.tendsto_sqrt_atTop.comp
    ((tendsto_slow_length h).atTop_mul_atTop₀ (tendsto_slow_scale h))

theorem slow_spatialRegion_eventually (h : SlowEnvelope P F M L)
    (hδ : 0 < δ) (hsep : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    ∀ᶠ j in atTop, Disjoint (spatialRegion (slowWidth M j (L j)) δ E₁)
      (spatialRegion (slowWidth M j (L j)) δ E₂) := by
  have ht := Tendsto.const_mul_atTop hδ (tendsto_slow_width h)
  filter_upwards [ht.eventually (eventually_ge_atTop 2)] with j hj
  exact spatialRegion_disjoint (slowWidth_pos h.1 j (slow_length_pos h j)) hj hsep

def SlowStepClearance (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (S : Set (Pt 2)) (E : Set BraidSpace)
    (B H s t u : ℝ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ x ∈ E, ‖x‖ ≤ B → ∀ y, dist x y ≤ H*√s →
    PriceClearance S ρ (slowPoint L M j t x) (slowPoint L M j u y)

theorem slow_step_clearance (hw : 0 ≤ slowWidth M j (L j)) (hH : 0 ≤ H)
    (hN : 1 ≤ N) (hB : B ≤ (R:ℝ)) (hR : meshRadius N ≤ √s) (hs : √s ≤ δ/2)
    (h : ∀ i, ∀ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s → ‖y‖ ≤ (H+1)*√s →
      PriceClearance (transverseTube (slowWidth M j (L j)) (δ/2) (windowPoint R N i)) ρ
        (slowPoint L M j t (x+windowPoint R N i)) (slowPoint L M j u (y+windowPoint R N i))) :
    SlowStepClearance L M j (spatialRegion (slowWidth M j (L j)) δ E) E B H s t u ρ := by
  intro x hx hx' y hy
  obtain ⟨i,hi⟩ := windowPoint_cover hN (hx'.trans hB)
  let v := windowPoint R N i
  have hxv : dist x v ≤ √s := hi.trans hR
  apply region_clearance hw hx (hxv.trans hs)
  have he : ‖x-v‖ ≤ (H+1)*√s := by
    rw [← dist_eq_norm,add_mul,one_mul]
    exact hxv.trans (le_add_of_nonneg_left (mul_nonneg hH (sqrt_nonneg _)))
  have he' : ‖y-v‖ ≤ (H+1)*√s := by
    rw [← dist_eq_norm,add_mul,one_mul]
    rw [dist_comm] at hy
    exact (dist_triangle _ x _).trans (add_le_add hy hxv)
  simpa only [v,sub_add_cancel] using h i (x-v) (y-v) he he'

theorem slow_mesh_clearance_bound [IsFiniteMeasure μ] (hw : 0 ≤ slowWidth M j (L j))
    (hH : 0 ≤ H) (hN : 1 ≤ N) (hB : B ≤ (R:ℝ)) (hR : meshRadius N ≤ √s)
    (hs : √s ≤ δ/2) (ha : 0 ≤ A)
    (h : ∀ v : BraidSpace, μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v))} ≤ ENNReal.ofReal A) :
    μ.real {ω | ¬ SlowStepClearance L M j (spatialRegion (slowWidth M j (L j)) δ E) E B H s t u
      (convolutionDensity f σ ω)} ≤ (Fintype.card (WindowMesh R N) : ℝ) * A := by
  let D (v : BraidSpace) : Set (WhiteNoiseConfig (Pt 2)) := {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (slowWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (slowPoint L M j t (x+v)) (slowPoint L M j u (y+v))}
  refine finite_failure_union (A := fun i => D (windowPoint R N i)) ?_ ?_
  · intro ω hω
    by_contra he
    apply hω
    refine slow_step_clearance hw hH hN hB hR hs ?_
    intro i x y hx hy
    by_contra h'
    exact he (mem_iUnion.mpr ⟨i,x,y,hx,hy,h'⟩)
  · intro i
    exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top (h _)).trans_eq (ENNReal.toReal_ofReal ha)

theorem slow_short_step_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → √s ≤ δ/2 → ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = s → ∀ (E : Set BraidSpace) (B : ℝ) (N R : ℕ),
      1 ≤ N → B ≤ (R:ℝ) → meshRadius N ≤ √s →
      μ.real {ω | ¬ SlowStepClearance L M j (spatialRegion (slowWidth M j (L j)) δ E) E B H s t u
      (convolutionDensity f σ ω)} ≤ (Fintype.card (WindowMesh R N) : ℝ) *
      (2*exp (-((δ/2)^2/(C*s^(slowIndex M))))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slow_small_shifted_tube hμ hrad hf hσ ha hb hX h (by positivity : 0 < H+1)
  refine ⟨C,hC,?_⟩
  intro s hs hs' hη
  filter_upwards [hh s hs hs'] with j hj
  intro t u he E B N R hN hB hR
  apply slow_mesh_clearance_bound (slowWidth_pos h.1 j (slow_length_pos h j)).le
    hH hN hB hR hη (by positivity)
  exact fun v => hj t u he v _ (by positivity)

theorem slow_regional_step_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hA : 0 < A) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = A/N → ∀ E : Set BraidSpace,
        μ.real {ω | ¬ SlowStepClearance L M j (spatialRegion (slowWidth M j (L j)) δ E) E B H (A/N) t u
      (convolutionDensity f σ ω)} ≤ D/(N:ℝ)^2 := by
  obtain ⟨R,hR⟩ := exists_nat_ge B
  obtain ⟨C,hC,hc⟩ := slow_short_step_bound hμ hrad hf hσ ha hb hX h hH hδ
  obtain ⟨D,hD,hd⟩ := slow_spatial_union_tail h.1.1 hC hδ R hA
  refine ⟨D,hD,?_⟩
  filter_upwards [short_grid hA hδ] with N hN
  obtain ⟨hN,hp,hq,hw,hm⟩ := hN
  filter_upwards [hc _ hp hq hw] with j hj
  intro t u he E
  exact (hj t u he E B N R hN hR hm).trans (hd N hN _ rfl)

end FPP3
