module

public import FPP3.Prism.ArrayEntries
public import FPP3.Prism.PhysicalStrip
public import FPP3.Prism.HeatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Earlier dyadic observations at a fixed physical radius
-/

@[expose] public section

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


def olderEntry (d : ℕ) (x : ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ :=
  (x.1, x.2.1-d, x.2.2+d)

noncomputable def olderEntries (n : ℝ) (J d : ℕ) : Finset (ℕ × ℕ × ℕ) :=
  (arrayEntries n J).image (olderEntry d)

theorem olderEntry_zero (x : ℕ × ℕ × ℕ) : olderEntry 0 x = x := by simp [olderEntry]

theorem olderEntry_succ (d : ℕ) (x : ℕ × ℕ × ℕ) :
    olderEntry 1 (olderEntry d x) = olderEntry (d+1) x := by
  simp [olderEntry,Nat.sub_sub,Nat.add_assoc]

theorem olderEntry_plane (d : ℕ) (x : ℕ × ℕ × ℕ) (n : ℝ) :
    entryPlane n (olderEntry d x) = entryPlane n x := rfl

theorem olderEntry_radius (h : firstDepthIndex n + d ≤ x.2.1) :
    entryRadius n (olderEntry d x) = entryRadius n x := by
  unfold entryRadius
  rw [rowRadius_physical,rowRadius_physical]
  congr 1
  unfold physicalIndex olderEntry
  dsimp only
  omega

theorem olderEntry_inj (hd : ∀ k ∈ exposureLevels n, d ≤ k) :
    Set.InjOn (olderEntry d) (arrayEntries n J) := by
  intro x hx y hy he
  have hh := hd _ (mem_arrayEntries.mp hx).2.1
  have hh' := hd _ (mem_arrayEntries.mp hy).2.1
  simp only [olderEntry,Prod.mk.injEq] at he
  exact Prod.ext he.1 (Prod.ext (by omega) (by omega))

theorem sum_olderEntries (hd : ∀ k ∈ exposureLevels n, d ≤ k)
    (J : ℕ) (F : ℕ × ℕ × ℕ → ℝ) :
    (∑ x ∈ olderEntries n J d, F x) =
      ∑ x ∈ arrayEntries n J, F (olderEntry d x) :=
  Finset.sum_image (olderEntry_inj hd)

theorem exposureVariance_half (k : ℕ) :
    exposureVariance (k+1) = exposureVariance k / 2 := by
  linarith only [exposureVariance_sub_succ k]

theorem olderEntry_variance (h : 0 < x.2.1) :
    exposureVariance x.2.1 = exposureVariance (olderEntry 1 x).2.1 / 2 := by
  rw [← exposureVariance_half]
  exact congrArg exposureVariance (show x.2.1 = (olderEntry 1 x).2.1 + 1 by
    unfold olderEntry
    dsimp only
    omega)

end FPP3
