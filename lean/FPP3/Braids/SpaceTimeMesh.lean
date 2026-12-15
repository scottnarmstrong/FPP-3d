module

public import FPP3.Braids.RegionalGrid
public import FPP3.Braids.RegionalStepBound
public import FPP3.Braids.ShiftSamples
public import FPP3.Braids.SpaceTimeBox
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint clearance and separation of local noise regions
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
variable {η₀ : ℝ}

def BoxClearance (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (δ B H s t u : ℝ)
    (ρ : Pt 2 → ℝ) : Prop :=
  ∀ x y : BraidSpace, ‖x‖ ≤ B → dist x y ≤ H*√s →
    PriceClearance (spaceTimeBox (L j) (recordWidth M j (L j)) δ t x) ρ (recordPoint L M j t x) (recordPoint L M j u y)

theorem box_clearance_failure [IsFiniteMeasure μ] (hw : 0 ≤ recordWidth M j (L j))
    (hH : 0 ≤ H) (hN : 1 ≤ N) (hB : B ≤ (R:ℝ)) (hR : meshRadius N ≤ √s)
    (hs : √s ≤ δ/2) (ha : 0 ≤ A) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : ∀ x y : BraidSpace, dist x y ≤ H*√s →
      ∀ ρ : Pt 2 → ℝ, (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
        PriceClearance (timeBand (L j) δ t) ρ (recordPoint L M j t x) (recordPoint L M j u y))
    (h : ∀ v : BraidSpace, μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v))} ≤ ENNReal.ofReal A) :
    μ.real {ω | ¬ BoxClearance L M j δ B H s t u (convolutionDensity f σ ω)} ≤ (Fintype.card (WindowMesh R N) : ℝ) * A := by
  let D (v : BraidSpace) : Set (WhiteNoiseConfig (Pt 2)) := {ω | ∃ x y : BraidSpace, ‖x‖ ≤ (H+1)*√s ∧ ‖y‖ ≤ (H+1)*√s ∧
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) (δ/2) v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v))}
  refine finite_failure_union (A := fun i => D (windowPoint R N i)) ?_ ?_
  · intro ω hω
    by_contra he
    apply hω
    intro x y hx hy
    refine (ht x y hy (convolutionDensity f σ ω) (fun z => hb _)).inter ?_
    have hf : StepClearance L M j (spatialRegion (recordWidth M j (L j)) δ {x}) {x} B H s t u
        (convolutionDensity f σ ω) := by
      refine step_clearance hw hH hN hB hR hs ?_
      intro i p q hp hq
      by_contra h'
      exact he (mem_iUnion.mpr ⟨i,p,q,hp,hq,h'⟩)
    have hh := hf x (mem_singleton x) hx y hy
    simpa only [spatialRegion,mem_singleton_iff,exists_eq_left,ofPred_mem_eq] using hh
  · intro i
    exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top (h _)).trans_eq (ENNReal.toReal_ofReal ha)

theorem box_step_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hA : 0 < A) :
    ∃ D : ℝ, 0 < D ∧ ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = A/N →
        μ.real {ω | ¬ BoxClearance L M j δ B H (A/N) t u (convolutionDensity f σ ω)} ≤ D/(N:ℝ)^2 := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨R,hR⟩ := exists_nat_ge B
  obtain ⟨C,hC,hc⟩ := small_shifted_tube hμ hrad hf hσ ha hb hX h (by positivity : 0 < H+1)
  obtain ⟨D,hD,hd⟩ := spatial_union_tail hC hδ R hA
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  refine ⟨D,hD,?_⟩
  filter_upwards [short_grid hA hδ,short_time_band h ha hb' hδ hA H] with N hN ht
  obtain ⟨hN,hp,hq,hw,hm⟩ := hN
  filter_upwards [hc _ hp hq,ht] with j hj ht'
  intro t u he
  refine le_trans ?_ (hd N hN _ rfl)
  apply box_clearance_failure (recordWidth_pos h.1 j (critical_length_pos h j)).le
    hH hN hR hm hw (by positivity) hb (ht' _ _ he)
  exact fun v => hj _ _ he v _ (by positivity)

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}

def GraphSeparated (δ : ℝ) (s t p q : ℚ) (w w' : RationalTrajectory) : Prop :=
  ∀ l ∈ Icc s t, ∀ m ∈ Icc p q,
    3*δ < |(l:ℝ)-(m:ℝ)| ∨ 3*δ < dist (w l) (w' m)

def pathRegion (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (δ : ℝ)
    (s t : ℚ) (w : RationalTrajectory) : Set (Pt 2) :=
  {z | ∃ l ∈ Icc s t, z ∈ spaceTimeBox (L j) (recordWidth M j (L j)) δ l (w l)}

def MeshBoxClearance (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (δ B H : ℝ)
    (s t : ℚ) (N : ℕ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ k < N, BoxClearance L M j δ B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) ρ

theorem pathRegion_disjoint (h : CriticalRecords μ (axialError f σ) M L) (hδ : 0 < δ) :
    ∀ᶠ j in atTop, ∀ s t p q w w', GraphSeparated δ s t p q w w' →
      Disjoint (pathRegion L M j δ s t w) (pathRegion L M j δ p q w') := by
  have ht := Tendsto.const_mul_atTop hδ (tendsto_critical_length h)
  have hw := Tendsto.const_mul_atTop hδ (tendsto_critical_width h)
  filter_upwards [ht.eventually (eventually_ge_atTop 2),hw.eventually (eventually_ge_atTop 2)]
    with j hj hj'
  intro s t p q w w' hs
  rw [Set.disjoint_left]
  rintro z ⟨l,hl,hz⟩ ⟨m,hm,hz'⟩
  have hL := critical_length_pos h j
  exact disjoint_left.mp (spaceTimeBox_disjoint hL hj (recordWidth_pos h.1 j hL) hj'
    (hs _ hl _ hm)) hz hz'

theorem MeshBoxClearance.path (h : MeshBoxClearance L M j δ B H s t N ρ)
    (hw : w ∈ pathWindow (Icc s t) E B H) (hst : s < t) (hk : k < N) :
    PriceClearance (pathRegion L M j δ s t w) ρ
      (recordPoint L M j (uniformTimes s t N k) (w (uniformTimes s t N k)))
      (recordPoint L M j (uniformTimes s t N (k+1)) (w (uniformTimes s t N (k+1)))) := by
  have hN := Nat.zero_lt_of_lt hk
  have hl := uniformTimes_mem hst hN hk.le
  have hr := uniformTimes_mem hst hN hk
  have he := pathWindow_modulus hw hl hr (uniformTimes_strict hst hN (Nat.lt_succ_self _))
  rw [uniformTimes_real_step] at he
  intro z hz y hy
  exact ⟨_,hl,h k hk _ _ (pathWindow_norm hw _) he z hz hy⟩

theorem box_grid_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hst : s < t) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      μ.real {ω | ¬ MeshBoxClearance L M j δ B H s t N (convolutionDensity f σ ω)} ≤ ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have ht : 0 < (t:ℝ)-(s:ℝ) := sub_pos.mpr (by exact_mod_cast hst)
  obtain ⟨D,hD,hh⟩ := box_step_bound hμ hrad hf hσ ha hb hX h hH hδ B ht
  have hd := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop D
  filter_upwards [hh,eventually_gt_atTop 0,hd.eventually (ge_mem_nhds hε)] with N hN hn he
  filter_upwards [hN] with j hj
  let A (k : ℕ) := {ω | ¬ BoxClearance L M j δ B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) (convolutionDensity f σ ω)}
  refine le_trans ?_ he
  refine (finite_failure_union (P := μ) (A := fun k : Fin N => A k) ?_
    (fun k => hj _ _ (uniformTimes_real_step s t N k))).trans_eq ?_
  · intro ω hω
    by_contra hu
    apply hω
    intro k hk
    by_contra hn
    exact hu (mem_iUnion.mpr ⟨⟨k,hk⟩,hn⟩)
  · have hN' : (0:ℝ) < N := by exact_mod_cast hn
    rw [Fintype.card_fin]
    field_simp

end FPP3
