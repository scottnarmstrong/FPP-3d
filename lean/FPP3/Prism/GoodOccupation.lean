module

public import FPP3.Prism.ArcSamples
public import FPP3.Prism.UniformCells
import Mathlib.Tactic.Linarith

/-!
# Occupation with a bounded field by a near minimizer

On the measurable event constructed by the chain estimate, every long
subarc of every near minimizer has a positive proportion of good
arclength. The curve can be selected after observing the noise.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open scoped Distributions ENNReal

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {ν : WhiteNoiseConfig (Pt 2)}
  {ρ : Pt 2 → ℝ} {a b L R r ε s t : ℝ} {k : ℕ} {γ : RectifiableCurve (Pt 2)}

theorem nearCurve_good_occupation (hcell : ChainBound f L R r k ν)
    (hρ : Measurable ρ) (ha : 0 ≤ a) (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) (hL : 1 ≤ L)
    (hgap : b * 8 + ε < a * L)
    (hlen : ((2 * k : ℕ) : ℝ) * L ≤ γ.cumulativeLength t - γ.cumulativeLength s)
    (hbound : ∀ u ∈ Icc s t, ‖γ.toFun u‖ ≤ r)
    {U : Set (Pt 2)} (hU : ∀ u ∈ Icc s t, γ.toFun u ∈ U) :
    Visits ρ (γ.toFun 0) (γ.toFun 1) ε k
      {z | z ∈ U ∧ |ν (IsotropicVariance.TestFunction.reflectTranslate f z)| ≤ R} := by
  obtain ⟨u, J, hu, hstep, hsep, hJ⟩ :=
    nearCurve_samples hρ ha hab hε hγ hs hst ht hL hgap hlen
  obtain ⟨A, hA, hg⟩ := hcell (fun i => γ.toFun (u i))
    (fun i _ => hbound _ (hu i)) hstep hsep
  have hd : (↑A : Set _).PairwiseDisjoint J := by
    intro i _ j _ hij
    have hh := hsep hij
    refine Set.disjoint_left.mpr fun p hp hp' => ?_
    have h₁ := (hJ i).2.2.2 p hp
    have h₂ := (hJ j).2.2.2 p hp'
    exact Set.disjoint_left.mp (closedBall_disjoint_closedBall
      (by linarith only [hh] : 1 + 1 < dist (γ.toFun (u i)) (γ.toFun (u j)))) h₁ h₂
  have hm (i) (_ : i ∈ A) := (hJ i).1
  refine ⟨γ, rfl, rfl, hγ, ⋃ i ∈ A, J i, MeasurableSet.biUnion A.countable_toSet hm, ?_, ?_⟩
  · rw [measure_biUnion_finset hd hm, ENNReal.ofReal_natCast]
    simp only [fun i => (hJ i).2.1, Finset.sum_const, nsmul_eq_mul, mul_one]
    exact_mod_cast hA
  intro p hp
  obtain ⟨i, hi, hp'⟩ := Set.mem_iUnion₂.mp hp
  exact ⟨hU p ((hJ i).2.2.1 hp'), hg i hi _ ((hJ i).2.2.2 p hp')⟩

theorem nearCurve_radius (hρ : Measurable ρ) (ha : 0 < a)
    (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε)
    (hγ : NearCurve ρ ε γ) (h0 : γ.toFun 0 = 0)
    (u : ℝ) (hu : u ∈ Icc (0 : ℝ) 1) :
    ‖γ.toFun u‖ ≤ (b * ‖γ.toFun 1‖ + ε) / a := by
  have hh := nearCurve_chord hρ ha.le hab hε hγ le_rfl zero_le_one le_rfl
  have h := dist_le_arc γ le_rfl hu.1 hu.2
  rw [h0, dist_zero_left] at hh h
  refine (le_div_iff₀' ha).mpr ((mul_le_mul_of_nonneg_left h ha.le).trans ?_)
  exact (mul_le_mul_of_nonneg_left
    (sub_le_sub (γ.monotone_cumulativeLength hu.2) le_rfl) ha.le).trans hh

/-- A visit to the inner ball forces a long arc in the outer ball.
The visit may be close to either endpoint. -/
theorem arc_in_ball {E : Type*} [MetricSpace E] {δ : RectifiableCurve E} {x : E} {d : ℝ}
    (hd : 0 ≤ d) (hlen : 2 * d ≤ δ.length.toReal) {u : ℝ}
    (hu : u ∈ Icc (0 : ℝ) 1) (hx : δ.toFun u ∈ closedBall x d) :
    ∃ s t : ℝ, 0 ≤ s ∧ s ≤ t ∧ t ≤ 1 ∧ δ.cumulativeLength t - δ.cumulativeLength s = d ∧
      ∀ p ∈ Icc s t, δ.toFun p ∈ closedBall x (2 * d) := by
  have h0 := δ.cumulativeLength_of_nonpos (le_refl 0)
  have h1 := δ.cumulativeLength_of_one_le (le_refl 1)
  have h (p) (hp : dist (δ.toFun p) (δ.toFun u) ≤ d) : δ.toFun p ∈ closedBall x (2 * d) :=
    (dist_triangle _ (δ.toFun u) _).trans ((add_le_add hp (mem_closedBall.mp hx)).trans_eq (two_mul _).symm)
  rcases le_total d (δ.cumulativeLength u) with hdu|hdu
  · obtain ⟨s, hs, he⟩ := intermediate_value_Icc hu.1 δ.continuous_cumulativeLength.continuousOn
      (show δ.cumulativeLength u - d ∈ Icc (δ.cumulativeLength 0) (δ.cumulativeLength u) from
        ⟨by linarith, sub_le_self _ hd⟩)
    refine ⟨s, u, hs.1, hs.2, hu.2, by linarith, fun p hp => h p ?_⟩
    have hh := dist_le_arc δ (hs.1.trans hp.1) hp.2 hu.2
    linarith only [hh, δ.monotone_cumulativeLength hp.1, he]
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hu.2 δ.continuous_cumulativeLength.continuousOn
    (show δ.cumulativeLength u + d ∈ Icc (δ.cumulativeLength u) (δ.cumulativeLength 1) from
      ⟨le_add_of_nonneg_right hd, by linarith⟩)
  refine ⟨u, t, hu.1, ht.1, ht.2, by linarith, fun p hp => h p ?_⟩
  rw [dist_comm]
  have hh := dist_le_arc δ hu.1 hp.1 (hp.2.trans ht.2)
  linarith only [hh, δ.monotone_cumulativeLength hp.2, he]

end FPP3
