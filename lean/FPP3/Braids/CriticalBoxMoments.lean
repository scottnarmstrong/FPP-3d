module

public import FPP3.Braids.BoxMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Arbitrary exponential scales for two rectangles on the record sequence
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

theorem critical_box_moments (hm : 1 ≤ m) (h : CriticalRecords P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j))
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ)
    (hΛ : 0 ≤ Λ) :
    ∃ (N : ℕ) (H : ℝ), 1 ≤ N ∧ 0 < H ∧ ∀ᶠ j in atTop,
      ∀ (s w : ℝ) (x y e : Pt m) (B B' : Set (Pt m)),
      s ∈ Icc (c*(L j)) (d*(L j)) → w^2 ≤ Λ*(L j)*recordScale M j (L j) →
      ‖e‖ = 1 → y-x = s • e →
      ChordBox B x e (L j/N) w → ChordBox B' y e (L j/N) w →
      IsOs X.P 1 (δ * recordScale M j (L j))
        (fun ω => (⨆ (u : B) (v : B'), |X.passTime ω u v - dist (u : Pt m) v|) - H * recordScale M j (L j)) := by
  obtain ⟨N,hN,hcN,hδN⟩ := box_connection_count hc hδ m b
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  obtain ⟨H,hH,hh⟩ := critical_moments_pair hm h hb hb' hX hp
    (half_pos hc) (by positivity : 0 < 2*d) (by positivity : 0 < δ/4)
  refine ⟨N,8*(N:ℝ)*Λ + 2*H,hN,by positivity,?_⟩
  filter_upwards [hh,(tendsto_critical_length h).eventually (eventually_ge_atTop ((16:ℝ)*N)),
    (tendsto_recordAmplitude h.1).eventually (eventually_ge_atTop 1)] with j hj ht hA
  intro s w x y e B B' hs hw he hxy hB hB'
  refine shifted_box_moment hm hA (criticalIndex_bounds j).1 (hp j) hb hb' hN hcN hδN
    (critical_length_pos h j) ((le_div_iff₀ hn).mpr ht) hΛ hδ hs.1 hw he hxy hB hB' ?_
  intro p q hd'
  exact hj p q ⟨by linarith only [hs.1,hd'.1],by linarith only [hs.2,hd'.2]⟩

end FPP3
