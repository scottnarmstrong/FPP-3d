module

public import FPP3.Braids.WindowTube
public import FPP3.Braids.RecordCompose
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common scaled radius for all minimizing intermediate positions
-/

public section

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
variable {C : ℝ}

theorem record_tubes (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 C U ∧ (∀ ω, 0 ≤ U ω) ∧
        ∀ ω s x y z, ‖x‖ ≤ B → ‖y‖ ≤ B →
          recordField f σ L M j ω t u x y =
            recordField f σ L M j ω t s x z + recordField f σ L M j ω s u z y →
          ‖z‖^2 ≤ U ω := by
  obtain ⟨C,hC,hh⟩ := canonical_tubes hμ hrad hf hσ ha hb hX h hd
    (by positivity : 0 < √2 * B * max 1 (1/c))
  refine ⟨d * (C * max 1 d),by positivity,?_⟩
  filter_upwards [hh c hc] with j hj
  intro t u hs
  have hn := window_length h hc hs j
  have hl := critical_length_pos h j
  have hw := recordWidth_pos h.1 j hl
  have hq := recordScale_pos h.1 j hl
  let g := axisFrame (L j) t
  let I := fiberBox (recordPoint L M j t 0) (B*recordWidth M j (L j))
  let J := fiberBox (recordPoint L M j u 0) (B*recordWidth M j (L j))
  have hI : IsRectBox I (g 0) := by
    rw [show g 0 = recordPoint L M j t 0 from axisFrame_start _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  have hJ : IsRectBox J (g (((u-t)*L j) • e₁)) := by
    rw [show g (((u-t)*L j) • e₁) = recordPoint L M j u 0 from axisFrame_end _ _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  obtain ⟨U,hU,hU',hk⟩ := hj _ _ g I J hn.2 le_rfl (by linarith only [hn.1]) hI hJ
    (by rw [show g 0 = recordPoint L M j t 0 from axisFrame_start _ _ _]
        exact fun _ hv => window_radius h hc hs j hB hv)
    (by rw [show g (((u-t)*L j) • e₁) = recordPoint L M j u 0 from axisFrame_end _ _ _ _]
        exact fun _ hv => window_radius h hc hs j hB hv)
  refine ⟨_,window_tube_budget h hc hs hC hU,
    (fun ω => mul_nonneg (div_pos hd hq).le (hU' ω)),?_⟩
  intro ω s x y z hx hy hz
  have hx' : recordPoint L M j t x ∈ I :=
    braidPoint_fiberBox hw.le _ _ (by rwa [dist_zero_right])
  have hy' : recordPoint L M j u y ∈ J :=
    braidPoint_fiberBox hw.le _ _ (by rwa [dist_zero_right])
  refine window_tube_radius (s := s) h hc hs (hU' ω) (hk ω _ hx' _ hy' _ ?_)
  rw [← (record_exact_iff h).mp hz]
  linarith

end FPP3
