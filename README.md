# keeling-classical

Lean 4 companion to [keeling-lean](https://github.com/cohler/keeling-lean).

Every conclusion of the paper by Cohler and Soon, *A Lean-Verified Isotopic
Falsification of Fossil Dominance in Atmospheric CO₂ via Origin-Based Mass
Partitioning and the Keeling Intercept* ([`paper/keeling-lean.pdf`](paper/keeling-lean.pdf)),
follows from classical science and measurement, with no new postulate:

* Lavoisier (1789): mass is neither created nor destroyed.
* Dalton (1808): chemistry neither creates nor destroys atoms.
* NUBASE2020 and AME2020: ¹²C and ¹³C are stable nuclei.
* Craig (1957): the definition of δ.
* Keeling (1958): the intercept of δ against 1/concentration.

The paper and the `keeling-lean` repository are unchanged. This library
imports `keeling-lean`, pinned to commit
[`fd8f51d`](https://github.com/cohler/keeling-lean/tree/fd8f51d3224d2142ee431f67b35077599bdbb113)
(tag v1.3).

Work in progress.

## License

MIT. See [LICENSE](LICENSE).
