module

public import FPP3.Prism.LocalGain
public import FPP3.Prism.Orthogonal
import Mathlib.Tactic.Linarith

/-!
# Collision bound from local translations of white noise

Use one translation for each candidate group of crossing positions. The
translation only affects noise ahead of the conditioning region. Group
tests in a single plane are orthogonal whenever the spatial directions are.
Tests in separate planes are orthogonal after splitting the plane indices
into residue classes.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Finset
open IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {E ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasureSpace E]
  [BorelSpace E] [IsLocallyFiniteMeasure (volume : Measure E)]
  {μ : Measure (WhiteNoiseConfig E)} {F : WhiteNoiseConfig E → ℝ}
  {D : ℕ → WhiteNoiseConfig E → ι} {G : ℕ → Set (WhiteNoiseConfig E)}
  {J : Finset ℕ} {S T : ℕ → Set E} {w : ℕ} {a B : ℝ}

/-- The sum may be restricted to one family of group labels. No estimate
on the probability of the event G is used here. -/
theorem gaussian_collision_family (hμ : IsWhiteNoise id μ)
    (hF : MemLp F 2 μ) (hpos : ∀ ν, 0 ≤ F ν)
    (ha : 0 < a) (hB : 0 < B) (hw : 0 < w)
    (hG : ∀ i ∈ J, MeasurableSet (G i)) (hd : ∀ i ∈ J, ∀ b, MeasurableSet {ν | D i ν = b})
    (hST : ∀ i ∈ J, Disjoint (interior (S i)) (interior (T i)))
    (hwindows : ∀ i ∈ J, ∀ j ∈ J, i + w ≤ j → S i ∪ T i ⊆ S j)
    (u : ℕ → ι → 𝓓((⊤ : Opens E), ℝ)) (K : Finset ι)
    (hs : ∀ i ∈ J, ∀ b ∈ K, tsupport ⇑(u i b) ⊆ T i)
    (hsize : ∀ i ∈ J, ∀ b ∈ K, exp (∫ x, u i b x ^ 2) - 1 ≤ B)
    (hort : ∀ i ∈ J, ∀ b ∈ K, ∀ c ∈ K, c ≠ b → (∫ x, u i c x * u i b x) = 0)
    (hgain : ∀ i ∈ J, ∀ b ∈ K, ∀ᵐ ν ∂μ, F (ν + noiseDisplacement (u i b)) ≤
      F ν - (G i ∩ {x | D i x = b}).indicator (fun _ => a) ν) :
    a ^ 2 * (∑ i ∈ J, ∑ b ∈ K, ∫ ν, symbolMass μ (regionInfo (S i)) (D i) (G i) b ν ^ 2 ∂μ)
      ≤ w * B * variance F μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let q := fun i b => symbolMass μ (regionInfo (S i)) (D i) (G i) b
  let V := fun i b => localTest (u i b) (q i b)
  let X := fun i ν => ∑ b ∈ K, V i b ν
  let A := fun i => ∑ b ∈ K, ∫ ν, q i b ν ^ 2 ∂μ
  have hm (i b) : Measurable[regionInfo (S i)] (q i b) :=
    stronglyMeasurable_condExp.measurable
  have hb (i) (hi : i ∈ J) (b) : ∀ᵐ ν ∂μ, |q i b ν| ≤ 1 := by
    have hl : ∀ᵐ ν ∂μ, 0 ≤ q i b ν := eventMass_nonneg
    filter_upwards [hl, eventMass_le_one (P := μ) (regionInfo_le (S i))
      ((hG i hi).inter (hd i hi b))] with ν hn hu
    rw [abs_of_nonneg hn]
    exact hu
  have hv (i) (hi : i ∈ J) (b) : MemLp (V i b) 2 μ :=
    localTest_memLp hμ _ (hm i b) (hb i hi b)
  have hx (i) (hi : i ∈ J) : MemLp (X i) 2 μ := memLp_finsetSum _ fun b _ => hv i hi b
  have hz (i) (hi : i ∈ J) : μ[X i | regionInfo (S i)] =ᵐ[μ] 0 := by
    have hc := condExp_finsetSum (s := K) (f := V i)
      (fun b _ => (hv i hi b).integrable (by norm_num)) (regionInfo (S i))
    have he : X i = ∑ b ∈ K, V i b := by ext ν; simp only [X, Finset.sum_apply]
    have hall : ∀ᵐ ν ∂μ, ∀ b ∈ K, μ[V i b | regionInfo (S i)] ν = 0 :=
      (Finset.eventually_all K).2 fun b hb' =>
        localTest_centered hμ (hST i hi) (hs i hi b hb') (hm i b) (hb i hi b)
    rw [he]
    refine hc.trans ?_
    filter_upwards [hall] with ν hν
    rw [Finset.sum_apply]
    exact sum_eq_zero hν
  have hadapt (i) (hi : i ∈ J) (j) (hj : j ∈ J) (hij : i + w ≤ j) :
      AEStronglyMeasurable[regionInfo (S j)] (X i) μ := by
    have h := hwindows i hi j hj hij
    have hmeas : Measurable[regionInfo (S j)] (X i) := by
      refine Finset.measurable_sum K fun b hb' => ?_
      exact regional_localTest ((hs i hi b hb').trans (subset_union_right.trans h))
        ((hm i b).mono (regionInfo_mono (subset_union_left.trans h)) le_rfl)
    exact hmeas.stronglyMeasurable.aestronglyMeasurable
  have hcost (i) (hi : i ∈ J) : (∫ ν, X i ν ^ 2 ∂μ) ≤ B * A i := by
    have ho (b) (hb' : b ∈ K) (c) (hc : c ∈ K) (hne : c ≠ b) :
        (∫ ν, V i b ν * V i c ν ∂μ) = 0 := by
      rw [show (fun ν => V i b ν * V i c ν) = fun ν =>
        localTest (u i b) (q i b) ν * localTest (u i c) (q i c) ν from rfl,
        localTest_pair hμ (hST i hi) (hs i hi b hb') (hs i hi c hc) (hm i b) (hm i c),
        hort i hi b hb' c hc hne, exp_zero, sub_self, mul_zero]
    unfold X A
    rw [integral_sq_sum_orthogonal (fun b _ => hv i hi b) ho, mul_sum]
    refine sum_le_sum fun b hb' => ?_
    unfold V
    rw [localTest_second hμ (hST i hi) (hs i hi b hb') (hm i b), mul_comm]
    exact mul_le_mul_of_nonneg_right (hsize i hi b hb') (integral_nonneg fun _ => sq_nonneg _)
  have hsave (i) (hi : i ∈ J) : a * A i - (0 : ℝ) ≤ -(∫ ν, F ν * X i ν ∂μ) := by
    unfold X A
    rw [sub_zero, mul_sum, integral_mul_sum hF (fun b _ => hv i hi b), ← sum_neg_distrib]
    refine sum_le_sum fun b hb' => ?_
    exact localTest_gain hμ (hST i hi) (hs i hi b hb') ((hG i hi).inter (hd i hi b))
      hF hpos (hgain i hi b hb')
  have h := window_signal_bound (e := fun _ => 0) ha hB hw hF hx (fun i _ => regionInfo_le (S i))
    hz hadapt hcost hsave
  simpa only [sum_const_zero, mul_zero, add_zero] using h

/-- A bounded number of colors suffices when nearby groups overlap.
No combinatorial factor depending on the total number of labels occurs. -/
theorem gaussian_collision [Fintype ι] {κ : Type*} [Fintype κ] (color : ι → κ)
    (hμ : IsWhiteNoise id μ) (hF : MemLp F 2 μ) (hpos : ∀ ν, 0 ≤ F ν)
    (ha : 0 < a) (hB : 0 < B) (hw : 0 < w)
    (hG : ∀ i ∈ J, MeasurableSet (G i)) (hd : ∀ i ∈ J, ∀ b, MeasurableSet {ν | D i ν = b})
    (hST : ∀ i ∈ J, Disjoint (interior (S i)) (interior (T i)))
    (hwindows : ∀ i ∈ J, ∀ j ∈ J, i + w ≤ j → S i ∪ T i ⊆ S j)
    (u : ℕ → ι → 𝓓((⊤ : Opens E), ℝ))
    (hs : ∀ i ∈ J, ∀ b, tsupport ⇑(u i b) ⊆ T i)
    (hsize : ∀ i ∈ J, ∀ b, exp (∫ x, u i b x ^ 2) - 1 ≤ B)
    (hort : ∀ i ∈ J, ∀ b c, color b = color c → c ≠ b →
      Disjoint (tsupport ⇑(u i b)) (tsupport ⇑(u i c)))
    (hgain : ∀ i ∈ J, ∀ b, ∀ᵐ ν ∂μ, F (ν + noiseDisplacement (u i b)) ≤
      F ν - (G i ∩ {x | D i x = b}).indicator (fun _ => a) ν) :
    a ^ 2 * (∑ i ∈ J, collisionEnergy μ (regionInfo (S i)) (D i) (G i)) ≤
      Fintype.card κ * (w * B * variance F μ) := by
  classical
  let K := fun r => Finset.univ.filter (fun b => color b = r)
  let A := fun i b => ∫ ν, symbolMass μ (regionInfo (S i)) (D i) (G i) b ν ^ 2 ∂μ
  have hh (r) : a ^ 2 * (∑ i ∈ J, ∑ b ∈ K r, A i b) ≤ w * B * variance F μ := by
    refine gaussian_collision_family hμ hF hpos ha hB hw hG hd hST hwindows u (K r)
      (fun i hi b _ => hs i hi b) (fun i hi b _ => hsize i hi b) ?_
      (fun i hi b _ => hgain i hi b)
    intro i hi b hb c hc hne
    have hbc : color b = color c := (mem_filter.mp hb).2.trans (mem_filter.mp hc).2.symm
    have hdis := hort i hi b c hbc hne
    have h : (fun x => u i c x * u i b x) = fun _ => 0 := by
      funext x
      by_cases h₁ : u i b x = 0
      · rw [h₁, mul_zero]
      have h₂ : u i c x = 0 := by
        by_contra hn
        exact disjoint_left.mp hdis (subset_tsupport _ h₁) (subset_tsupport _ hn)
      rw [h₂, zero_mul]
    rw [h, integral_zero]
  have h := sum_le_sum (s := Finset.univ) fun r _ => hh r
  rw [← mul_sum, sum_comm, sum_const, card_univ, nsmul_eq_mul] at h
  have hx (i : ℕ) : (∑ r, ∑ b ∈ K r, A i b) =
      collisionEnergy μ (regionInfo (S i)) (D i) (G i) := sum_fiberwise Finset.univ color (A i)
  simpa only [hx] using h

end FPP3
