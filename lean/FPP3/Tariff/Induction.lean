module

public import FPP3.Tariff.Costs
public import FPP3.Tariff.Data
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The dyadic counting estimate

The outer induction doubles the number of changes. Inside a doubling step we
induct on length at all the listed prices simultaneously. This supplies the
second use of the right interval at the full number of changes.
-/

public section

namespace FPP3

variable {N : ℕ} {L ρ : Fin N → ℕ} {E : ℝ → ℕ → ℝ → ℝ → Prop} {p₀ : ℝ}

private theorem tariff_three_step (H : TariffRules E p₀) (hL : ∀ i, 50 * tariffGrid ≤ L i)
    {m D : ℝ} {u : ℕ} (hm : 0 < m) (hD : 0 ≤ D) (hu : 0 < u)
    (prev : ∀ s : ℝ, 0 < s → ∀ i,
      E s u (tariffFraction (L i)) (D * tariffFraction tariffShrink * ρ i))
    (short : ∀ a : ℝ, 0 < a → a ≤ 19 / 20 → ∀ i,
      E (m * a) (u + u) (tariffFraction (L i)) (D * ρ i))
    {i : Fin N} {w : TariffRow N} (hc : w.check L ρ i = true) :
    E m (u + u) (tariffFraction (L i)) (D * ρ i) := by
  unfold TariffRow.check at hc
  obtain ⟨hq, hb, hT, ha, hj, hr, hsum, ha', hj', hr', hβ, hα, hp, hn⟩ :=
    of_decide_eq_true hc
  have ht : 0 < w.theta L := by
    unfold TariffRow.theta
    split
    · exact lt_of_lt_of_le (by decide : 0 < 50 * tariffGrid) (hL _)
    · decide
  let k := if w.half then u else u + u
  let h₀ := if w.half then u else 0
  have hk : 0 < k := by
    unfold k
    split
    · exact hu
    · exact add_pos hu hu
  have hsize : k + h₀ = u + u := by cases e : w.half <;> simp [k, h₀, e]
  have early (b : ℝ) (hb : 0 < b) (hb' : b ≤ 19 / 20) :
      ∀ t, E (m * b) k (tariffFraction (L t)) (D * tariffFraction w.early * ρ t) := by
    cases e : w.half
    · simpa [k, TariffRow.early, e, tariffFraction_grid] using short b hb hb'
    · simpa [k, TariffRow.early, e] using prev (m * b) (mul_pos hm hb)
  have he := tariffFraction_nonneg w.early
  have hl := tariffFraction_nonneg w.late
  have hγ := tariffFraction_ge (hL w.g)
  have hA := early _ (tariffFraction_pos ha) (tariffFraction_short ha')
  have hJ := early _ (tariffFraction_pos hj) (tariffFraction_short hj') w.g
  have hR := short _ (tariffFraction_pos hr) (tariffFraction_short hr')
  rw [← hsize]
  refine H.three (k := k) (h₀ := h₀) (θ := tariffFraction (w.theta L))
    (q := tariffFraction w.q) (β := tariffFraction w.β) (γ := tariffFraction (L w.g))
    (T := tariffFraction w.T) (a := tariffFraction w.a) (j := tariffFraction w.j)
    (r := tariffFraction w.r)
    (A := fun t => D * tariffFraction w.early * tariffFraction (tariffBlend ρ (w.left t)))
    (J := D * tariffFraction w.early * ρ w.g) (R₀ := D * tariffFraction w.late * ρ w.u)
    (R := D * tariffFraction (tariffBlend ρ w.right))
    hm (tariffFraction_pos ha) (tariffFraction_pos hj) (tariffFraction_pos hr)
    (tariffFraction_add hsum) hk (tariffFraction_pos ht) (tariffFraction_pos hq)
    (tariffFraction_pos hb) (by linarith only [hγ]) (tariffFraction_pos hT)
    (fun t => (tariff_blend_pos hL (w.left t)).trans_le (tariff_alpha_le ht t (hα t)))
    (fun _ => mul_nonneg (mul_nonneg hD he) (tariffFraction_nonneg _))
    (by positivity) (by positivity) (mul_nonneg hD (tariffFraction_nonneg _))
    (by positivity) ?_ ?_ hJ ?_ (tariff_budget hp)
    (tariff_three_cost (tariffFraction_pos hq) (by positivity)
      (TariffRow.three_norm hD ha hj hr hT hn))
  · cases e : w.half
    · left
      have hz : tariffFraction 0 = 0 := by simp [tariffFraction]
      simp [h₀, TariffRow.theta, TariffRow.late, e, tariffFraction_grid, hz]
    · right
      simpa [h₀, TariffRow.theta, TariffRow.late, e] using
        And.intro hu (prev _ (mul_pos hm (tariffFraction_pos hr)) w.u)
  · exact fun t => H.mono (H.blend hA (w.left t)) (tariff_alpha_le ht t (hα t)) le_rfl
  · rw [hsize]
    exact H.mono (H.blend hR w.right) (tariff_beta_le hβ) le_rfl

private theorem tariff_double (H : TariffRules E p₀)
    (hL : ∀ i, 50 * tariffGrid ≤ L i) (hρ : ∀ i, 0 < ρ i)
    {W : Fin N → Fin N ⊕ TariffRow N} (hw : ∀ i, tariffCheck L ρ i (W i) = true)
    {D : ℝ} {u : ℕ} (hD : 2 ≤ D) (hu : 0 < u)
    (prev : ∀ s : ℝ, 0 < s → ∀ i,
      E s u (tariffFraction (L i)) (D * tariffFraction tariffShrink * ρ i)) :
    ∀ m : ℝ, 0 < m → ∀ i, E m (u + u) (tariffFraction (L i)) (D * ρ i) := by
  have hD' : 0 ≤ D := by linarith
  have hp (i : Fin N) : 0 < tariffFraction (L i) :=
    lt_of_lt_of_le (by norm_num) (tariffFraction_ge (hL i))
  apply tariff_length_induction
  · intro m hm h i
    exact H.small hm h (add_pos hu hu) (hp i)
      (hD.trans (le_mul_of_one_le_right hD' (by exact_mod_cast Nat.succ_le_of_lt (hρ i))))
  intro m hm short i
  have hc := hw i
  cases e : W i with
  | inl v =>
    rw [e, tariffCheck] at hc
    obtain ⟨hpv, hcost⟩ := of_decide_eq_true hc
    have hA := prev (m * (1 / 2)) (by positivity) v
    have hs := tariffFraction_nonneg tariffShrink
    exact H.divide hm (by norm_num) (by norm_num) (by norm_num) hu hu
      (hp v) (hp v) (by positivity) (by positivity) (by positivity) hA hA
      (tariff_product_le hpv) (tariff_divide_cost hD' hcost)
  | inr w =>
    rw [e, tariffCheck] at hc
    exact tariff_three_step H hL hm hD' hu prev short hc

private theorem tariff_iterate (H : TariffRules E p₀)
    (h : ∀ i, 50 * tariffGrid ≤ L i ∧ 0 < ρ i)
    {W : Fin N → Fin N ⊕ TariffRow N} (hw : ∀ i, tariffCheck L ρ i (W i) = true)
    {n : ℕ} (hn : p₀ ≤ 2^n) (d : ℕ) :
    ∀ m : ℝ, 0 < m → ∀ i,
      E m (2^d) (tariffFraction (L i)) (2 * 64^n * tariffFactor^d * ρ i) := by
  have hbase : 2 ≤ (2 : ℝ) * 64^n :=
    le_mul_of_one_le_right (by norm_num) (one_le_pow₀ (by norm_num))
  induction d with
  | zero =>
    intro m hm i
    rw [pow_zero, pow_zero, mul_one]
    exact H.mono (H.one_change hn _ (tariffFraction_ge (h i).1) m hm) le_rfl
      (le_mul_of_one_le_right (by positivity) (by exact_mod_cast Nat.succ_le_of_lt (h i).2))
  | succ d ih =>
    have hD : 2 ≤ (2 : ℝ) * 64^n * tariffFactor^(d + 1) :=
      hbase.trans (le_mul_of_one_le_right (by positivity) (one_le_pow₀ one_lt_tariffFactor.le))
    rw [show (2 : ℕ)^(d + 1) = 2^d + 2^d by rw [pow_succ, mul_two]]
    refine tariff_double H (fun i => (h i).1) (fun i => (h i).2) hw hD (by positivity) ?_
    rw [pow_succ, mul_assoc (2 * 64^n : ℝ), mul_assoc (tariffFactor ^ d),
      tariffFactor_mul_shrink, mul_one]
    exact ih

/-- Count `2^d` changes at one fixed price, uniformly in the length. The dependence
on the one-change price threshold is polynomial, since `64^n = (2^n)^6`. -/
theorem tariff_dyadic :
    ∃ K : ℝ, 1 < K ∧ (K^2)^25 < 2^474 ∧ ∃ P C : ℝ, 0 < P ∧ 0 < C ∧
      ∀ (n : ℕ) (p₀ : ℝ), p₀ ≤ 2^n → ∀ E, TariffRules E p₀ →
        ∀ (d : ℕ) (m : ℝ), 0 < m → E m (2^d) P (C * 64^n * K^d) := by
  obtain ⟨L, ρ, W, h, hw⟩ := exists_tariff_table
  have hρ := (h 0).2
  refine ⟨tariffFactor, one_lt_tariffFactor, tariffFactor_sq_lt, tariffFraction (L 0),
    2 * ρ 0, lt_of_lt_of_le (by norm_num) (tariffFraction_ge (h 0).1), by positivity, ?_⟩
  intro n p₀ hn E H d m hm
  convert tariff_iterate H h hw hn d m hm 0 using 1
  ring

end FPP3
