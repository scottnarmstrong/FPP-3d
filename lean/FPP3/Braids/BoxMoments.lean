module

public import FPP3.Braids.BoxParameters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The shifted exponential bound for the box supremum
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}
variable {E Q H D c d ε R : ℝ} {N : ℕ}

theorem shifted_passTime_box_supremum (hb : ∀ ω y, X.ρ ω y ≤ b)
    (hB : B.Nonempty) (hB' : B'.Nonempty) (hκ : 0 < κ)
    {U : X.Ω → ℝ} (hU : IsOs X.P 1 κ U)
    (he : ∀ ω, ∀ u ∈ B, ∀ v ∈ B', |X.passTime ω u v - dist u v| ≤ U ω + D) :
    IsOs X.P 1 κ (fun ω => (⨆ (u : B) (v : B'), |X.passTime ω u v - dist (u : Pt m) v|) - D) := by
  let : Nonempty B := hB.to_subtype
  let : Nonempty B' := hB'.to_subtype
  have hm : AEMeasurable (fun ω => ⨆ (u : B) (v : B'), |X.passTime ω u v - dist (u : Pt m) v|) X.P := by
    refine aemeasurable_iSup₂_of_continuous
      (F := fun ω (u : B) (v : B') => |X.passTime ω u v - dist (u : Pt m) v|)
      (fun ω => continuous_abs_passTime_sub_dist hb ω B B') (fun ω => ?_)
      (fun u v => aemeasurable_abs_passTime_sub_dist X _ _)
    refine ⟨U ω + D,?_⟩
    rintro z ⟨⟨u,v⟩,rfl⟩
    exact he ω _ u.2 _ v.2
  refine IsOs.mono hU zero_le_one hκ (hm.sub_const _) (ae_of_all _ fun ω => ?_)
  exact sub_le_iff_le_add.mpr (ciSup_le fun u => ciSup_le fun v => he ω _ u.2 _ v.2)

theorem shifted_box_moment (hm : 1 ≤ m) (hA : 1 ≤ A) (hχ : 3/10 ≤ χ)
    (h : ProfileScale X A χ L) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hN : 1 ≤ N) (hcN : 16/(N:ℝ) ≤ c)
    (hδN : (4 * connectionBudget m (3/10) b 0) * (1/(N:ℝ))^((3:ℝ)/10) ≤ δ/2)
    (hL : 0 < L) (ht : 16 ≤ L/N) (hΛ : 0 ≤ Λ) (hδ : 0 < δ)
    (hs : c*L ≤ s) (hw : w^2 ≤ Λ*L*(A*L^χ))
    (he : ‖e‖ = 1) (hxy : y-x = s • e)
    (hB : ChordBox B x e (L/N) w) (hB' : ChordBox B' y e (L/N) w)
    (hpair : ∀ p q : Pt m, dist p q ∈ Icc (s/2) (2*s) →
      IsOs X.P 1 (δ/4 * (A*L^χ)) (fun ω => |X.passTime ω p q - dist p q| - H * (A*L^χ))) :
    IsOs X.P 1 (δ*(A*L^χ)) (fun ω =>
      (⨆ (u : B) (v : B'), |X.passTime ω u v - dist (u : Pt m) v|) - (8*(N:ℝ)*Λ + 2*H)*(A*L^χ)) := by
  have hp := zero_lt_one.trans_le hA
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hρ : (0:ℝ) < 3/10 := by norm_num
  have hc := connectionBudget_pos m hρ hb (le_refl 0)
  obtain ⟨h₁,h₂,h₃⟩ := box_count_geometry hN hcN hL hs hw
  obtain ⟨U,hU,_,hh⟩ := shifted_box hm hA hρ hχ h ht h₂ hb hb' (by positivity) h₃
    he hxy h₁ hB hB' (by positivity) hpair
  refine shifted_passTime_box_supremum hb' ⟨_,chordBox_center hB⟩ ⟨_,chordBox_center hB'⟩
    (by positivity) (hU.mono_scale zero_le_one (by positivity)
      (box_count_scale hb hp hχ hL hN hδN)) ?_
  intro ω u hu v hv
  exact (hh ω u hu v hv).trans_eq (by ring)

end FPP3
