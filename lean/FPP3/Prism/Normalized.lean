module

public import FPP3.Prism.Reverse
public import IsotropicVariance.Infra.TimeConstant.Normalization

/-!
# Translating the path tolerance to the normalized setting
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set
open IsotropicVariance.Infra.TimeConstant IsotropicVariance.Paper.Proofs
open scoped ENNReal

namespace FPP3

variable {m : ℕ}

theorem pathCost_div {k : ℝ} (hk : 0 < k) (ρ : Pt m → ℝ) (γ : RectifiableCurve (Pt m)) :
    pathCost (fun x => ρ x / k) γ = pathCost ρ γ / k := by
  have he : γ.cost (fun x => ENNReal.ofReal (ρ x / k)) =
      γ.cost (fun x => ENNReal.ofReal (ρ x)) / ENNReal.ofReal k := by
    unfold RectifiableCurve.cost
    simp only [ENNReal.ofReal_div_of_pos hk]
    simp only [div_eq_mul_inv]
    exact lintegral_mul_const' _ _ (ENNReal.inv_ne_top.mpr (ENNReal.ofReal_ne_zero_iff.mpr hk))
  rw [pathCost, he, ENNReal.toReal_div, ENNReal.toReal_ofReal hk.le]
  rfl

theorem normalized_oneOptimal (X : Setting m) (ω : X.Ω) {u v : Pt m} {ε : ℝ}
    (hε : 0 ≤ ε) (he : ε ≤ timeConstant X)
    {γ : RectifiableCurve (Pt m)} (h0 : γ.toFun 0 = u) (h1 : γ.toFun 1 = v)
    (hγ : NearCurve (X.ρ ω) ε γ) :
    IsOneOptimal ((normalized X).ρ ω) univ u v γ := by
  obtain ⟨a, b, _, hb⟩ := X.bounds
  have h := (pathCost_near_iff (fun z => (hb ω z).2) hε γ h0 h1).mp hγ
  have hk := timeConstant_pos X
  have huv : restrictedPassageTime ((normalized X).ρ ω) univ u v =
      (normalized X).passTime ω u v := by
    simp [restrictedPassageTime, Setting.passTime, IsotropicVariance.passageTime]
  have hc : pathCost ((normalized X).ρ ω) γ ≤ (normalized X).passTime ω u v + 1 := by
    change pathCost (fun z => X.ρ ω z / timeConstant X) γ ≤
      (rescale X _ hk).passTime ω u v + 1
    rw [pathCost_div hk, rescale_passTime]
    refine le_trans (div_le_div_of_nonneg_right h hk.le) ?_
    rw [add_div]
    exact add_le_add le_rfl (div_le_one_of_le₀ he hk.le)
  refine ⟨h0, h1, fun _ _ => mem_univ _, ?_⟩
  rw [huv, ← ENNReal.ofReal_toReal (Classical.setting_curve_cost_ne_top (normalized X) ω γ)]
  exact ENNReal.ofReal_le_ofReal hc

end FPP3
