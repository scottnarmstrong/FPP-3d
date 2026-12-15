module

public import FPP3.Prism.EntryPrefixMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging one comparison to the variance of a prefix mark
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}

theorem earlier_level_pos (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hx : x ∈ olderEntries n J d) (hr : d < youngLevel n) : 0 < x.2.1 :=
  olderEntry_level hx (fun k hk => by have := hd k hk; omega)

theorem earlier_plane_mem (hx : x ∈ olderEntries n J d) : x.1 ∈ planeIndices n := by
  obtain ⟨y,hy,rfl⟩ := Finset.mem_image.mp hx
  exact (mem_arrayEntries.mp hy).1

theorem earlier_block (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hx : x ∈ olderEntries n J d) (hr : d < youngLevel n) :
    blockRadius n 0 (olderEntry 1 x).2.2 (olderEntry 1 x).2.1 = entryRadius n x := by
  simpa only [blockRadius,pow_zero,div_one,entryRadius] using earlier_radius hd hx hr

theorem prefixMark_step (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : entryPlane n x ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hψ : 1 ≤ ψ)
    (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hx : x ∈ olderEntries n J d) (hr : d < youngLevel n) :
    entryMarkChange μ U l f σ u n Γ sel (entryPrefixMark μ U l f σ u n Γ sel G ψ β)
      (olderSlope U l n (entryPrefixMark μ U l f σ u n Γ sel G ψ β)) x ≤
      prefixVariation μ U l f σ u n Γ sel G (entryPlane n (olderEntry 1 x)) β 0 (olderEntry 1 x).2.2 (olderEntry 1 x).2.1 1 := by
  obtain ⟨L,hL,hb'⟩ := uniform_coordinate_bound (G := fun i w => scaledPrefix f σ U Γ sel G (entryPlane n x) (entryRadius n x) w i)
    (scaledPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg _)
  let p := exposureVariance (olderEntry 1 x).2.1
  obtain ⟨hp,hp'⟩ := exposureVariance_bounds (olderEntry 1 x).2.1
  have hh : p/2 ≤ p := by unfold p; linarith only [hp]
  have hu : p/2 < 1 := by unfold p; linarith only [hp']
  have he := projected_variation_le (F := scaledPrefix f σ U Γ sel G (entryPlane n x) (entryRadius n x))
    hμ (cellFamily_orthogonal hU) (boxPoint l) (entryPlane n x+10) hp' hh hu
    (planePast 1 (1*entryPlane n x+12)) (recordAt f σ n u Γ sel (entryPlane n x))
    hL (fun w i => hb' i w) (entryStrip_drift (l := l) (n := n) (x := x) (β := β) hψ)
  have he' : (rowRadius n (olderEntry 1 x).2.2 (olderEntry 1 x).2.1 : ℝ) = entryRadius n x :=
    earlier_radius hd hx hr
  unfold entryMarkChange olderSlope coarseSlope entryPrefixMark prefixVariation
  simp only [olderEntry_plane,earlier_radius hd hx hr,earlier_strip hd hx hr,
    olderEntry_variance (earlier_level_pos hd hx hr),exposureVariance_half,
    earlier_block hd hx hr,he']
  exact he

end FPP3
