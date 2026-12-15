module

public import FPP3.Braids.FiniteActionPair
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Countable separated path relations in the continuum critical limit
-/

@[expose] public section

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
variable {I J : Type*} {l₀ l₁ : I × Bool → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {U : I × Bool → RationalField → RationalTrajectory → Prop}
variable {C : I × Bool → RationalTrajectory → ℝ}

def SeparatedPairs (l₀ l₁ : I × Bool → ℚ)
    (G : I → Set (RationalTrajectory × RationalTrajectory)) : Prop :=
  ∀ i, IsCompact (G i) ∧ ∃ δ B H : ℝ, 0 < δ ∧ ∀ w ∈ G i,
    w.1 ∈ pathWindow (Icc (l₀ (i,false)) (l₁ (i,false))) univ B H ∧
    w.2 ∈ pathWindow (Icc (l₀ (i,true)) (l₁ (i,true))) univ B H ∧
    GraphSeparated δ (l₀ (i,false)) (l₁ (i,false)) (l₀ (i,true)) (l₁ (i,true)) w.1 w.2

theorem pathWindow_mono {B' H' : ℝ} {S : Set ℚ} (hB : B ≤ B') (hH : H ≤ H') :
    pathWindow S E B H ⊆ pathWindow S E B' H' := by
  intro w hw
  refine ⟨fun l hl => closedBall_subset_closedBall hB (hw.1 l hl),hw.2.1,?_⟩
  intro l hl m hm h
  exact (hw.2.2 _ hl _ hm h).trans (mul_le_mul_of_nonneg_right hH (sqrt_nonneg _))

theorem GraphSeparated.mono {δ' : ℝ} (h : GraphSeparated δ s t p q w w') (hδ : δ' ≤ δ) :
    GraphSeparated δ' s t p q w w' := by
  intro l hl m hm
  have he := mul_le_mul_of_nonneg_left hδ (by norm_num : (0:ℝ) ≤ 3)
  exact (h l hl m hm).imp (he.trans_lt ·) (he.trans_lt ·)

theorem separated_uniform [Finite I] (hG : SeparatedPairs l₀ l₁ G) :
    ∃ δ B H : ℝ, 0 < δ ∧ 0 ≤ H ∧ PairWindow l₀ l₁ G δ B H := by
  let r := fun n : ℕ => 1 / ((n:ℝ) + 1)
  have he : ∀ᶠ n : ℕ in atTop, PairWindow l₀ l₁ G (r n) (n:ℝ) (n:ℝ) := by
    refine eventually_all.mpr fun i => ?_
    obtain ⟨_,δ,B,H,hδ,hi⟩ := hG i
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (ge_mem_nhds hδ),
      tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop B),
      tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop H)] with n hr hB hH
    intro w hw
    obtain ⟨hx,hy,hs⟩ := hi w hw
    exact ⟨pathWindow_mono hB hH hx,pathWindow_mono hB hH hy,hs.mono hr⟩
  obtain ⟨n,hn⟩ := he.exists
  exact ⟨_,_,_,by dsimp only [r]; positivity,by positivity,hn⟩

theorem finite_separated_pair [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hl : ∀ i, l₀ i < l₁ i) (hG : SeparatedPairs l₀ l₁ G) (hC : ∀ i, Continuous (C i)) :
    let A := pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)
    (ν : Measure RationalField).real (commonHit A) ≤ ((ν : Measure RationalField).prod (ν : Measure RationalField)).real A := by
  obtain ⟨δ,B,H,hδ,hH,hw⟩ := separated_uniform hG
  exact finite_action_pair hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hH hδ hl hw hcomp (fun i => (hG i).1) hC

theorem countable_action_pair [Countable I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hl : ∀ i, l₀ i < l₁ i) (hG : SeparatedPairs l₀ l₁ G) (hC : ∀ i, Continuous (C i)) :
    let A := pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)
    (ν : Measure RationalField).real (commonHit A) ≤ ((ν : Measure RationalField).prod (ν : Measure RationalField)).real A := by
  classical
  let U := pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C
  let E := fun F : Finset I => commonHit
    (pathPairHit (I := F) (G ∘ Subtype.val) (U ∘ (fun x : F × Bool => (x.1.val,x.2))))
  have he : commonHit (pathPairHit G U) = ⋃ F, E F := by
    ext x
    constructor
    · rintro ⟨i,w,hw,hx,hy⟩
      exact mem_iUnion.mpr ⟨{i},⟨i,by simp⟩,w,hw,hx,hy⟩
    · intro hx
      obtain ⟨F,i,w,hw,hx,hy⟩ := mem_iUnion.mp hx
      exact ⟨i.val,w,hw,hx,hy⟩
  have hd : Monotone E := by
    rintro F F' hF x ⟨i,w,hw,hx,hy⟩
    exact ⟨⟨i.val,hF i.property⟩,w,hw,hx,hy⟩
  change (ν : Measure RationalField).real (commonHit (pathPairHit G U)) ≤
    ((ν : Measure RationalField).prod (ν : Measure RationalField)).real (pathPairHit G U)
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _),he,hd.measure_iUnion]
  refine iSup_le fun F => ?_
  let ι := (fun x : F × Bool => (x.1.val,x.2))
  have hi := finite_separated_pair (l₀ := l₀ ∘ ι) (l₁ := l₁ ∘ ι)
    (G := G ∘ (Subtype.val : F → I)) (C := C ∘ ι) hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hcomp (fun i => hl (ι i)) (fun i => hG i.val) (fun i => hC (ι i))
  dsimp only at hi
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _)] at hi
  refine hi.trans (measure_mono ?_)
  rintro z ⟨i,w,hw,hx,hy⟩
  exact ⟨i.val,w,hw,hx,hy⟩

def RationalPairComparison (ν : ProbabilityMeasure RationalField) : Prop :=
  ∀ (I : Type) [Countable I] (l₀ l₁ : I × Bool → ℚ) (G : I → Set (RationalTrajectory × RationalTrajectory))
      (C : I × Bool → RationalTrajectory → ℝ),
    (∀ i, l₀ i < l₁ i) → SeparatedPairs l₀ l₁ G → (∀ i, Continuous (C i)) →
    let A := pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)
    (ν : Measure RationalField).real (commonHit A) ≤ ((ν : Measure RationalField).prod (ν : Measure RationalField)).real A

theorem rational_pair_comparison (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) :
    RationalPairComparison ν := by
  intro I _ l₀ l₁ G C hl hG hC
  exact countable_action_pair hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hcomp hl hG hC

theorem rational_pair_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      CriticalLimit ν ∧ RationalSpatialIndependence ν ∧ RationalPairComparison ν := by
  obtain ⟨φ,ν,hφ,hν,hc,hs⟩ := rational_spatial_limit hμ hrad hf hσ ha hb hX h
  exact ⟨φ,ν,hφ,hν,hc,hs,rational_pair_comparison hμ hrad hf hσ ha hb hX h hφ hν
    hf₀ hm hc.1⟩

theorem signed_response_order
    (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ d : ℝ, ∀ u v, d*u ≤ d*v → σ u ≤ σ v := by
  rcases hd with hd | hd
  · exact ⟨1,fun u v h => (strictMono_of_deriv_pos hd).monotone (by simpa only [one_mul] using h)⟩
  · exact ⟨-1,fun u v h => (strictAnti_of_deriv_neg hd).antitone
      (by simpa only [neg_one_mul,neg_le_neg_iff] using h)⟩

theorem continuum_pair_limit {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hf₀ : ∀ x, 0 ≤ f x) (hd : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) ≤
          n ^ ((1 : ℝ)/3 - ε)) :
    ∃ ν : ProbabilityMeasure RationalField, CriticalLimit ν ∧ RationalSpatialIndependence ν ∧
      RationalPairComparison ν ∧
      ∀ e : BraidSpace, ‖e‖ = 1 → ∃ s t : ℝ, 0 < s ∧ s < t ∧
      flatCovariance ν (t • e) < flatCovariance ν (s • e) := by
  let μ := P.map W
  have hμ : IsWhiteNoise id μ := IsotropicVariance.Paper.Proofs.Bridge.isWhiteNoise_id_map hW
  obtain ⟨d,hm⟩ := signed_response_order hd
  obtain ⟨u,M,L,hu,hX,h⟩ := continuum_critical_records hW hrad hf hσ ha hb hfail
  obtain ⟨_,ν,_,_,hν,hs,hp⟩ := rational_pair_limit hμ hrad hf (hσ.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) hX h hf₀
    (d := d) (fun x y hxy => div_le_div_of_nonneg_right (hm x y hxy) hu.le)
  exact ⟨ν,hν,hs,hp,critical_covariance_drop hν⟩

end FPP3
