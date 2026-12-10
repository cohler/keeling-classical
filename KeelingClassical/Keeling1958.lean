import Keeling

set_option linter.style.header false

/-!
# Keeling (1958): the intercept is the δ of the added carbon

Source: C. D. Keeling, *The concentration and isotopic abundances of
atmospheric carbon dioxide in rural areas*, Geochimica et Cosmochimica
Acta 13 (1958) 322–334, https://doi.org/10.1016/0016-7037(58)90033-4

* Page 323, Eq. (1): `δC¹³ = I(C¹³) + M(1/μ_CO₂)`, a straight line in
  the reciprocal of the CO₂ concentration.
* Page 332: when the added CO₂ differs from the CO₂ already in the air by
  a constant amount, δ is proportional to the reciprocal of the molar
  concentration, and the δ of the added CO₂ "will be equal to the term,
  I(C¹³)".

Keeling's case is the case in which every unit of added carbon has the
same δ, call it `k`. In keeling-lean's Theorem 3
(`Keeling.keeling_mass_weighted_mean`) that is the input signature
`δ_I = k` at every concentration on the window.

This file proves:

* `massWeightedMean_const`: if `δ_I` is the constant `k`, its
  mass-weighted mean over the window is `k`.
* `keeling1958_line`: with `δ_I = k`, Theorem 3 gives exactly Keeling's
  Eq. (1), `δ(C) = I + M · (1/C)`, with intercept `I = k`, the δ of the
  added carbon, and slope `M = (δ(C₀) − k) · C₀`.

So Theorem 3 contains Keeling (1958) as its constant-signature case. When
`δ_I` varies, the same theorem gives the intercept as the mass-weighted
mean of `δ_I`; that step uses only the fundamental theorem of calculus
(Mathlib's `intervalIntegral.integral_eq_sub_of_hasDerivAt`). No new
postulate enters.
-/

namespace KeelingClassical

open Keeling

/-- A constant input signature `k` has mass-weighted mean `k` on any
window `C₀ ≠ C`. -/
theorem massWeightedMean_const (k C0 C : ℝ) (hne : C0 ≠ C) :
    massWeightedMean (fun _ => k) C0 C = k := by
  have hd : C - C0 ≠ 0 := sub_ne_zero.mpr hne.symm
  unfold massWeightedMean
  rw [intervalIntegral.integral_const, smul_eq_mul]
  fsr

/-- Keeling (1958), Eq. (1), as the constant-signature case of Theorem 3.
If every unit of carbon added between concentrations `C₀` and `C` has
δ value `k` (that is, `d(C δ)/dC = k`), then
`δ(C) = k + ((δ(C₀) − k) · C₀) · (1/C)`: a straight line in `1/C` whose
intercept is `k`, the δ of the added carbon. -/
theorem keeling1958_line {g δ : ℝ → ℝ} {k C0 C : ℝ}
    (hC0 : 0 < C0) (hC : 0 < C) (hne : C0 ≠ C)
    (hg : ∀ c, 0 < c → g c = c * δ c)
    (hderiv : ∀ c ∈ Set.uIcc C0 C, HasDerivAt g k c) :
    δ C = k + ((δ C0 - k) * C0) * (1 / C) := by
  have h := keeling_mass_weighted_mean (dI := fun _ => k) hC0 hC hne hg hderiv
    intervalIntegrable_const
  rw [massWeightedMean_const k C0 C hne] at h
  rw [h]
  ring

end KeelingClassical
