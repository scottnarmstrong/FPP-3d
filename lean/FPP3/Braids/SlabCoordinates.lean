module

public import FPP3.Braids.SlabComparisonLimit
public import FPP3.Braids.SlabInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable approximations determined by the time slab of each observation
-/

public section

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
variable {C : ℝ}
variable {R k : ℕ}
variable {X : Setting 2} {θ : ℝ} {Y : ℕ → Ω → ℝ}
open IsotropicVariance.Infra.Slab

theorem slab_single_version (hb : X.IsUpperBound b) (h : CriticalRecords P F M L)
    (htu : t < u) (x y : BraidSpace) (j : ℕ) :
    ∃ V : X.Ω → ℝ, Measurable[X.info (scaledSlab (L j) t u).set] V ∧
      ∀ᵐ ω ∂X.P, V ω =
        (X.slabTime b (scaledSlab (L j) t u) ω (recordPoint L M j t x) (recordPoint L M j u y) -
        (u-t)*L j)/recordScale M j (L j) := by
  obtain ⟨V,_,_,hm,he⟩ := exists_slabTime_version X hb (scaledSlab (L j) t u)
  let p := (recordPoint L M j t x,recordPoint L M j u y)
  have hc : Measurable[X.info (scaledSlab (L j) t u).set] (fun ω => V ω p) :=
    (measurable_pi_apply p).comp hm
  refine ⟨fun ω => (V ω p - (u-t)*L j)/recordScale M j (L j),
    (hc.sub_const _).div_const _,?_⟩
  obtain ⟨hx,hy⟩ := scaledSlab_endpoints (critical_length_pos h j).le htu.le
    (recordWidth M j (L j)) x y
  filter_upwards [he] with ω hω
  exact congrArg (fun c => (c - (u-t)*L j)/recordScale M j (L j)) (hω _ hx _ hy)

theorem slab_coordinates (hX : X.IsNormalized) (hb : X.IsUpperBound b)
    (h : CriticalRecords P F M L) (htu : t < u) (x y : BraidSpace) :
    ∃ V : ℕ → X.Ω → ℝ, (∀ j, Measurable[X.info (scaledSlab (L j) t u).set] (V j)) ∧
      TendstoInMeasure X.P (fun j ω => V j ω -
        (X.passTime ω (recordPoint L M j t x) (recordPoint L M j u y) -
        (u-t)*L j)/recordScale M j (L j)) atTop (fun _ => 0) := by
  choose V hm he using slab_single_version hb h htu x y
  refine ⟨V,hm,?_⟩
  refine (slab_comparison_limit hX hb h htu x y).congr_left ?_
  intro j
  filter_upwards [he j] with ω hω
  rw [hω]

end FPP3
