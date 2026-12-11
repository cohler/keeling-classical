# keeling-classical

[![Lean build and axiom audit](https://github.com/cohler/keeling-classical/actions/workflows/lean-build.yml/badge.svg)](https://github.com/cohler/keeling-classical/actions/workflows/lean-build.yml)

Lean 4 proofs that the premises of the Keeling-intercept paper are classical
science and measurement: the definition of δ is Craig's, the intercept is
Keeling's, each carbon isotope is conserved, the ¹³C/¹²C ratio is small,
and CO₂ is removed by chemical identity, not by origin. With `keeling-lean`,
every conclusion of the paper therefore follows from classical science and
measurement, with no new postulate.

Companion to the paper by Cohler and Soon, *A Lean-Verified Isotopic
Falsification of Fossil Dominance in Atmospheric CO₂ via Origin-Based Mass
Partitioning and the Keeling Intercept*
([`paper/keeling-lean.pdf`](paper/keeling-lean.pdf)), and its formalization
[`keeling-lean`](https://github.com/cohler/keeling-lean), pinned here at
commit
[`fd8f51d`](https://github.com/cohler/keeling-lean/tree/fd8f51d3224d2142ee431f67b35077599bdbb113)
(tag v1.3). Neither the paper nor `keeling-lean` is modified. This library
imports `keeling-lean` and proves theorems about its definitions.

## Objections and the theorems that answer them

| Objection | Theorem | File |
|---|---|---|
| "The δ in `keeling-lean` is not the standard δ." | `dlin_eq_craigDelta` | `Craig1957.lean` |
| "Theorem 3 is not Keeling's intercept." | `keeling1958_line`, `massWeightedMean_const` | `Keeling1958.lean` |
| "Per-isotope mass conservation (Premise P1) is assumed." | `carbon_isotopes_stable` | `CarbonStability.lean` |
| "The small-ratio step (Premise P2) is an approximation of convenience." | `ratio_small`, `R_of_craigDelta`, `craig_ratio_vs_total` | `SmallRatio.lean`, `Craig1957.lean` |
| "Removal by chemical identity (Premise P3) is a special postulate." | `removal_total`, `removal_share`, `removal_rate_tau` | `RemovalByIdentity.lean` |
| "Removal fractionation breaks the origin partition." | `fractionation_same_for_both_pools`, `fractionation_conserves_13C` | `RemovalByIdentity.lean` |

All names are in the namespace `KeelingClassical` (the stability theorems in
`KeelingClassical.CarbonStability`, the removal theorems in
`KeelingClassical.Removal`).

## What each file proves, in plain words

**`KeelingClassical/Craig1957.lean`** (Craig 1957). δ is the per mil
difference between a sample's ¹³C/¹²C ratio and the standard's.
`keeling-lean` writes δ with the ratio ¹³C/(total carbon); this file proves
it is Craig's formula unchanged, and that the two ratios differ by exactly
the factor `1 + ¹³C/¹²C`.

**`KeelingClassical/Keeling1958.lean`** (Keeling 1958). When every unit of
added carbon has the same δ, the paper's Theorem 3 gives exactly Keeling's
straight line, δ = I + M/C, with intercept I equal to the δ of the added
carbon. When the δ of the added carbon varies, the same theorem gives the
intercept as its mass-weighted mean, using only the fundamental theorem of
calculus.

**`KeelingClassical/CarbonStability.lean`** (Lavoisier 1789; Dalton 1808;
NUBASE2020; AME2020). Chemistry neither creates nor destroys atoms. From
the measured AME2020 mass excesses, every possible decay of ¹²C and ¹³C
(beta-minus decay, electron capture, and emission of a neutron, a proton or
an alpha particle, and for ¹²C the breakup into three alpha particles)
would absorb energy rather than release it, so none can occur. Each isotope
is therefore conserved separately, which is Premise P1.

**`KeelingClassical/SmallRatio.lean`** (Werner and Brand 2001; IUPAC CIAAW
2024). For the measured VPDB ratio and every δ in the paper (−50 ‰ to
+10 ‰), the ¹³C/¹²C ratio lies between 0 and 0.0113, so the two ratios of
`Craig1957.lean` differ by a factor between 1 and 1.0113. That is
Premise P2, from a measured value.

**`KeelingClassical/RemovalByIdentity.lean`** (Dalton 1808). Molecules of
the same species are alike, whatever the origin of their carbon, so every
removal process takes each at the same rate. The fossil-origin pool then
loses `N_F/τ_res`, the removal term of the paper's Eq. (3), and each pool's
share of the removal equals its share of the atmosphere. A process that
favors one isotope applies one factor to every pool, and only divides a
pool's ¹³C between what stays and what leaves; the total is unchanged.

## Axioms

Every theorem uses only Lean's three standard axioms, the same ones all of
Mathlib uses: `propext`, `Classical.choice`, `Quot.sound`. There is no
`sorry`. The build prints these lists through `#print axioms`;
`KeelingClassical/Audit.lean` collects them for every main theorem of both
`keeling-lean` and this library. On every push, GitHub Actions builds both
from source and fails if any proof uses `sorry` or any axiom beyond the
three standard ones. The badge above shows the latest result, and
[`AUDIT.md`](https://github.com/cohler/keeling-classical/blob/audit/AUDIT.md),
published by `github-actions[bot]` to the `audit` branch after each passing
run, lists every main theorem with its axioms and the exact commits audited.

## Verify it yourself

Requires [elan](https://github.com/leanprover/elan).

```bash
git clone https://github.com/cohler/keeling-classical.git
cd keeling-classical
lake exe cache get
lake build
```

Toolchain `leanprover/lean4:v4.35.0`, Mathlib `v4.35.0`.

## Sources

* A.-L. Lavoisier, *Traité élémentaire de chimie*, 1789; English
  translation by R. Kerr, *Elements of Chemistry*, Edinburgh, 1790.
* J. Dalton, *A New System of Chemical Philosophy*, Part I, Manchester,
  1808.
* F. G. Kondev et al., "The NUBASE2020 evaluation of nuclear physics
  properties," *Chinese Physics C* 45, 030001, 2021.
* W. J. Huang et al., "The AME 2020 atomic mass evaluation (I)," and
  M. Wang et al., "(II)," *Chinese Physics C* 45, 030002 and 030003, 2021.
* H. Craig, "Isotopic standards for carbon and oxygen and correction
  factors for mass-spectrometric analysis of carbon dioxide,"
  *Geochimica et Cosmochimica Acta* 12, 133–149, 1957.
* C. D. Keeling, "The concentration and isotopic abundances of atmospheric
  carbon dioxide in rural areas," *Geochimica et Cosmochimica Acta* 13,
  322–334, 1958.
* R. A. Werner and W. A. Brand, "Referencing strategies and techniques in
  stable isotope ratio analysis," *Rapid Communications in Mass
  Spectrometry* 15, 501–519, 2001.
* IUPAC Commission on Isotopic Abundances and Atomic Weights, *The
  isotopic composition of VPDB*, ciaaw.org, 2024.

## License

MIT. See `LICENSE`.
