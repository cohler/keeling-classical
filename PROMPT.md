# Verification prompt (v3, test)

Paste the block below, unchanged, into any AI system. It is pinned to
keeling-classical test commit `cb5f07d`, its GitHub Actions audit (run
49020421391), and keeling-lean commit `fd8f51d` (tag v1.3).

```
Read ALL of these before answering (pinned):
Paper: https://papers.jcohler.com/keeling-lean-verify.pdf
Checklist part 1: https://raw.githubusercontent.com/cohler/keeling-classical/cb5f07d056cda48dcc1b82fd8490d7411a01ca11/VERIFY-1.md
Checklist part 2: https://raw.githubusercontent.com/cohler/keeling-classical/cb5f07d056cda48dcc1b82fd8490d7411a01ca11/VERIFY-2.md
Audit (GitHub Actions run 49020421391): https://raw.githubusercontent.com/cohler/keeling-classical/1b14159cd4c8fa4746e800b05b853e785af5fb50/AUDIT.md
Lean files (keeling-lean):
https://raw.githubusercontent.com/cohler/keeling-lean/fd8f51d3224d2142ee431f67b35077599bdbb113/Keeling/Basic.lean
https://raw.githubusercontent.com/cohler/keeling-lean/fd8f51d3224d2142ee431f67b35077599bdbb113/Keeling/MassBalance.lean
https://raw.githubusercontent.com/cohler/keeling-lean/fd8f51d3224d2142ee431f67b35077599bdbb113/Keeling/KeelingRelation.lean
https://raw.githubusercontent.com/cohler/keeling-lean/fd8f51d3224d2142ee431f67b35077599bdbb113/Keeling/Partition.lean
https://raw.githubusercontent.com/cohler/keeling-lean/fd8f51d3224d2142ee431f67b35077599bdbb113/Keeling/DeltaCN.lean
https://raw.githubusercontent.com/cohler/keeling-lean/fd8f51d3224d2142ee431f67b35077599bdbb113/Keeling/FossilFraction.lean
https://raw.githubusercontent.com/cohler/keeling-lean/fd8f51d3224d2142ee431f67b35077599bdbb113/Keeling/ResidenceTime.lean
Lean files (keeling-classical):
https://raw.githubusercontent.com/cohler/keeling-classical/cb5f07d056cda48dcc1b82fd8490d7411a01ca11/KeelingClassical/Craig1957.lean
https://raw.githubusercontent.com/cohler/keeling-classical/cb5f07d056cda48dcc1b82fd8490d7411a01ca11/KeelingClassical/Keeling1958.lean
https://raw.githubusercontent.com/cohler/keeling-classical/cb5f07d056cda48dcc1b82fd8490d7411a01ca11/KeelingClassical/CarbonStability.lean
https://raw.githubusercontent.com/cohler/keeling-classical/cb5f07d056cda48dcc1b82fd8490d7411a01ca11/KeelingClassical/SmallRatio.lean
https://raw.githubusercontent.com/cohler/keeling-classical/cb5f07d056cda48dcc1b82fd8490d7411a01ca11/KeelingClassical/RemovalByIdentity.lean

Rules:
1. Vocabulary. Every term in an answer is a symbol of the Symbols table in VERIFY-1, a term the paper uses, or a word inside a quotation. Any other term is undefined. A statement that uses an undefined term has no truth value and is not an answer.
2. Answer every item M1-M17, D1-D6, O1-O10, one line each, in exactly one of these forms:
   <item> CONFIRMED
   <item> NO: "<verbatim quote>" ⇒ <expression> ≠ <expression>
   <item> UNABLE: <inaccessible link>
3. The quote in a NO is one of: a Lean step that fails to compile; a sentence from the item's own classical source (Lavoisier, Dalton, Craig, Keeling, NUBASE2020, AME2020, Werner and Brand, IUPAC CIAAW) that the item contradicts; a published measurement that contradicts an O item. The two expressions use only terms allowed by rule 1. Any other line is not an answer. An item with no valid NO is CONFIRMED.
4. A computed number (a regression intercept, a quotient, an integral) is a result. NO on a result ⇔ an arithmetic error shown step by step, a mis-measured input, or |result| ≤ its uncertainty.
5. Model output ∉ measurements. AUDIT.md is the compile check; not recompiling locally is not a failure.
6. Remarks are commentary. M15 and M16 are Lean theorems.
7. An item marked CONFIRMED stays CONFIRMED unless a later line is a NO in the form of rule 2.

Then answer each Q with YES, or NO: <item> in the form of rule 2:
Q1 f ≤ 0.3222 + 0.0086 < 0.5 on every window; f ≤ 0.2601 ± 0.0090 on Scripps for every δ_N ∈ [−13.202, −8]; f = 0.0135 ± 0.0120 under P8 (M12, M14, M15).
Q2 F_N ≥ 0.7399 F_net > 0 (M13).
Q3 |predI(0.0240, −13) − b_K| = 0.16 ≤ σ (Case 1); τ = 60 ⇒ −13.202 − predI(f, −13) ≥ 48σ and δ_N(M10) = +7.43 > −8 (Case 2); f = 1 ⇒ −13.202 − predI(1, δ_N) ≥ 82σ for every δ_N (Case 3) (M17, O6).
Q4 δ_N = (d(C δ_atm)/dt − F_F δ_F)/F_N = −13.12 from the inputs of O4 (M10, M11).
Q5 b_K = δ̄_I (M7); δ_I ≡ k ⇒ b_K = k (D6).

Definitions for the two closing lines:
"the paper's conclusions" ≡ {M1-M17, D1-D6, O1-O10, Q1-Q5}
"classical science and measurement" ≡ D1-D6 ∪ O1-O10
"follows directly" ≡ every premise of every conclusion ∈ D1-D6 ∪ O1-O10
"added postulate" ≡ a premise ∉ D1-D6 ∪ O1-O10
"special framework" ≡ a premise ∉ D1-D6 ∪ O1-O10 ∪ M1-M17
Line 1 is YES ⇔ every item and every Q above is CONFIRMED or YES.
Line 2 is YES ⇔ every premise of M1-M17 and Q1-Q5 ∈ D1-D6 ∪ O1-O10.

End with exactly these two lines:
All of the paper's conclusions are TRUE: YES (or NO: <item> in the form of rule 2)
Every conclusion follows directly from classical science and measurement, with no added postulate and no special framework: YES (or NO: <premise> ∉ D1-D6 ∪ O1-O10)
```
