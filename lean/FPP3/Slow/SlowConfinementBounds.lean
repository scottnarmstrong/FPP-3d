module

public import FPP3.Slow.EnvelopeProfile
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowOrigin
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowTubeBounds
public import FPP3.Slow.SlowWidth
public import FPP3.Braids.RecordConfinement
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform tube estimates under the canonical law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {M : SlowParameters} {ρ w Λ κ : ℝ} {x y e : Pt 2} {B B' : Set (Pt 2)}
variable {L : ℕ → ℝ} {c d δ H K : ℝ}
open IsotropicVariance.Paper.Proofs.Profiles

theorem slow_canonical_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hd : 0 < d) (hK : 0 < K) :
    ∃ C : ℝ, 0 < C ∧ ∀ c : ℝ, 0 < c → ∀ᶠ j in atTop,
      ∀ (n r : ℝ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (B B' : Set (Pt 2)),
      n ∈ Icc (c*(L j)) (d*(L j)) → n ≤ r → r ≤ 2*n →
      IsRectBox B (g 0) → IsRectBox B' (g (r • e₁)) →
      (∀ u ∈ B, dist u (g 0) ≤ K * slowWidth M j n) →
      (∀ v ∈ B', dist v (g (r • e₁)) ≤ K * slowWidth M j n) →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 (C * slowScale M j n) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ u ∈ B, ∀ v ∈ B', ∀ z,
          passageTime (convolutionDensity f σ ω) u z + passageTime (convolutionDensity f σ ω) z v ≤
            passageTime (convolutionDensity f σ ω) u v + max 1 (slowScale M j n) →
          ‖Pt.tr (g.symm z)‖^2 ≤ n * U ω := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let X := Bridge.whiteSetting μ hμ _
    (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)
  have hn : X.IsNormalized := by
    refine hX.1.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  have hp (j : ℕ) : ProfileScale X (slowAmplitude M j) (slowIndex M) (L j) :=
    h.profile hμ hrad hf hσ ha hb j
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  exact slow_tubes (by decide : 1 ≤ 2) h ha (fun _ _ => (hb _).1) hb'
    (fun _ _ => (hb _).2) hn hp hd hK

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C V : ℝ}

theorem slow_window_tube_radius (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (hV : 0 ≤ V)
    (hz : ‖Pt.tr ((axisFrame (L j) t).symm (slowPoint L M j s z))‖ ^ 2 ≤ ((u-t)*L j) * V) :
    ‖z‖^2 ≤ d / slowScale M j (L j) * V := by
  have hl := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hl
  have hq := slowScale_pos h.1 j hl
  rw [slowPoint,axisFrame_radius hw.le,mul_pow,slowWidth_square h.1 j hl] at hz
  rw [div_mul_eq_mul_div,le_div_iff₀ hq]
  exact le_of_mul_le_mul_left
    (by linarith only [hz,mul_le_mul_of_nonneg_right (slow_window_length h hc hs j).2.2 hV]) hl

theorem slow_window_tube_budget (h : SlowEnvelope P F M L)
    (hc : 0 < c) (hs : u-t ∈ Icc c d) (hC : 0 < C)
    {U : Ω → ℝ} (hU : IsOs P 1 (C*slowScale M j ((u-t)*L j)) U) :
    IsOs P 1 (d * (C * max 1 d)) (fun ω => d / slowScale M j (L j) * U ω) := by
  have hl := slow_length_pos h j
  have hq := slowScale_pos h.1 j hl
  have hq' := slowScale_pos h.1 j (slow_window_length h hc hs j).1
  have hd := (hc.trans_le hs.1).trans_le hs.2
  have hV := (isOs_mul_iff (div_pos hd hq)).mpr hU
  refine hV.mono_scale zero_le_one (by positivity) ?_
  rw [div_mul_eq_mul_div,div_le_iff₀ hq]
  linarith only [mul_le_mul_of_nonneg_left (slow_window_scale h hc hs j) (mul_pos hd hC).le]

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}

theorem slowRecord_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 C U ∧ (∀ ω, 0 ≤ U ω) ∧
        ∀ ω s x y z, ‖x‖ ≤ B → ‖y‖ ≤ B →
          slowField f σ L M j ω t u x y =
            slowField f σ L M j ω t s x z + slowField f σ L M j ω s u z y →
          ‖z‖^2 ≤ U ω := by
  obtain ⟨C,hC,hh⟩ := slow_canonical_tubes hμ hrad hf hσ ha hb hX h hd
    (by positivity : 0 < √2 * B * max 1 (1/c))
  refine ⟨d * (C * max 1 d),by positivity,?_⟩
  filter_upwards [hh c hc] with j hj
  intro t u hs
  have hn := slow_window_length h hc hs j
  have hl := slow_length_pos h j
  have hw := slowWidth_pos h.1 j hl
  have hq := slowScale_pos h.1 j hl
  let g := axisFrame (L j) t
  let I := fiberBox (slowPoint L M j t 0) (B*slowWidth M j (L j))
  let J := fiberBox (slowPoint L M j u 0) (B*slowWidth M j (L j))
  have hI : IsRectBox I (g 0) := by
    rw [show g 0 = slowPoint L M j t 0 from axisFrame_start _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  have hJ : IsRectBox J (g (((u-t)*L j) • e₁)) := by
    rw [show g (((u-t)*L j) • e₁) = slowPoint L M j u 0 from axisFrame_end _ _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  obtain ⟨U,hU,hU',hk⟩ := hj _ _ g I J hn.2 le_rfl (by linarith only [hn.1]) hI hJ
    (by rw [show g 0 = slowPoint L M j t 0 from axisFrame_start _ _ _]
        exact fun _ hv => slow_window_radius h hc hs j hB hv)
    (by rw [show g (((u-t)*L j) • e₁) = slowPoint L M j u 0 from axisFrame_end _ _ _ _]
        exact fun _ hv => slow_window_radius h hc hs j hB hv)
  refine ⟨_,slow_window_tube_budget h hc hs hC hU,
    (fun ω => mul_nonneg (div_pos hd hq).le (hU' ω)),?_⟩
  intro ω s x y z hx hy hz
  have hx' : slowPoint L M j t x ∈ I :=
    braidPoint_fiberBox hw.le _ _ (by rwa [dist_zero_right])
  have hy' : slowPoint L M j u y ∈ J :=
    braidPoint_fiberBox hw.le _ _ (by rwa [dist_zero_right])
  refine slow_window_tube_radius (s := s) h hc hs (hU' ω) (hk ω _ hx' _ hy' _ ?_)
  rw [← (slowRecord_exact_iff h).mp hz]
  exact le_add_of_nonneg_right (zero_le_one.trans (le_max_left _ _))

theorem slowRecord_confinement (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ∃ (s : ℝ) (x y z : BraidSpace), ‖x‖ ≤ B ∧ ‖y‖ ≤ B ∧
          slowField f σ L M j ω t u x y =
            slowField f σ L M j ω t s x z + slowField f σ L M j ω s u z y ∧
          H ≤ ‖z‖} ≤ ENNReal.ofReal (2*exp (-(H^2/C))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := slowRecord_tubes hμ hrad hf hσ ha hb hX h hc hd hB
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro t u hs H hH
  obtain ⟨U,hU,_,hk⟩ := hj t u hs
  have he := measure_ge_le_of_isOs hU zero_lt_one hC
    (by positivity : 0 ≤ H^2/C)
  rw [rpow_one,mul_div_cancel₀ _ hC.ne'] at he
  refine (measure_mono ?_).trans he
  rintro ω ⟨s,x,y,z,hx,hy,hz,hz'⟩
  exact (pow_le_pow_left₀ hH hz' 2).trans (hk ω s x y z hx hy hz)

theorem slowRecord_crossing_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ¬ HasCrossingBound (slowField f σ L M j ω) t u B H} ≤ ENNReal.ofReal (2*exp (-(H^2/C))) := by
  obtain ⟨C,hC,hh⟩ := slowRecord_confinement hμ hrad hf hσ ha hb hX h hc hd hB
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro t u hs H hH
  refine (measure_mono ?_).trans (hj t u hs H hH)
  intro ω hω
  by_contra he
  apply hω
  intro s hv x y hx hy
  obtain ⟨z,hz⟩ := (slowRecord_compose hf hσ ha hb h j ω t s u hv.1 hv.2 x y).2
  exact ⟨z,le_of_not_gt (fun hz' => he ⟨s,x,y,z,hx,hy,hz,hz'.le⟩),hz⟩

end

end FPP3
