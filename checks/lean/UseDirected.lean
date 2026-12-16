module

public import FPP3.Directed.Transverse
public import FPP3.Prism.SplitCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# An annulus crossed by every sufficiently inexpensive curve

Combine the two exceptional events at one fixed height. The conclusion
concerns every admissible curve on the same event, even when the curve
is chosen after the environment is revealed.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance FPP3 Real Set
open scoped Distributions ENNReal RealInnerProductSpace

namespace Example3D

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {d C n : ℝ} {x e : Pt 2}

theorem keep_half_mass {E F : Set Ω} (hd : 0 < d)
    (hF : ENNReal.ofReal d ≤ P F) (hE : P E ≤ ENNReal.ofReal (d/2)) :
    ENNReal.ofReal (d/2) ≤ P (F \ E) := by
  apply ENNReal.le_of_add_le_add_right (ENNReal.ofReal_ne_top (r := d/2))
  rw [← ENNReal.ofReal_add (by positivity) (by positivity),add_halves]
  refine hF.trans ((measure_mono (show F ⊆ (F \ E) ∪ E from fun x hx => ?_)).trans
    ((measure_union_le _ _).trans (add_le_add le_rfl hE)))
  by_cases he : x ∈ E
  · exact Or.inr he
  · exact Or.inl ⟨hx,he⟩

theorem tube_height (hd : 0 < d) (hC : 0 < C) :
    ∃ H : ℝ, 0 < H ∧ 2*exp (-(H^2/C)) ≤ d/2 := by
  refine ⟨√(C*(4/d)),by positivity,?_⟩
  rw [sq_sqrt (by positivity),mul_div_cancel_left₀ _ hC.ne',exp_neg,← div_eq_mul_inv,
    div_le_iff₀ (exp_pos _)]
  have he : 4/d ≤ exp (4/d) :=
    (le_add_of_nonneg_right zero_le_one).trans (add_one_le_exp _)
  exact (show 2 = d/2*(4/d) by field_simp; ring).trans_le
    (mul_le_mul_of_nonneg_left he (by positivity))

theorem curve_crosses (hn : 0 ≤ n) (he : ‖e‖ = 1) (γ : RectifiableCurve (Pt 2))
    (h0 : γ.toFun 0 = x) (h1 : γ.toFun 1 = x+n • e) :
    ∃ t ∈ Icc (0:ℝ) 1, ⟪γ.toFun t-x,e⟫ = (1/2:ℝ)*n := by
  have hc : Continuous (fun z : Pt 2 => ⟪z-x,e⟫) :=
    (continuous_id.sub continuous_const).inner continuous_const
  refine intermediate_value_Icc zero_le_one (hc.comp_continuousOn γ.continuousOn) ?_
  simp only [Function.comp_apply,h0,h1,sub_self,inner_zero_left,add_sub_cancel_left,real_inner_smul_left,
    real_inner_self_eq_norm_sq,he,one_pow,mul_one,mem_Icc]
  constructor <;> linarith only [hn]

variable [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem annulus (hW : IsWhiteNoise W P)
    (hf₀ : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ r H N : ℝ, 0 < r ∧ 0 < H ∧ 0 < N ∧ ∀ n : ℝ, N ≤ n → ∀ x e : Pt 2, ‖e‖ = 1 →
      let y := x + n • e
      let ρ := fun ω => convolutionDensity f σ (W ω)
      let T := fun ω => passageTime (ρ ω) x y
      let A := √(variance T P)
      0 < A ∧ ∃ G, MeasurableSet G ∧ ENNReal.ofReal r ≤ P G ∧ ∀ ω ∈ G,
        let paths := {γ : RectifiableCurve (Pt 2) | γ.toFun 0 = x ∧ γ.toFun 1 = y ∧
          pathCost (ρ ω) γ ≤ T ω + r*A}
        paths.Nonempty ∧ ∀ γ ∈ paths,
          (∃ t ∈ Icc (0:ℝ) 1, ⟪γ.toFun t-x,e⟫ = (1/2:ℝ)*n) ∧
          ∀ t ∈ Icc (0:ℝ) 1,
            let z := γ.toFun t
            let L := ⟪z-x,e⟫
            let R := ‖z-x-L • e‖
            R ≤ H*√(n*A) ∧ (|L-(1/2:ℝ)*n| ≤ r*n → r*√(n*A) < R) := by
  obtain ⟨d,C,N,hd,hC,hN,hw⟩ := transverse_fluctuations hW hf₀ hrad hf hI hσ ha hb hder
    hsign (show 1/2 ∈ Ioc (0:ℝ) (1/2) from ⟨by norm_num,le_rfl⟩) zero_lt_one
  obtain ⟨H,hH,hh⟩ := tube_height hd hC
  let r := min (d/2) 1
  have hr : 0 < r := by unfold r; positivity
  have hrd : r ≤ d := (min_le_left _ _).trans (half_le_self hd.le)
  refine ⟨r,H,N,hr,hH,hN,?_⟩
  intro n hn x e he
  have hn' := hN.trans_le hn
  obtain ⟨hA,hu,hl⟩ := hw n hn x e he
  obtain ⟨E,hm,hE,hu⟩ := hu H hH.le
  obtain ⟨F,hk,hF,hl⟩ := hl (1/2) ⟨le_rfl,by norm_num⟩
  have hG := keep_half_mass hd hF (hE.trans (ENNReal.ofReal_le_ofReal hh))
  refine ⟨hA,F \ E,hk.diff hm,(ENNReal.ofReal_le_ofReal (min_le_left _ _)).trans hG,?_⟩
  intro ω hω
  let ρ := convolutionDensity f σ (W ω)
  have hc : Measurable ρ :=
    (Infra.Example.measurable_convolutionDensity f hf σ hσ.continuous).comp
      (measurable_const (a := W ω) |>.prodMk measurable_id)
  have hb' : ∀ z, ρ z ≤ b := fun _ => (hb _).2
  refine ⟨exists_near_path hb' x (x+n • e) (mul_pos hr hA),?_⟩
  intro γ hγ
  obtain ⟨h0,h1,hγ⟩ := hγ
  refine ⟨curve_crosses hn'.le he γ h0 h1,?_⟩
  intro t ht
  have hcost := nearCurve_split hc hb' (mul_pos hr hA).le h0 h1
    ((pathCost_near_iff hb' (mul_pos hr hA).le γ h0 h1).mpr hγ) ht
  refine ⟨hu ω hω.2 _ (hcost.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_right
    (min_le_right _ _) hA.le))),?_⟩
  intro hx
  apply lt_of_not_ge
  intro hy
  exact (hl ω hω.1 _ (hx.trans (mul_le_mul_of_nonneg_right hrd hn'.le))
    (hy.trans (mul_le_mul_of_nonneg_right hrd (sqrt_nonneg _)))).not_ge
      (hcost.trans (add_le_add le_rfl (mul_le_mul_of_nonneg_right hrd hA.le)))

end Example3D
