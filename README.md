# keeling-classical

[![Lean build and axiom audit](https://github.com/cohler/keeling-classical/actions/workflows/lean-build.yml/badge.svg)](https://github.com/cohler/keeling-classical/actions/workflows/lean-build.yml)

Lean 4 companion to [keeling-lean](https://github.com/cohler/keeling-lean).

Every conclusion of the paper by Cohler and Soon, *A Lean-Verified Isotopic
Falsification of Fossil Dominance in Atmospheric CO₂ via Origin-Based Mass
Partitioning and the Keeling Intercept* ([`paper/keeling-lean.pdf`](paper/keeling-lean.pdf)),
follows from classical science and measurement, with no new postulate:

* Lavoisier (1789): mass is neither created nor destroyed.
* Dalton (1808): chemistry neither creates nor destroys atoms, and the
  particles of a homogeneous body are perfectly alike.
* NUBASE2020 and AME2020: ¹²C and ¹³C are stable nuclei.
* Craig (1957): the definition of δ.
* Werner and Brand (2001) and IUPAC CIAAW (2024): the ¹³C/¹²C ratio of the
  VPDB standard.
* Keeling (1958): the intercept of δ against 1/concentration.

The paper and the `keeling-lean` repository are unchanged. This library
imports `keeling-lean`, pinned to commit
[`fd8f51d`](https://github.com/cohler/keeling-lean/tree/fd8f51d3224d2142ee431f67b35077599bdbb113)
(tag v1.3).

Work in progress.

The badge above shows the latest build result.
[`AUDIT.md`](https://github.com/cohler/keeling-classical/blob/audit/AUDIT.md),
published by `github-actions[bot]` to the `audit` branch after each passing
run, lists every theorem with its axioms and the exact commits audited.

## License

MIT. See [LICENSE](LICENSE).
