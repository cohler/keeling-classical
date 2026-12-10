import Mathlib

set_option linter.style.header false

/-!
# ¹²C and ¹³C: each isotope is conserved separately

Premise P1 of the paper (mass conservation per isotope) needs two facts.

**1. Chemistry neither creates nor destroys atoms.**

* Lavoisier (1789), *Traité élémentaire de chimie*, Chapter XIII; English
  translation by R. Kerr, *Elements of Chemistry* (Edinburgh, 1790),
  page 130: "We may lay it down as an incontestible axiom, that, in all the
  operations of art and nature, nothing is created; an equal quantity of
  matter exists both before and after the experiment".
* Dalton (1808), *A New System of Chemical Philosophy*, Part I,
  Chapter III, "On Chemical Synthesis" (page 212): "No new creation or
  destruction of matter is within the reach of chemical agency."

**2. Neither ¹²C nor ¹³C turns into anything else.**

* NUBASE2020: F. G. Kondev et al., Chinese Physics C 45 (2021) 030001,
  https://doi.org/10.1088/1674-1137/abddae. Table I gives the half-life of
  both ¹²C and ¹³C as "STABLE", defined on page 030001-17 as "stable
  nuclide or nuclide for which no finite half-life value was established".
* AME2020: W. J. Huang et al., Chinese Physics C 45 (2021) 030002, and
  M. Wang et al., Chinese Physics C 45 (2021) 030003. Measured mass
  excesses Δ (keV) from the AME2020 file `mass_1.mas20` (unrounded values):

  | Nuclide | Δ (keV)        |
  |---------|----------------|
  | n       | 8071.31806     |
  | ¹H      | 7288.971064    |
  | ⁴He     | 2424.91587     |
  | ⁸Be     | 4941.672       |
  | ⁹Be     | 11348.451      |
  | ¹¹B     | 8667.708       |
  | ¹²B     | 13369.398      |
  | ¹³B     | 16561.948      |
  | ¹¹C     | 10649.397      |
  | ¹²C     | 0 (exact: it defines the atomic mass unit) |
  | ¹³C     | 3125.00933     |
  | ¹²N     | 17338.068      |
  | ¹³N     | 5345.481       |

A decay can happen only if it releases energy: the energy released,
`Q = Δ(parent) − Σ Δ(products)`, must be positive (conservation of
energy). For atomic mass excesses, `Q` of beta-minus decay and of electron
capture is `Δ(parent) − Δ(daughter)`; positron emission releases 1022 keV
less than electron capture, so it is excluded whenever electron capture
is.

This file proves, from the measured values above, that every decay of
¹²C and ¹³C has `Q < 0`: beta-minus decay, electron capture, and emission
of a neutron, a proton, or an alpha particle, and for ¹²C the breakup into
three alpha particles. The channels closest to being open are
¹²C → 3 ⁴He (Q = −7274.75 keV) and ¹³C → ¹²C + n (Q = −4946.31 keV).
None can occur.

So no ¹²C or ¹³C atom is created or destroyed by any process in the
atmosphere: chemistry cannot (Lavoisier, Dalton) and decay cannot
(conservation of energy with the AME2020 masses). Each isotope is
conserved separately. That is Premise P1, with no new postulate.
-/

namespace KeelingClassical.CarbonStability

/-! ## AME2020 mass excesses, keV -/

def Δn : ℝ := 8071.31806
def ΔH1 : ℝ := 7288.971064
def ΔHe4 : ℝ := 2424.91587
def ΔBe8 : ℝ := 4941.672
def ΔBe9 : ℝ := 11348.451
def ΔB11 : ℝ := 8667.708
def ΔB12 : ℝ := 13369.398
def ΔB13 : ℝ := 16561.948
def ΔC11 : ℝ := 10649.397
def ΔC12 : ℝ := 0
def ΔC13 : ℝ := 3125.00933
def ΔN12 : ℝ := 17338.068
def ΔN13 : ℝ := 5345.481

/-! ## ¹²C -/

/-- ¹²C → ¹²N (beta-minus): Q = −17338.068 keV. -/
theorem C12_betaMinus_forbidden : ΔC12 - ΔN12 < 0 := by
  norm_num [ΔC12, ΔN12]

/-- ¹²C → ¹²B (electron capture): Q = −13369.398 keV. -/
theorem C12_electronCapture_forbidden : ΔC12 - ΔB12 < 0 := by
  norm_num [ΔC12, ΔB12]

/-- ¹²C → ¹¹C + n: Q = −18720.715 keV. -/
theorem C12_neutron_forbidden : ΔC12 - (ΔC11 + Δn) < 0 := by
  norm_num [ΔC12, ΔC11, Δn]

/-- ¹²C → ¹¹B + p: Q = −15956.679 keV. -/
theorem C12_proton_forbidden : ΔC12 - (ΔB11 + ΔH1) < 0 := by
  norm_num [ΔC12, ΔB11, ΔH1]

/-- ¹²C → ⁸Be + α: Q = −7366.588 keV. -/
theorem C12_alpha_forbidden : ΔC12 - (ΔBe8 + ΔHe4) < 0 := by
  norm_num [ΔC12, ΔBe8, ΔHe4]

/-- ¹²C → 3 α: Q = −7274.74761 keV. -/
theorem C12_threeAlpha_forbidden : ΔC12 - 3 * ΔHe4 < 0 := by
  norm_num [ΔC12, ΔHe4]

/-! ## ¹³C -/

/-- ¹³C → ¹³N (beta-minus): Q = −2220.47167 keV. -/
theorem C13_betaMinus_forbidden : ΔC13 - ΔN13 < 0 := by
  norm_num [ΔC13, ΔN13]

/-- ¹³C → ¹³B (electron capture): Q = −13436.93867 keV. -/
theorem C13_electronCapture_forbidden : ΔC13 - ΔB13 < 0 := by
  norm_num [ΔC13, ΔB13]

/-- ¹³C → ¹²C + n: Q = −4946.30873 keV. -/
theorem C13_neutron_forbidden : ΔC13 - (ΔC12 + Δn) < 0 := by
  norm_num [ΔC13, ΔC12, Δn]

/-- ¹³C → ¹²B + p: Q = −17533.359734 keV. -/
theorem C13_proton_forbidden : ΔC13 - (ΔB12 + ΔH1) < 0 := by
  norm_num [ΔC13, ΔB12, ΔH1]

/-- ¹³C → ⁹Be + α: Q = −10648.35754 keV. -/
theorem C13_alpha_forbidden : ΔC13 - (ΔBe9 + ΔHe4) < 0 := by
  norm_num [ΔC13, ΔBe9, ΔHe4]

/-- Every decay channel listed above is closed for both carbon isotopes. -/
theorem carbon_isotopes_stable :
    (ΔC12 - ΔN12 < 0 ∧ ΔC12 - ΔB12 < 0 ∧ ΔC12 - (ΔC11 + Δn) < 0 ∧
      ΔC12 - (ΔB11 + ΔH1) < 0 ∧ ΔC12 - (ΔBe8 + ΔHe4) < 0 ∧ ΔC12 - 3 * ΔHe4 < 0) ∧
    (ΔC13 - ΔN13 < 0 ∧ ΔC13 - ΔB13 < 0 ∧ ΔC13 - (ΔC12 + Δn) < 0 ∧
      ΔC13 - (ΔB12 + ΔH1) < 0 ∧ ΔC13 - (ΔBe9 + ΔHe4) < 0) :=
  ⟨⟨C12_betaMinus_forbidden, C12_electronCapture_forbidden, C12_neutron_forbidden,
      C12_proton_forbidden, C12_alpha_forbidden, C12_threeAlpha_forbidden⟩,
    ⟨C13_betaMinus_forbidden, C13_electronCapture_forbidden, C13_neutron_forbidden,
      C13_proton_forbidden, C13_alpha_forbidden⟩⟩

end KeelingClassical.CarbonStability
