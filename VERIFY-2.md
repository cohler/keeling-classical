# Verification checklist: Keeling intercept paper (part 2 of 2)

This is the second half of the checklist. `VERIFY-1.md` holds the header,
the three kinds of item, Part 1 (M1-M8) and Part 2 (D1-D6). Items cited
across the two files are the items defined there. All Lean names below are
in namespace `Keeling` (keeling-lean commit `fd8f51d`), in
`Keeling/Partition.lean`, `Keeling/DeltaCN.lean`,
`Keeling/FossilFraction.lean` and `Keeling/ResidenceTime.lean`.
Reference numbers [n] are the paper's reference list.

## Part 3. The fossil fraction (MATH, keeling-lean)

**M9. Eq. (17): `f` increases with `δ_N`.** `fFrac δ_I δ_F δ_N =
(δ_I − δ_N)/(δ_F − δ_N)`; when `δ_F < δ_I`, it is strictly increasing in
`δ_N`. An upper bound on `δ_N` is therefore an upper bound on `f`.
`fFrac`, `f_monotone_in_dCN`

**M10. Lemma 5: `δ_N` from measured quantities.** From
`d(C δ_atm)/dt = F_F δ_F + F_N δ_N` and `F_N ≠ 0`,
`δ_N = (d(C δ_atm)/dt − F_F δ_F)/F_N`. `dCN_direct`. The gross
non-fossil-fuel fluxes do not enter; removal fractionation cancels in each
origin pool's net (D5).

**M11. Proposition 6: `δ_N = −13.12 ‰` at 2025 values.** Inputs O4:
`907 × (−0.0300) + (−8.700) × 5.700 = −76.80`; `F_F = 10.400 − 10.263 =
0.137`; `F_N = 5.700 − 0.137 = 5.563`; `δ_N = (−76.80 − 0.137 × (−28.0))/
5.563`, strictly between −13.12 and −13.11. The 2025 input signature
`−76.80/5.700 = −13.47 ‰` agrees with the CSIRO modern intercept (O3) to
0.03 ‰. `dCN_present_inputs`, `dCN_present_value`, `dCI_present_vs_csiro`

**M12. Theorem 7: the fossil-fraction bound.** For every `δ_N` with
`b_K ≤ δ_N ≤ −8 ‰` (O8, M16; on Scripps the paper's admissible range
`−13.202 ‰ ≤ δ_N ≤ −8 ‰`, Figure 1): (a) Scripps window (O1), `f ≤ 0.2601`, and `|b_K + 13.202| ≤ 0.180`
gives `|f − 0.2601| ≤ 0.0090`; (b) every window with `b_K ≥ −14.444 ‰`
(O2), `f ≤ 0.3222 ± 0.0086`. In every case `f < 0.5`.
`f_bound_from_dCN_bound`, `f_P7_closed`, `f_scripps_P7`, `f_bound_scripps`,
`f_scripps_P7_sigma`, `f_window_P7_max`, `f_bound_windows`,
`f_window_P7_sigma`

**M13. Corollary 8: the non-fossil-fuel net flux is positive.**
`f ≤ 0.2601` and `F_net > 0` give `F_N = (1 − f) F_net ≥ 0.7399 F_net > 0`.
`FN_positive_corollary`. The sign of `F_N` is derived, not an input.
`F_N ≡ dN_N/dt` (Definition 1). The process sum
`ΣF_other = F_net − E_fossil ≈ −4.7 GtC/yr` is a different quantity, the
process-based reading the paper does not use (paper Section 2.4).

**M14. Theorem 9: `f` under Premise P8.** With `δ_N = −13 ‰` (O9) and
`δ_F = −28 ‰`, `f = (−13 − b_K)/15` and `σ_f = σ_b/15`. Scripps:
`f = 0.202/15 = 0.0135`, `|f − 0.202/15| ≤ 0.0120`. Every window with
`b_K ≥ −14.444 ‰`: `f ≤ 0.0963 ± 0.0115`. Every long window
(`b_K ≥ −13.739 ‰`): `f ≤ 0.05`. `f_under_constancy`,
`f_under_constancy_affine`, `f_scripps_P8`, `f_scripps_P8_sigma`,
`f_P8_max`, `f_P8_max_sigma`, `f_P8_long_windows`

**M15. Remark 2: `f` over the measured range of `δ_N`.** For every
`δ_N` from −13.063 ‰ (the long-window floor, from `f ≥ 0`, M6 and M16) to
−12.62 ‰ (the heaviest value of Proposition 6, −13.12 ± 0.5 ‰), the
Scripps intercept gives `0.0093 ≤ f ≤ 0.0379`. `f_worst_case_range`

**M16. Remark 3: the 1998-2025 sub-window.** `b_K = −12.789 ‰` (O10)
gives `f = −0.211/15 ≤ −0.014 < 0` under P8; since `b_K ≤ δ_N` whenever
`f ≥ 0` and `δ_F ≤ δ_N`, that window requires `δ_N ≥ −12.789 ‰`.
`f_post_break_negative`, `intercept_le_dCN`

**M17. Section 8: the intercept selects the removal timescale.** Case 1,
`τ_res = 3.8 yr` (O6): `N_F/τ_res = 39/3.8 = 10.263`,
`f = 0.137/5.700 = 0.0240`, with no isotopic input; with `δ_N = −13 ‰` (P8, O9; no `τ` enters) it
predicts `δ_I = −13.36 ‰`, within 0.16 ‰ of the Scripps intercept and
inside its precision 0.180 ‰. Case 2, `τ` = 50-60 yr (model values, not
the measured `τ_res` of O6): at `τ` = 60 yr, Eq. (21) for a linear ramp
gives `N_F ≈ 422 GtC` and `f ≈ 0.59`; with the same `δ_N = −13 ‰` the
predicted `δ_I ≈ −21.9 ‰` is more than 8.6 ‰ below the measured
−13.202 ‰, 48 times the intercept precision, and the 50-60 yr claims are
falsified (paper Section 8.2). Case 3: `f = 1` (the attribution the Bern
impulse response function parameterizes) predicts −28 ‰, 14.798 ‰ below,
82 times the precision. `long_tau_inconsistent` proves both, for every
`f ≥ 0.59` and for `f = 1`. `tau_res_f_numeric`,
`tau_res_consistent`, `long_tau_inconsistent`, `linear_ramp_inventory`.
The Bern function and the 50-60 yr values are model parameterizations and
claims, not measurements of `τ_res`; the measured intercept contradicts
both. Lemma 5 is an identity: solving it for `δ_N` at an assumed `f`
reproduces the measured `δ_I` for every `f` and tests nothing.

## Part 4. Observations (OBSERVATION)

**O1. Scripps four-site intercept.** `δ_I = −13.202 ± 0.180 ‰`, mean of
Point Barrow −13.200 ± 0.078, La Jolla −13.343 ± 0.100, Mauna Loa
−13.283 ± 0.067, South Pole −12.983 ± 0.057 (windows within 1977-2022,
`r²` 0.991-0.994); ±0.180 is the half-range across sites. Data: Keeling
et al. (2001) [22], calibration Lueker et al. (2020) [32]; replication in
Cohler and Soon (2026g) [11]; same result in Koutsoyiannis (2024a) [26],
Figure 10.

**O2. Every window intercept lies between −12.789 ‰ and −14.444 ‰.**
Data: Law Dome ice and firn and Cape Grim Air Archive, Francey et al.
(1999) [15]; Cape Grim CGO5011, Krummel et al. (2026) [29]; Cape Grim CO₂
[20]; Köhler et al. (2006) [24]; analysis in [11]. The paper's Tables 1
and 2, copied from the paper:

Table 1. Keeling intercepts (OLS; 1σ where reported; n.r. = not reported).

| Source and data | Window | N | b_K (‰) | r² |
|---|---|---|---|---|
| Koutsoyiannis (2024a) [26] Fig. 10, SIO four-site summary | 1977–2022 | n.r. | −13.2 ± 0.2 | n.r. |
| SIO replication, four-site mean | 1978–2022 | 169 | −13.202 ± 0.180 | 0.991–0.994 |
| Köhler et al. (2006) [24], Law Dome ice and firn | 1006–1993 | n.r. | −13.1 | 0.96 |
| Replication on Francey et al. (1999) [15] Tables 2–3 | 1006–1993 | 72 | −13.063 ± 0.154 | 0.959 |
| Same, with CGAA flasks to 1996 | 1006–1996 | 90 | −13.226 ± 0.103 | 0.976 |
| Koutsoyiannis (2024a) [26] Fig. 14, Böhm et al. (2002) [2] atmospheric series | 1520–1997 | n.r. | −13.3 | n.r. |
| Full CSIRO record | 1006–2025 | 101 | −13.445 ± 0.071 | 0.9873 |
| CSIRO, from 1750 | 1750–2025 | 89 | −13.591 ± 0.075 | 0.9876 |
| CSIRO, from 1850 | 1850–2025 | 83 | −13.739 ± 0.071 | 0.9898 |
| CSIRO modern | 1971–2025 | 47 | −13.444 ± 0.066 | 0.9934 |
| Cape Grim | 1978–2025 | 43 | −13.310 ± 0.068 | 0.9930 |
| Cape Grim, pre-break | 1978–1998 | 16 | −14.444 ± 0.172 | 0.9910 |
| Cape Grim, post-break | 1998–2025 | 28 | −12.789 ± 0.049 | 0.9969 |

Table 2. Upper bounds on `f` by window, `δ_F = −28 ‰`. `f_P7`: `δ_N = −8 ‰`,
`σ_f = σ_b/20`. `f_P8`: `δ_N = −13 ‰`, `σ_f = σ_b/15`.

| Window | Span | b_K (‰) | f_P7 | f_P8 |
|---|---|---|---|---|
| SIO four-site summary | 1977–2022 | −13.2 ± 0.2 | 0.260 ± 0.010 | 0.013 ± 0.013 |
| Law Dome replication | 1006–1993 | −13.063 ± 0.154 | 0.253 ± 0.008 | 0.004 ± 0.010 |
| Law Dome with CGAA | 1006–1996 | −13.226 ± 0.103 | 0.261 ± 0.005 | 0.015 ± 0.007 |
| Full CSIRO record | 1006–2025 | −13.445 ± 0.071 | 0.272 ± 0.004 | 0.030 ± 0.005 |
| CSIRO, from 1750 | 1750–2025 | −13.591 ± 0.075 | 0.280 ± 0.004 | 0.039 ± 0.005 |
| CSIRO, from 1850 | 1850–2025 | −13.739 ± 0.071 | 0.287 ± 0.004 | 0.049 ± 0.005 |
| CSIRO modern | 1971–2025 | −13.444 ± 0.066 | 0.272 ± 0.003 | 0.030 ± 0.004 |
| Cape Grim | 1978–2025 | −13.310 ± 0.068 | 0.266 ± 0.003 | 0.021 ± 0.005 |
| Cape Grim, pre-break | 1978–1998 | −14.444 ± 0.172 | 0.322 ± 0.009 | 0.096 ± 0.011 |
| Cape Grim, post-break | 1998–2025 | −12.789 ± 0.049 | 0.239 ± 0.002 | −0.014 ± 0.003 |
| SIO replication mean | 1978–2022 | −13.202 ± 0.180 | 0.260 ± 0.009 | 0.013 ± 0.012 |

**O3. CSIRO modern intercept, 1971-2025.** `b_K = −13.444 ± 0.066 ‰`
(N = 47, `r²` = 0.9934). [11, 15, 20, 29]

**O4. 2025 values.** `C = 907 GtC` and `dC/dt = 5.700 GtC/yr` [30];
`δ_atm = −8.700 ‰` and `dδ_atm/dt = −0.0300 ± 0.003 ‰/yr` [29, 11];
`E_fossil = 10.400 GtC/yr` [16]. `N_F = 39 GtC` is a computed result: the
convolution of the [16] emission series with the residence-time kernel
(paper Eq. 21).

**O5. Fossil-fuel signature `δ_F ≈ −28 ‰`** for the present fuel mix
(Andres et al. 2000 [1]; paper Section 2.5). The results do not depend on
it being exact: from −32 to −24 ‰, Scripps gives `f` from 0.22 to 0.33,
and `f > 0.5` would need a signature heavier than −18.4 ‰ (paper
Section 4.4).

**O6. Premise P4, `τ_res ≈ 3.8 yr`.** `3.80 ± 0.12 yr` by Refined
Reservoir Routing on Mauna Loa and Barrow (Koutsoyiannis 2024b [27]);
reservoir mass divided by gross outflux, `3.83 yr` for IPCC AR6 Figure 5.12
[3] and `3.70 ± 0.21 yr` over AR3-AR6 [8]. The bomb-¹⁴C relaxation time
(18.383 yr) is a different quantity and is not used for `τ_res`. The
3.83 yr is the paper's computation from the gross fluxes of AR6 Figure
5.12. For added CO₂ the IPCC applies the Bern impulse response function,
which gives `N_F(2025) ≈ 292 GtC` on the same emission series (paper
Section 8).

**O7. Premise P5.** `F_net > 0` on every window: Mauna Loa since 1958
[30], Law Dome industrial era [15]. `dδ_atm/dt < 0` over the industrial era
[15, 23, 11]. `E_fossil` rose from below 0.01 GtC/yr (1850) to 10.4 GtC/yr
(2025) [16], with brief dips in 2009 and 2020.

**O8. Premise P7, source signatures.** Ocean outgassing ≈ −8 ‰
(surface-ocean DIC +1.5 ‰ [28, 35] with gas-DIC fractionation ≈ −9 ‰
[34, 38]); plant and soil respiration ≈ −25 ‰ [25]; C3 biomass burning
≈ −27 ‰; volcanic ≈ −5 ‰ [13]; carbonate weathering ≈ 0 ‰. Ocean
outgassing is the heaviest major source, so `δ_N ≤ −8 ‰`. Lemma 5 and
Proposition 6 (M10, M11) give `δ_N = −13.12 ‰` directly. The objection
that `δ_N` is a small difference of large gross fluxes and so can take any
value is answered in the paper (Premise P3; Premise P7, "Why δ¹³C_N is
not an arbitrary ratio of small differences of large gross fluxes";
Section 9.1): removal fractionation enriches each origin pool and depletes
its outflow by the same amount, and the two cancel in the net. The
measured `δ_N = −13.12 ± 0.5 ‰` (M11) satisfies `δ_N ≤ −8 ‰`; the
source-signature bound is the weaker consequence.

**O9. Premise P8, `δ_N ≈ −13 ‰`.** Long-window intercepts from −13.063
to −13.739 ‰ for every window starting between 1006 and 1850 [11, 15, 24];
the Caribbean sclerosponge record of Böhm et al. (2002) [2] varies by about
±0.07 ‰ before 1850 and tracks the Law Dome trajectory. Used in M14 (paper
Section 7) and in the Case 1 check of M17 (paper Section 8.2).

**O10. The 1998 break.** 1978-1998: `b_K = −14.444 ± 0.172 ‰`
(`r²` = 0.9910); 1998-2025: `b_K = −12.789 ± 0.049 ‰` (`r²` = 0.9969); a
shift of +1.655 ‰, `t_HAC` = 14.51, `p < 10⁻⁴` [11, 20, 29]. The shift is
toward −8 ‰, not toward −28 ‰.

## Conclusion

**What the paper proves.** `f`, the fossil-origin fraction of the net
atmospheric CO₂ addition (M5), is at most 0.2601 ± 0.0090 on Scripps for
every `δ_N` from −13.202 to −8 ‰ (M12); 0.0135 ± 0.0120 under P8 (M14); between 0.0093
and 0.0379 over the measured `δ_N` (M15); and 0.024 from `τ_res` with no
isotopic input (M17). `F_N > 0` (M13). Fossil dominance as claimed means
`f ≈ 1` (paper Section 4.4: IPCC, NASA, NOAA, Engelbeen et al. 2024 [14]).
The claim under test, Engelbeen, Hannon and Burton (2024), p. 4: "nearly all the increase in
atmospheric CO2 is from human emissions, most of which are from fossil fuel
use"; p. 7: "The carbon mass balance is what definitely proves that humans
are the main cause of the increase of CO2 in the atmosphere." `f` is below
0.8 and below 0.5 on every window.

**Source means origin.** The rise `ΔC = ∫F_net dt` is carbon atoms (D2,
D3), and its fossil share is `f`. `F_net(E_fossil = 0)` is not measurable,
so it lies outside classical science and measurement.
`F_net = E_fossil + ΣF_other` is an identity, with likelihood ratio 1
between any causal claim and its opposite (paper Sections 2.4, 9.2).

**What it rests on.** Conservation of each isotope (D3: Lavoisier, Dalton,
NUBASE2020, AME2020), Craig's δ (D1), the small measured ratio (D4),
removal by chemical identity (D5: Dalton), the Keeling relation (D6:
Keeling 1958, with the fundamental theorem of calculus), the origin pools
as sets of atoms (D2), the measured values O1-O10, and proved mathematics
(M1-M17). No other premise and no model enters.

## Provenance of every premise

| Premise | Kind | Source | Item |
|---|---|---|---|
| δ definition | Classical | Craig 1957; Keeling 1958; Werner and Brand 2001 | D1 |
| Origin pools | Classical | Lavoisier 1789; Dalton 1808 | D2, M5 |
| P1 each isotope conserved | Classical | Lavoisier 1789; Dalton 1808; NUBASE2020; AME2020 | D3 |
| P2 small ratio | Measured | Werner and Brand 2001; IUPAC CIAAW 2024 | D4 |
| P3 removal by identity | Classical | Dalton 1808 | D5 |
| P4 `τ_res ≈ 3.8 yr` | Measured | [27], [3], [8] | O6 |
| P5 trends, monotone emissions | Measured | [30], [15], [16], [23] | O7, M6 |
| P6 Keeling intercept | Classical and proved | Keeling 1958; [26] Eq. 7 | D6, M7 |
| P7 `δ_N ≤ −8 ‰` | Measured | [13, 25, 28, 34, 35, 38] | O8 |
| P8 `δ_N ≈ −13 ‰` | Measured | [11, 15, 24], [2] | O9 |
| Intercepts | Measured | [11, 15, 20, 22, 24, 26, 29, 32] | O1-O3, O10 |
| 2025 values, `δ_F` | Measured | [16, 29, 30], [1] | O4, O5 |
