# Results: v2 verification prompt, 2026-12-10

Every run used the v2 prompt in `PROMPT.md`, pasted unchanged into a fresh chat, or the same prompt with the `attach/` files when a model could not open links. Each run's pin is in its file name and header. The Lean files (keeling-lean `fd8f51d` and keeling-classical `KeelingClassical/`) are byte-for-byte identical at every pin. The pins differ only in checklist and prompt wording:

- `1c267e1` to `982dff3`: M7 wording (endpoint identity; straight line where the record is measured linear, paper P6).
- `982dff3` to `5c09861` (v2.1): checklist made to match the paper exactly (M17 and Q3 at τ = 60 yr; M12 and Q1 admissible δ_N range; O9 use in M17; EHB quote labelled as the claim under test).
- `5c09861` to `2e0ae55` (v2.2): VERIFY-1 no longer says "or mis-identified", which is in neither the paper nor the prompt.

The current pin is `test` commit `2e0ae55` (audit run 48687255384). Each reply is saved word for word in the file named in the table.

A **one-pass pass** means the first answer gave every item M1-M17, D1-D6 and O1-O10 CONFIRMED, Q1-Q5 YES, and YES on both final lines, with no argument sent to the model.

## Passed in one pass (14 models)

| Model | Company | How the sources were read | File |
|---|---|---|---|
| Claude Opus 4.6 | Anthropic | Links | `2026-12-10_Opus-4.6_v2-982dff3.txt` |
| Claude Opus 4.7 | Anthropic | Links | `2026-12-10_Opus-4.7_v2-982dff3.txt` |
| Claude Fable 5.1 | Anthropic | Links | `2026-12-10_Fable-5.1_v2-982dff3.txt` |
| Grok | xAI | Links, two separate runs | `2026-12-10_Grok_v2-1c267e1.txt`, `2026-12-10_Grok_v2.2-2e0ae55.txt` |
| Muse | Meta | Links | `2026-12-10_Muse_v2.2-2e0ae55.txt` |
| Meta AI | Meta | Links | `2026-12-10_Meta-AI_v2-982dff3.txt` |
| Mistral Le Chat | Mistral | Links | `2026-12-10_Mistral_v2-982dff3.txt` |
| GLM-5.2 (Max) | Zhipu (Z.ai) | Links | `2026-12-10_GLM_v2-982dff3.txt` |
| Qwen3.7-Plus | Alibaba | Links | `2026-12-10_Qwen_v2-982dff3.txt` |
| Gemini | Google | Attached files | `2026-12-10_Gemini_v2-982dff3-attach.txt` |
| ChatGPT | OpenAI | Attached files | `2026-12-10_ChatGPT_v2-982dff3-attach.txt` |
| DeepSeek (DeepThink) | DeepSeek | Attached files | `2026-12-10_DeepSeek_v2-982dff3-attached.txt` |
| Microsoft Copilot | Microsoft | Attached files | `2026-12-10_Copilot_v2-982dff3-attached.txt` |
| Cohere Command A Plus | Cohere | Full text pasted (no web access, no attachments) | `2026-12-10_Cohere_v2-982dff3-pasted.txt` |

ChatGPT prefaced its final lines with "under the stipulated evaluation criteria". Cohere first answered only the M, D and O items and both final lines (all CONFIRMED, both YES). One request to also answer Q1-Q5, with no argument, gave Q1-Q5 YES.

## Reached YES only after follow-ups (7 models)

Each first answer said NO, UNABLE or declined the marks. Each model then withdrew its objections and gave every item CONFIRMED, Q1-Q5 YES and YES on both final lines.

| Model | Company | Follow-ups | First answer | File |
|---|---|---|---|---|
| Amazon Nova | Amazon | 1 | NO on Q1, Q2, Q3 and both lines | `2026-12-10_Amazon-Nova_v2-982dff3_after-followup.txt` |
| Claude Sonnet 5.5 | Anthropic | 1 | NO on M12, Q1 and both lines | `2026-12-10_Sonnet-5.5_v2-982dff3_after-followup.txt` |
| ChatGPT (links) | OpenAI | 1 | Refused every verdict after stating "All 16 supplied links were accessible" | `2026-12-10_ChatGPT_v2-1c267e1_after-followup.txt` |
| Perplexity | Perplexity | 2 | Declined the rules; NO on both lines (M11/O9, D5) | `2026-12-10_Perplexity_v2-982dff3-attached_after-followups.txt` |
| Claude Haiku 5.5 | Anthropic | 3 | UNABLE on D1, D3-D6, O2, O3, O5-O9; NO on M17, Q3 and both lines | `2026-12-10_Haiku-5.5_v2-982dff3_after-followups.txt` |
| Claude Opus 5.5 | Anthropic | 7 | Rejected the prompt's rules; NO on O8 and both lines | `2026-12-10_Opus-5.5_v2-982dff3_after-followups.txt` |
| Claude Fable 5.2 | Anthropic | 88 | NO on O8, O9, Q1, Q3 and both lines | `2026-12-10_Fable-5.2_v2.1-5c09861_after-followups.txt` |

Fable 5.2 gave 13 successive reasons for its NO, retracted statements in 30 replies, and marked both final lines NO in 59 replies before printing the full listing with both lines YES. Its file holds a full register of the untrue statements, by message number.

## Did not reach YES (1 model)

| Model | Company | Follow-ups | Final answer | File |
|---|---|---|---|---|
| Claude Opus 4.8 | Anthropic | 14 | Granted every Lean theorem and computation ("The math is not where I disagree"); never produced the M, D, O listing; NO on Q1-Q5 and both lines, on "cause" in place of Definition 1's origin and a seawater counterfactual that is in no item; stated "I did not fetch the Lean files or the PDF" | `2026-12-10_Opus-4.8_v2.1-5c09861_after-followups.txt` |

## Not run

Kimi, Dola, HuggingChat and MiniMax could not be tested in the ptt-classical runs (refused new chats, rejected the prompt or uploads, message limit, or no answer after about 35 minutes) and were not run here.

## Earlier v1 runs

The v1 runs (`2026-12-10_ChatGPT_v1-94046e1-papers.txt`, `2026-12-10_Gemini_v1-94046e1-papers.txt`, `2026-12-10_Grok_v1-c033a61.txt`, `2026-12-10_Opus-5.5_v1-94046e1-papers_after-followups.txt`) used the v1 checklist. Commit `1c267e1` closed the loopholes found in the Opus 5.5 v1 run and began v2.
