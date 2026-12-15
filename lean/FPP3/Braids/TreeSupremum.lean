module

public import FPP3.Braids.ExtendedProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exponential estimate for a supremum of projected costs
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
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ W D q θ : ℝ} {jk : ℕ × (Fin m → ℤ)}
    {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

theorem tree_supremum (hm : 1 ≤ m) (hA : 0 < A) (hρ : 0 < ρ) (hχ : ρ ≤ χ)
    (h : ProfileScale X A χ L) (ht : 16 ≤ t) (ht' : t ≤ L)
    (hκ : 1 ≤ A*t^χ) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*t*(A*t^χ))
    (he : ‖e‖ = 1) (hB : IsRectBox B (x + t • e))
    (hdiam : ∀ z ∈ B, ∀ z' ∈ B, dist z z' ≤ t / 8)
    (hline : ∀ z ∈ B, infDist z (Set.range fun s : ℝ => x + s • e) ≤ w) :
    IsOs X.P 1 (connectionBudget m ρ b Λ * (A*t^χ))
      (fun ω => ⨆ z : B, (X.passTime ω x z - ⟪(z : Pt m) - x, e⟫)) := by
  obtain ⟨U,hU,_,hh⟩ := critical_tree hm hA hρ hχ h ht ht' hκ hb hb' hΛ hw
    he hB hdiam hline
  have hc := connectionBudget_pos m hρ hb hΛ
  have ht₀ := zero_lt_one.trans_le hκ
  have hne : B.Nonempty := by
    obtain ⟨g,d₀,d,hd₀,hd,_,hB'⟩ := hB
    rw [hB']
    exact ⟨_,0,⟨by simpa using hd₀,fun i => by simpa using hd i⟩,rfl⟩
  let : Nonempty B := hne.to_subtype
  refine IsOs.mono hU zero_le_one (by positivity) ?_ (ae_of_all _ fun ω => ?_)
  · refine aemeasurable_iSup_of_continuous
      (F := fun ω (z : B) => X.passTime ω x z - ⟪(z : Pt m) - x, e⟫)
      (fun ω => ?_) (fun ω => ?_) (fun z => (aemeasurable_passTime x z).sub_const _)
    · exact ((continuous_passTime hb' ω).comp (continuous_const.prodMk continuous_subtype_val)).sub
        ((continuous_subtype_val.sub continuous_const).inner continuous_const)
    · exact ⟨U ω,by rintro _ ⟨z,rfl⟩; exact hh ω z z.2⟩
  · exact ciSup_le fun z => hh ω _ z.2

end FPP3
