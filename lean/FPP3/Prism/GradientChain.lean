module

public import FPP3.Prism.AgeStrip
public import FPP3.Prism.ActiveGradient
import Mathlib.Tactic.Linarith

/-!
# Many disjoint active coordinates in a strip

A separated chain along an arc inside the strip supplies many good
neighborhoods. Each supplies its own coordinate because the chosen
centers lie within distance two of the samples.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {ν : WhiteNoiseConfig (Pt 2)} {γ : RectifiableCurve (Pt 2)}
  {d c R κ : ℝ} {z : Pt 2}
  {a b L ε m r t : ℝ} {k : ℕ} {ρ : Pt 2 → ℝ}

theorem separated_sum_lower {α β : Type*} [Fintype α] {X : α → Pt 2} {C : β → Pt 2}
    {J : Finset β} {g : β → ℝ}
    (hsep : Pairwise fun i j => 8 < dist (X i) (X j)) (hc : 0 ≤ c)
    (h : ∀ i, ∃ j ∈ J, dist (X i) (C j) ≤ 2 ∧ c ≤ |g j|) :
    (Fintype.card α : ℝ) * c ^ 2 ≤ ∑ j ∈ J, g j ^ 2 := by
  classical
  choose e he hd hg using h
  have hi : Function.Injective e := by
    intro i j hh
    by_contra hn
    have hh' := hd i
    rw [hh] at hh'
    have h₁ := dist_triangle_right (X i) (X j) (C (e j))
    linarith only [h₁, hh', hd j, hsep hn]
  have hsum : ∑ _ : α, c ^ 2 ≤ ∑ j ∈ J, g j ^ 2 := by
    refine Finset.sum_le_sum_of_injOn e hi.injOn ?_ ?_ (fun _ _ _ => sq_nonneg _)
    · exact Finset.image_subset_iff.mpr fun i _ => he i
    exact fun i _ => sq_le_sq.mpr ((abs_of_nonneg hc).le.trans (hg i))
  simpa only [Finset.sum_const, nsmul_eq_mul, Finset.card_univ] using hsum

theorem gradient_chain (hU : CellFamily s H I U) (hs : s ≤ 1 / 8)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hp : ∀ x, 0 ≤ f x)
    (hk : 0 < κ) (hz : ‖z‖ ≤ 1) (hz' : ∀ y, dist y z ≤ 4 * s → κ ≤ f y)
    (hσ : ContDiff ℝ 2 σ) (hd : |d| = 1) (hc : 0 < c)
    (hd' : ∀ t, 0 ≤ d * deriv σ t) (hder : ∀ t, |t| ≤ R → c ≤ d * deriv σ t)
    (hρ : Measurable ρ) (ha : 0 < a) (hb : ∀ x, a ≤ ρ x ∧ ρ x ≤ b)
    (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ) (h0 : γ.toFun 0 = 0) (h1 : Pt.lon (γ.toFun 1) = t)
    (hbound : ∀ u ∈ Icc (0 : ℝ) 1, ‖γ.toFun u‖ ≤ m) (hm : m + 1 ≤ s * M)
    (hL : 1 ≤ L) (hgap : b * 8 + ε < a * L)
    (hr : 16 < r) (ht : 2 * r ≤ t) (hlen : ((2 * k : ℕ) : ℝ) * L ≤ r / 16)
    (hcell : ChainBound f L R m k ν) :
    k * ((s / 2) * (c * (κ * I))) ^ 2 ≤
      ∑ i ∈ ageStrip (boxPoint (M := M) s) t (5 * r / 4) (7 * r / 4),
        pathGradient f σ U γ ν i ^ 2 := by
  obtain ⟨hl,u,v,hu,huv,hv,he,hstrip⟩ := middle_arc hr ht h0 h1
  obtain ⟨p,_,hpos,hstep,hsep,_⟩ := nearCurve_samples hρ ha.le hb hε hγ hu huv hv hL hgap
    (hlen.trans_eq he.symm)
  have hmem (i) : p i ∈ Icc (0 : ℝ) 1 := Icc_subset_Icc hu hv (hpos i)
  obtain ⟨A,hA,hgood⟩ := hcell (fun i => γ.toFun (p i)) (fun i _ => hbound _ (hmem i))
    hstep hsep
  have hh : (k : ℝ) ≤ (Fintype.card A : ℝ) := by
    rw [Fintype.card_coe]
    exact Nat.cast_le.mpr hA
  have hs₀ := hU.1
  have hI := hU.2.2.1
  refine (mul_le_mul_of_nonneg_right hh (sq_nonneg _)).trans
    (separated_sum_lower (X := fun i : A => γ.toFun (p i)) (C := boxPoint s)
      (fun i j hij => hsep (show i.val ≠ j.val from fun e => hij (Subtype.ext e)))
      (by positivity) ?_)
  intro i
  obtain ⟨j,hj,hj'⟩ := active_gradient (γ := γ) (u := p i) (ν := ν) hU hs hf hp hk hz hz'
    hσ hd hd' hder (hmem i) ((add_le_add (hbound _ (hmem i)) le_rfl).trans hm)
    (hs.trans (le_trans (by linarith only [hr]) hl)) (hgood i i.property)
  exact ⟨j,mem_ageStrip.mpr (hstrip _ (hpos i) _ hj),hj,hj'⟩

end FPP3
