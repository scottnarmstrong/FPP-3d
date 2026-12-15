module

public import FPP3.Braids.CriticalWidth
public import FPP3.Braids.MeshCount
public import FPP3.Braids.RegionalLibrary
public import FPP3.Braids.ShortTubes
public import FPP3.Braids.TransverseTube
public import FPP3.Braids.WindowMesh
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Noise near a spatial set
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

def spatialRegion (W δ : ℝ) (E : Set BraidSpace) : Set (Pt 2) :=
  {z | ∃ x ∈ E, z ∈ transverseTube W δ x}

theorem tube_subset_region (hW : 0 ≤ W) (hx : x ∈ E) (hd : dist x v ≤ δ/2) :
    transverseTube W (δ/2) v ⊆ spatialRegion W δ E := by
  intro z hz
  refine ⟨x,hx,?_⟩
  change dist (Pt.tr z) (W • x) ≤ δ*W+1
  change dist (Pt.tr z) (W • v) ≤ δ/2*W+1 at hz
  refine (dist_triangle _ (W • v) _).trans ?_
  rw [dist_eq_norm (W • v),← smul_sub,norm_smul,Real.norm_of_nonneg hW,
    ← dist_eq_norm,dist_comm v x]
  linarith only [hz,mul_le_mul_of_nonneg_left hd hW]

theorem region_clearance (hW : 0 ≤ W) (hx : x ∈ E) (hd : dist x v ≤ δ/2)
    (h : PriceClearance (transverseTube W (δ/2) v) ρ u₁ u₂) :
    PriceClearance (spatialRegion W δ E) ρ u₁ u₂ :=
  fun z hz => (h z hz).trans (tube_subset_region hW hx hd)

theorem spatialRegion_disjoint (hW : 0 < W) (hwide : 2 ≤ δ*W)
    (hsep : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    Disjoint (spatialRegion W δ E₁) (spatialRegion W δ E₂) := by
  rw [Set.disjoint_left]
  rintro z ⟨x,hx,h₁⟩ ⟨y,hy,h₂⟩
  change dist (Pt.tr z) (W • x) ≤ δ*W+1 at h₁
  change dist (Pt.tr z) (W • y) ≤ δ*W+1 at h₂
  rw [dist_comm] at h₁
  have hl := (dist_triangle _ (Pt.tr z) _).trans (add_le_add h₁ h₂)
  rw [dist_eq_norm,← smul_sub,norm_smul,Real.norm_of_nonneg hW.le,← dist_eq_norm] at hl
  linarith only [mul_lt_mul_of_pos_left (hsep x hx y hy) hW,hl,hwide]

theorem tendsto_critical_width (h : CriticalRecords P F M L) :
    Tendsto (fun j => recordWidth M j (L j)) atTop atTop :=
  Real.tendsto_sqrt_atTop.comp
    ((tendsto_critical_length h).atTop_mul_atTop₀ (tendsto_critical_scale h))

theorem spatialRegion_eventually (h : CriticalRecords P F M L)
    (hδ : 0 < δ) (hsep : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) :
    ∀ᶠ j in atTop, Disjoint (spatialRegion (recordWidth M j (L j)) δ E₁)
      (spatialRegion (recordWidth M j (L j)) δ E₂) := by
  have ht := Tendsto.const_mul_atTop hδ (tendsto_critical_width h)
  filter_upwards [ht.eventually (eventually_ge_atTop 2)] with j hj
  exact spatialRegion_disjoint (recordWidth_pos h.1 j (critical_length_pos h j)) hj hsep

def StepClearance (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (S : Set (Pt 2)) (E : Set BraidSpace)
    (B H s t u : ℝ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ x ∈ E, ‖x‖ ≤ B → ∀ y, dist x y ≤ H*√s →
    PriceClearance S ρ (recordPoint L M j t x) (recordPoint L M j u y)

theorem step_clearance (hw : 0 ≤ recordWidth M j (L j)) (hH : 0 ≤ H)
    (hN : 1 ≤ N) (hB : B ≤ (R:ℝ)) (hR : meshRadius N ≤ √s) (hs : √s ≤ δ/2)
    (h : ∀ i, ∀ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s → ‖y‖ ≤ (H+1)*√s →
      PriceClearance (transverseTube (recordWidth M j (L j)) (δ/2) (windowPoint R N i)) ρ
        (recordPoint L M j t (x+windowPoint R N i)) (recordPoint L M j u (y+windowPoint R N i))) :
    StepClearance L M j (spatialRegion (recordWidth M j (L j)) δ E) E B H s t u ρ := by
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

theorem mesh_clearance_bound [IsFiniteMeasure μ] (hw : 0 ≤ recordWidth M j (L j))
    (hH : 0 ≤ H) (hN : 1 ≤ N) (hB : B ≤ (R:ℝ)) (hR : meshRadius N ≤ √s)
    (hs : √s ≤ δ/2) (ha : 0 ≤ A)
    (h : ∀ v : BraidSpace, μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v))} ≤ ENNReal.ofReal A) :
    μ.real {ω | ¬ StepClearance L M j (spatialRegion (recordWidth M j (L j)) δ E) E B H s t u
      (convolutionDensity f σ ω)} ≤ (Fintype.card (WindowMesh R N) : ℝ) * A := by
  let D (v : BraidSpace) : Set (WhiteNoiseConfig (Pt 2)) := {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v))}
  refine finite_failure_union (A := fun i => D (windowPoint R N i)) ?_ ?_
  · intro ω hω
    by_contra he
    apply hω
    refine step_clearance hw hH hN hB hR hs ?_
    intro i x y hx hy
    by_contra h'
    exact he (mem_iUnion.mpr ⟨i,x,y,hx,hy,h'⟩)
  · intro i
    exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top (h _)).trans_eq (ENNReal.toReal_ofReal ha)

theorem short_step_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → √s ≤ δ/2 → ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = s → ∀ (E : Set BraidSpace) (B : ℝ) (N R : ℕ),
      1 ≤ N → B ≤ (R:ℝ) → meshRadius N ≤ √s →
      μ.real {ω | ¬ StepClearance L M j (spatialRegion (recordWidth M j (L j)) δ E) E B H s t u
      (convolutionDensity f σ ω)} ≤ (Fintype.card (WindowMesh R N) : ℝ) *
      (2*exp (-((δ/2)^2/(C*s^((3:ℝ)/10))))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := small_shifted_tube hμ hrad hf hσ ha hb hX h (by positivity : 0 < H+1)
  refine ⟨C,hC,?_⟩
  intro s hs hs' hη
  filter_upwards [hh s hs hs'] with j hj
  intro t u he E B N R hN hB hR
  apply mesh_clearance_bound (recordWidth_pos h.1 j (critical_length_pos h j)).le
    hH hN hB hR hη (by positivity)
  exact fun v => hj t u he v _ (by positivity)

end FPP3
