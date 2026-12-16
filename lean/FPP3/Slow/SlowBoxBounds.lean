module

public import FPP3.Slow.SlowMomentBounds
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.CriticalBoxMoments
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moments on pairs of transverse boxes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}
variable {E Q H D c d ε R : ℝ} {N : ℕ}

theorem slow_box_connection_count (hχ : 0 < χ) (hc : 0 < c) (hδ : 0 < δ) (m : ℕ) (b : ℝ) :
    ∃ N : ℕ, 1 ≤ N ∧ 16/(N:ℝ) ≤ c ∧
      (4 * connectionBudget m χ b 0) * (1/(N:ℝ))^χ ≤ δ/2 := by
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop (1:ℝ)
  have he := (ht.rpow (tendsto_const_nhds (x := χ))
    (Or.inr hχ)).const_mul (4 * connectionBudget m χ b 0)
  rw [zero_rpow hχ.ne',mul_zero] at he
  have hl := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop (16:ℝ)
  exact ((eventually_ge_atTop (1:ℕ)).and
    ((hl.eventually (ge_mem_nhds hc)).and (he.eventually (ge_mem_nhds (half_pos hδ))))).exists

theorem slow_box_count_scale (hb : 0 ≤ b) (hA : 0 < A) (hχ : 0 < χ)
    (hL : 0 < L) (hN : 1 ≤ N)
    (hδN : (4 * connectionBudget m χ b 0) * (1/(N:ℝ))^χ ≤ δ/2) :
    4 * (connectionBudget m χ b 0 * (A*(L/N)^χ)) +
      (δ/4 * (A*L^χ) + δ/4 * (A*L^χ)) ≤ δ * (A*L^χ) := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hn' : (1:ℝ) ≤ N := by exact_mod_cast hN
  have hc := connectionBudget_pos m hχ hb (le_refl 0)
  have hu : A*(L/N)^χ ≤ (1/(N:ℝ))^χ * (A*L^χ) := by
    rw [show L/N=(1/(N:ℝ))*L by ring,mul_rpow (by positivity) hL.le,mul_left_comm A]
  have hv := mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ 4 * connectionBudget m χ b 0)
  linarith only [hv,mul_le_mul_of_nonneg_right hδN (by positivity : 0 ≤ A*L^χ)]

theorem slow_shifted_box_moment (hm : 1 ≤ m) (hA : 1 ≤ A) (hχ : 0 < χ)
    (h : ProfileScale X A χ L) (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hN : 1 ≤ N) (hcN : 16/(N:ℝ) ≤ c)
    (hδN : (4 * connectionBudget m χ b 0) * (1/(N:ℝ))^χ ≤ δ/2)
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
  have hρ := hχ
  have hc := connectionBudget_pos m hρ hb (le_refl 0)
  obtain ⟨h₁,h₂,h₃⟩ := box_count_geometry hN hcN hL hs hw
  obtain ⟨U,hU,_,hh⟩ := shifted_box hm hA hρ le_rfl h ht h₂ hb hb' (by positivity) h₃
    he hxy h₁ hB hB' (by positivity) hpair
  refine shifted_passTime_box_supremum hb' ⟨_,chordBox_center hB⟩ ⟨_,chordBox_center hB'⟩
    (by positivity) (hU.mono_scale zero_le_one (by positivity)
      (slow_box_count_scale hb hp hχ hL hN hδN)) ?_
  intro ω u hu v hv
  exact (hh ω u hu v hv).trans_eq (by ring)

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {M : SlowParameters} {a b A χ s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}
variable {c d D R ε δ H : ℝ}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}

theorem slow_box_moments (hm : 1 ≤ m) (h : SlowEnvelope P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (slowAmplitude M j) (slowIndex M) (L j))
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ)
    (hΛ : 0 ≤ Λ) :
    ∃ (N : ℕ) (H : ℝ), 1 ≤ N ∧ 0 < H ∧ ∀ᶠ j in atTop,
      ∀ (s w : ℝ) (x y e : Pt m) (B B' : Set (Pt m)),
      s ∈ Icc (c*(L j)) (d*(L j)) → w^2 ≤ Λ*(L j)*slowScale M j (L j) →
      ‖e‖ = 1 → y-x = s • e →
      ChordBox B x e (L j/N) w → ChordBox B' y e (L j/N) w →
      IsOs X.P 1 (δ * slowScale M j (L j))
        (fun ω => (⨆ (u : B) (v : B'), |X.passTime ω u v - dist (u : Pt m) v|) - H * slowScale M j (L j)) := by
  obtain ⟨N,hN,hcN,hδN⟩ := slow_box_connection_count h.1.1 hc hδ m b
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  obtain ⟨H,hH,hh⟩ := slow_moments_pair hm h hb hb' hX hp
    (half_pos hc) (by positivity : 0 < 2*d) (by positivity : 0 < δ/4)
  refine ⟨N,8*(N:ℝ)*Λ + 2*H,hN,by positivity,?_⟩
  filter_upwards [hh,(tendsto_slow_length h).eventually (eventually_ge_atTop ((16:ℝ)*N)),
    (tendsto_slowAmplitude h.1).eventually (eventually_ge_atTop 1)] with j hj ht hA
  intro s w x y e B B' hs hw he hxy hB hB'
  refine slow_shifted_box_moment hm hA h.1.1 (hp j) hb hb' hN hcN hδN
    (slow_length_pos h j) ((le_div_iff₀ hn).mpr ht) hΛ hδ hs.1 hw he hxy hB hB' ?_
  intro p q hd'
  exact hj p q ⟨by linarith only [hs.1,hd'.1],by linarith only [hs.2,hd'.2]⟩

end

end FPP3
