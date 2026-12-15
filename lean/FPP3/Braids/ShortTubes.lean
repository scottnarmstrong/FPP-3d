module

public import FPP3.Braids.CanonicalMoments
public import FPP3.Braids.CriticalWidth
public import FPP3.Braids.TubeClearance
public import FPP3.Braids.TubeRadius
public import FPP3.Braids.WindowTube
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Short translated steps
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ : ℝ} {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

variable {K : ℝ}
variable {R₀ : ℝ}

theorem scaled_radius_budget (m : ℕ) (hb : 0 ≤ b) (hD : 1 ≤ D)
    (hC : 1 ≤ C₀) (hs : s ≤ 1) (Λ : ℝ) :
    s * tubeRadiusBudget m b D C₀ Λ ≤ tubeRadiusBudget m b D C₀ (s*Λ) := by
  have he : tubeRadiusBudget m b D C₀ (s*Λ) = s * tubeRadiusBudget m b D C₀ Λ +
      (1-s) * tubeRadiusBudget m b D C₀ 0 := by
    unfold tubeRadiusBudget tubeCostBudget tubeRouteBudget boxBudget connectionBudget tubeCharge
    ring
  rw [he]
  exact le_add_of_nonneg_right
    (mul_nonneg (sub_nonneg.mpr hs) (tubeRadiusBudget_pos m hb hD hC le_rfl).le)

theorem short_radius_square (hs : 0 < s) (hs' : s ≤ 1) (R₀ : ℝ) :
    s * (√2 * (R₀ * √s) * max 1 (1/s)) ^ 2 = 2*R₀^2 := by
  rw [max_eq_right ((le_div_iff₀ hs).mpr (by simpa using hs')),mul_pow,mul_pow,
    sq_sqrt (by norm_num : (0:ℝ) ≤ 2),mul_pow,sq_sqrt hs.le]
  field_simp

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Paper.Proofs.Localization
variable {n C₀ : ℝ} {g : Pt m ≃ᵃⁱ[ℝ] Pt m}

variable {K : ℝ}

theorem scale_tubes (hm : 1 ≤ m) (h : CriticalRecords P F M L)
    (ha : 0 < a) (ha' : ∀ ω y, a ≤ X.ρ ω y)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j))
    (hd : 0 < d) (R₀ : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ s K : ℝ, 0 < s → s ≤ 1 → 0 < K → s*K^2 = 2*R₀^2 →
      ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt m ≃ᵃⁱ[ℝ] Pt m) (B B' : Set (Pt m)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * recordWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * recordWidth M j n) →
      ∃ U : X.Ω → ℝ, IsOs X.P 1 (C/s * recordScale M j n) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
          X.passTime ω u z + X.passTime ω z v ≤ X.passTime ω u v + 1 →
          ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  let C₀ := tubeReach a b
  have hc : 1 ≤ C₀ := tubeReach_one ha hb
  have hl := zero_lt_one.trans_le (one_le_boxL (m := m) (zero_le_one.trans hc))
  obtain ⟨D,hD,he⟩ := extended_profile hm h hb hb' hX hp (mul_pos hl hd)
  refine ⟨_,tubeRadiusBudget_pos m hb hD hc (by positivity : 0 ≤ 2*R₀^2),?_⟩
  intro s K hs hs' hK hR c hc'
  have hε : 0 < min (1/(1000*(√m+1))) (1/(500*K)) := by positivity
  filter_upwards [he,critical_relative_width h hc' d hε,
    (tendsto_recordAmplitude h.1).eventually (eventually_ge_atTop 1)] with j hj hq hA
  intro n r g B B' hn hr hr' hB hB' hu hv
  obtain ⟨hn₁,hw⟩ := hq n hn
  have hn₀ : 0 < n := by linarith only [hn₁]
  obtain ⟨hε',hWn⟩ := eps_le_of_W_le (m := m) hn₀.le
    (hw.trans (mul_le_mul_of_nonneg_right (min_le_left _ _) hn₀.le))
  have hw' : 500 * (K * recordWidth M j n) ≤ n := by
    have hh := hw.trans (mul_le_mul_of_nonneg_right (min_le_right _ _) hn₀.le)
    rw [one_div,inv_mul_eq_div,le_div_iff₀ (by positivity)] at hh
    linarith only [hh]
  have hWQ := recordWidth_square h.1 j hn₀
  have hw₂ : (K * recordWidth M j n)^2 ≤ K^2*n*recordScale M j n := by
    rw [mul_pow,hWQ,mul_assoc]
  have hL : boxL m C₀ * n ≤ boxL m C₀ * d * L j := by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hn.2 hl.le
  obtain ⟨U,hU,hU',ht⟩ := tube_radius hm hA hD (criticalIndex_bounds j).1
    (by linarith only [(criticalIndex_bounds j).2]) hj hn₁ rfl hL ha ha' hb hb' hWQ hε'
    (recordWidth_pos h.1 j hn₀) hWn (sq_nonneg K) hw₂ hw' hr hr' g hB hB' hu hv
  refine ⟨U,?_,hU',ht⟩
  have hh := scaled_radius_budget m hb hD hc hs' (K^2)
  rw [hR] at hh
  have hQ := recordScale_pos h.1 j hn₀
  refine hU.mono_scale zero_le_one
    (mul_pos (tubeRadiusBudget_pos m hb hD hc (sq_nonneg K)) hQ) ?_
  exact mul_le_mul_of_nonneg_right ((le_div_iff₀' hs).mpr hh) hQ.le

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {M ρ w Λ κ : ℝ} {x y e : Pt 2} {B B' : Set (Pt 2)}
variable {L : ℕ → ℝ} {c d δ H K : ℝ}
open IsotropicVariance.Paper.Proofs.Profiles

theorem canonical_scale_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hd : 0 < d) (R₀ : ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ s K : ℝ, 0 < s → s ≤ 1 → 0 < K → s*K^2 = 2*R₀^2 →
      ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (B B' : Set (Pt 2)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * recordWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * recordWidth M j n) →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C/s * recordScale M j n) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
          passageTime (convolutionDensity f σ ω) u z + passageTime (convolutionDensity f σ ω) z v ≤ passageTime (convolutionDensity f σ ω) u v + 1 →
          ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hp (j : ℕ) : ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j) :=
    profileScale_canonical hμ hrad hf hσ ha hb (recordAmplitude_pos h.1 j) (h.2 j).1
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact scale_tubes (by decide : 1 ≤ 2) h ha (fun _ _ => (hb _).1) hb'
    (fun _ _ => (hb _).2) hn hp hd R₀

end FPP3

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
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

theorem recordScale_short (hM : 0 < M) (j : ℕ) (ht : 0 < t)
    (hs : 0 < s) (hs' : s ≤ 1) :
    recordScale M j (s*t) ≤ s ^ ((3:ℝ)/10) * recordScale M j t := by
  rw [recordScale_rescale _ _ hs.le ht.le]
  exact mul_le_mul_of_nonneg_right (rpow_le_rpow_of_exponent_ge hs hs' (criticalIndex_bounds j).1)
    (recordScale_pos hM _ ht).le

theorem small_window_budget (h : CriticalRecords P F M L)
    (hs : 0 < s) (hs' : s ≤ 1) (hC : 0 < C)
    {U : Ω → ℝ} (hU : IsOs P 1 (C/s*recordScale M j (s*L j)) U) :
    IsOs P 1 (C * s^((3:ℝ)/10)) (fun ω => s / recordScale M j (L j) * U ω) := by
  have hl := critical_length_pos h j
  have hq := recordScale_pos h.1 j hl
  have hq' := recordScale_pos h.1 j (mul_pos hs hl)
  have hV := (isOs_mul_iff (div_pos hs hq)).mpr hU
  refine hV.mono_scale zero_le_one (by positivity) ?_
  rw [div_mul_eq_mul_div,div_le_iff₀ hq,← mul_assoc,mul_div_cancel₀ _ hs.ne',mul_assoc]
  exact mul_le_mul_of_nonneg_left (recordScale_short h.1 j hl hs hs') hC.le

theorem small_shifted_window (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = s → ∀ v : BraidSpace,
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C*s^((3:ℝ)/10)) U ∧ (∀ ω, 0 ≤ U ω) ∧
        ∀ ω x y H, ‖x‖ ≤ B*√s → ‖y‖ ≤ B*√s → 0 ≤ H →
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v)) →
          H^2 ≤ U ω := by
  obtain ⟨C,hC,hh⟩ := canonical_scale_tubes hμ hrad hf hσ ha hb hX h zero_lt_one B
  refine ⟨C,hC,?_⟩
  intro s hs hs'
  have hBs := mul_pos hB (sqrt_pos_of_pos hs)
  filter_upwards [hh s (√2 * (B * √s) * max 1 (1/s)) hs hs' (by positivity) (short_radius_square hs hs' B) s hs] with j hj
  intro t u he v
  have hr : u-t ∈ Icc s 1 := ⟨he.ge,he.le.trans hs'⟩
  have hn := window_length h hs hr j
  have hl := critical_length_pos h j
  have hw := recordWidth_pos h.1 j hl
  have hq := recordScale_pos h.1 j hl
  let g := physicalShift L M j t v
  let I := fiberBox (recordPoint L M j t v) (B*√s*recordWidth M j (L j))
  let J := fiberBox (recordPoint L M j u v) (B*√s*recordWidth M j (L j))
  have hI : IsRectBox I (g 0) := by
    rw [show g 0 = recordPoint L M j t v from physicalShift_start _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hBs hw).le
  have hJ : IsRectBox J (g (((u-t)*L j) • e₁)) := by
    rw [show g (((u-t)*L j) • e₁) = recordPoint L M j u v from physicalShift_end _ _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hBs hw).le
  obtain ⟨U,hU,hU',hk⟩ := hj _ _ g I J hn.2 le_rfl (by linarith only [hn.1]) hI hJ
    (by rw [show g 0 = recordPoint L M j t v from physicalShift_start _ _ _ _ _]
        exact fun _ hv => window_radius h hs hr j hBs hv)
    (by rw [show g (((u-t)*L j) • e₁) = recordPoint L M j u v from physicalShift_end _ _ _ _ _ _]
        exact fun _ hv => window_radius h hs hr j hBs hv)
  rw [he] at hU
  refine ⟨_,small_window_budget h hs hs' hC hU,
    (fun ω => mul_nonneg (div_pos hs hq).le (hU' ω)),?_⟩
  intro ω x y H hx hy hH hC'
  have hx' : recordPoint L M j t (x+v) ∈ I :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hx)
  have hy' : recordPoint L M j u (y+v) ∈ J :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hy)
  exact loss_of_clearance h hs (show u-t ∈ Icc s s from ⟨he.ge,he.le⟩) (hU' ω) hH (hk ω _ hx' _ hy') hC'

theorem small_shifted_tube (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ᶠ j in atTop,
      ∀ t u : ℝ, u-t = s → ∀ v : BraidSpace,
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ B*√s ∧ ‖y‖ ≤ B*√s ∧
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v))} ≤
          ENNReal.ofReal (2*exp (-(H^2/(C*s^((3:ℝ)/10))))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := small_shifted_window hμ hrad hf hσ ha hb hX h hB
  refine ⟨C,hC,?_⟩
  intro s hs hs'
  have hC₀ : 0 < C*s^((3:ℝ)/10) := by positivity
  filter_upwards [hh s hs hs'] with j hj
  intro t u he v H hH
  obtain ⟨U,hU,_,hk⟩ := hj t u he v
  have he := measure_ge_le_of_isOs hU zero_lt_one hC₀
    (by positivity : 0 ≤ H^2/(C*s^((3:ℝ)/10)))
  rw [rpow_one,mul_div_cancel₀ _ hC₀.ne'] at he
  refine (measure_mono ?_).trans he
  rintro ω ⟨x,y,hx,hy,hC'⟩
  exact hk ω x y H hx hy hH hC'

end FPP3
