module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.SlabRestriction
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison with disjoint restrictions of the white noise
-/

public section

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
variable {C : ℝ}
variable {R k : ℕ}
variable {D : ℝ} {I : Type} {α β : I → ℝ}
open IsotropicVariance.Infra.Slab

theorem slowRecord_slab_pair (h : SlowEnvelope P F M L)
    (htu : t < u) (x y : BraidSpace) :
    ∀ᶠ j in atTop, 2 < (scaledSlab (L j) t u).width ∧
      Contracts.IsSlabPair (scaledSlab (L j) t u) (slowPoint L M j t x)
        (slowPoint L M j t x) (slowPoint L M j u y) := by
  have hp := sub_pos.mpr htu
  have he := (slow_width_ratio h).mul_const (dist x y)
  rw [zero_mul] at he
  filter_upwards [he.eventually (ge_mem_nhds hp),
    (Tendsto.const_mul_atTop hp (tendsto_slow_length h)).eventually
      (eventually_gt_atTop 2)] with j hj hh
  have hl := slow_length_pos h j
  refine ⟨hh,scaledSlab_admissible hl.le (slowWidth_pos h.1 _ hl).le htu.le ?_⟩
  rw [← div_le_iff₀ hl,mul_div_right_comm]
  exact hj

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
variable {C : ℝ}
variable {R k : ℕ}
variable {X : Setting 2} {θ : ℝ} {Y : ℕ → Ω → ℝ}
open IsotropicVariance.Infra.Slab

theorem slow_slab_comparison_limit (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : SlowEnvelope P F M L) (htu : t < u) (x y : BraidSpace) :
    TendstoInMeasure X.P (fun j ω =>
      (X.slabTime b (scaledSlab (L j) t u) ω (slowPoint L M j t x) (slowPoint L M j u y) -
        (u-t)*L j)/slowScale M j (L j) -
      (X.passTime ω (slowPoint L M j t x) (slowPoint L M j u y) -
        (u-t)*L j)/slowScale M j (L j)) atTop (fun _ => 0) := by
  obtain ⟨C,hC,hh⟩ := point_slab_error hX hb
  apply negligible_scale
  intro δ hδ
  filter_upwards [slowRecord_slab_pair h htu x y,
    slow_slab_logs h hC (sub_pos.mpr htu) hδ] with j hj hs
  obtain ⟨U,hU,hu⟩ := hh _ _ _ hj.1 hj.2
  have hp := slowScale_pos h.1 j (slow_length_pos h j)
  have hl := log_pos (by linarith only [hj.1] : 1 < 2 + (scaledSlab (L j) t u).width)
  refine ⟨_,_,U,hp,mul_pos hC (sq_pos_of_pos hl),hs,hU,ae_of_all _ ?_⟩
  intro ω
  rw [scaled_slab_abs _ _ _ _ hp]
  exact hu ω

theorem slow_slab_single_version (hb : X.IsUpperBound b) (h : SlowEnvelope P F M L)
    (htu : t < u) (x y : BraidSpace) (j : ℕ) :
    ∃ V : X.Ω → ℝ, Measurable[X.info (scaledSlab (L j) t u).set] V ∧
      ∀ᵐ ω ∂X.P, V ω =
        (X.slabTime b (scaledSlab (L j) t u) ω (slowPoint L M j t x) (slowPoint L M j u y) -
        (u-t)*L j)/slowScale M j (L j) := by
  obtain ⟨V,_,_,hm,he⟩ := exists_slabTime_version X hb (scaledSlab (L j) t u)
  let p := (slowPoint L M j t x,slowPoint L M j u y)
  have hc : Measurable[X.info (scaledSlab (L j) t u).set] (fun ω => V ω p) :=
    (measurable_pi_apply p).comp hm
  refine ⟨fun ω => (V ω p - (u-t)*L j)/slowScale M j (L j),
    (hc.sub_const _).div_const _,?_⟩
  obtain ⟨hx,hy⟩ := scaledSlab_endpoints (slow_length_pos h j).le htu.le
    (slowWidth M j (L j)) x y
  filter_upwards [he] with ω hω
  exact congrArg (fun c => (c - (u-t)*L j)/slowScale M j (L j)) (hω _ hx _ hy)

theorem slow_slab_coordinates (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : SlowEnvelope P F M L) (htu : t < u) (x y : BraidSpace) :
    ∃ V : ℕ → X.Ω → ℝ, (∀ j, Measurable[X.info (scaledSlab (L j) t u).set] (V j)) ∧
      TendstoInMeasure X.P (fun j ω => V j ω -
        (X.passTime ω (slowPoint L M j t x) (slowPoint L M j u y) -
        (u-t)*L j)/slowScale M j (L j)) atTop (fun _ => 0) := by
  choose V hm he using slow_slab_single_version hb h htu x y
  refine ⟨V,hm,?_⟩
  refine (slow_slab_comparison_limit hX hb h htu x y).congr_left ?_
  intro j
  filter_upwards [he j] with ω hω
  rw [hω]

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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {I : Type} {α β : I → ℝ} {D : Setting 2} {ρ : ℝ}
variable {U : ℕ → D.Ω → RationalField}

theorem slow_slab_restriction (hD : D.IsNormalized) (hb : D.IsUpperBound b)
    (h : SlowEnvelope P F M L)
    (hU : ∀ j ω i x y, U j ω i (x,y) =
      (D.passTime ω (slowPoint L M j (stepStart i) x) (slowPoint L M j (stepEnd i) y) -
        (stepEnd i-stepStart i)*L j)/slowScale M j (L j))
    (t u : ℝ) (z : RationalSite) :
    ∃ V : ℕ → D.Ω → ℝ, (∀ j, Measurable[D.info (scaledSlab (L j) t u).set] (V j)) ∧
      TendstoInMeasure D.P (fun j ω => V j ω -
        rationalObservation (restrictRational t u (U j ω)) z) atTop (fun _ => 0) := by
  obtain ⟨i,x,y⟩ := z
  by_cases hi : t ≤ stepStart i ∧ stepEnd i ≤ u
  · obtain ⟨V,hm,he⟩ := slow_slab_coordinates hD hb h (step_order i) x y
    refine ⟨V,fun j => (hm j).mono (D.info_mono
      (scaledSlab_mono (slow_length_pos h j).le hi.1 hi.2)) le_rfl,?_⟩
    simp only [rationalObservation,restrictRational_eq hi.1 hi.2,hU]
    exact he
  refine ⟨fun _ _ => 0,fun _ => measurable_const,?_⟩
  rw [tendstoInMeasure_iff_norm]
  intro ε hε
  simp [rationalObservation,restrictRational_zero hi,hε.not_ge]

end

end FPP3
