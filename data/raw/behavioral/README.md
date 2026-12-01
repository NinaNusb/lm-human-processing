# StructuralCost: Dataset README

If you want to use the same dataset as us, all files are available at https://doi.org/10.34847/nkl.7c467lyv

We present *StructuralCost*, a large-scale, controlled self-paced reading dataset designed to isolate the effects of dependency length on human reading times. It bridges the gap between large but naturalistic NLP corpora and small but controlled psycholinguistic datasets.

---

## Overview

| Property | Value |
|---|---|
| Participants | 475 (native English speakers, recruited via Prolific) |
| Items (unique sentence sets) | 90 sets: 60 critical + 30 control |
| Unique sentences | 450 (360 critical + 90 control) |
| Sentences with reading times | ~40,800 (27,103 critical + 13,663 control) |
| Conditions | 9 (6 critical + 3 control) |
| Paradigm | Self-paced reading (word-by-word, non-cumulative moving window) |
| Dependency length manipulation | 0, 4 and 9 words between main subject and main verb |
| Sentence length | 13–15 words |

---

## Design

Stimuli were constructed to systematically vary **dependency length** (the number of words intervening between the main subject and the main verb) while holding the main subject–verb pair and lexical content constant as much as possible. There are two types of sentence sets: **critical** and **control**.



### Critical sentences (60 sets × 6 conditions = 360 sentences)

Each set contains six sentences sharing the same main subject and main verb. They cross syntactic structure (subject vs. object relative clause) with embedding depth (single vs. double), plus a 0-word baseline and a 4-word prepositional phrase (PP) condition. The PP condition matches the singly embedded relatives in linear distance but adds no embedded clause, so linear distance can be separated from hierarchical structure.

| Clause Type | DepLength (words) | Example Sentence |
| :--- | :---: | :--- |
| **Baseline** | 0 | The **violinist** **leaves** the stage before the audience loudly applauds the great performance. |
| **PP** | 4 | The **violinist** *in the large orchestra* **leaves** the stage before the audience loudly applauds. |
| **SRC** | 4 | The **violinist** *that followed the conductor* **leaves** the stage before the audience loudly applauds. |
| **ORC** | 4 | The **violinist** *that the conductor followed* **leaves** the stage before the audience loudly applauds. |
| **2×SRC** | 9 | The **violinist** *that followed the conductor that worked in the orchestra* **leaves** the stage. |
| **2×ORC** | 9 | The **violinist** *that the conductor that the whole orchestra admired followed* **leaves** the stage. |



### Control sentences (30 sets × 3 conditions = 90 sentences)

Control sentences extend the linear-distance manipulation using prepositional phrases only, with **no embedded clause**, at 0, 4 and 9 words. They match the critical items on dependency length but not on hierarchical complexity, which allows for the dissociation between linear distance and syntactic depth. The PP condition in the critical set acts as the common reference point between the two sets. Control sets use their own subject–verb pairs and do not share them with critical sets.

| Clause Type | DepLength (words) | Example Sentence |
| :--- | :---: | :--- |
| **Baseline** | 0 | The **waiter** **stacks** the plates with the dirty apron next to the kitchen sink. |
| **PP-short** | 4 | The **waiter** *with the dirty apron* **stacks** the plates next to the kitchen sink. |
| **PP-long** | 9 | The **waiter** *with the dirty apron next to the kitchen sink* **stacks** the plates. |



### Construction constraints (all sentences)

- Same main subject and main verb across all conditions in a set; intervening words held constant or maximally similar.
- Main verbs are never sentence-final (avoids spillover and end-of-sentence ambiguity).
- Embedded nouns match the number of the main subject (avoids agreement-attraction confounds).
- Embedded clauses are in the past tense; main clauses are in the present tense.
- All sentences are 13–15 words; shorter conditions are padded with a post-critical coordinated clause.
- Cloze-likely verbs were replaced to limit predictability artifacts (antilocality).
- Sentences were drafted with LLaMA-3.2 (critical) and Perplexity.ai (control), then manually reviewed and extensively corrected for plausibility, naturalness and semantic equivalence across conditions.

### Procedure

- **Counterbalancing:** Latin square over 6 lists. Each participant read one list of 90 sentences (60 critical, one per critical set, plus 30 control) and saw exactly one condition per set.
- **Comprehension questions:** True/false questions followed 50 of the 90 sentences (20 critical, 30 control; 50% true/50% false). No questions were asked for the doubly embedded conditions (2×SRC, 2×ORC), and questions never targeted the main verb.
- **Working memory:** After the reading task, participants completed an operation span (OSpan) task (scores 0–6).

### Participants and exclusions

- Only participants with comprehension accuracy ≥ 70% were kept (475 participants).
- Word reading times below 100 ms or above 3,000 ms were excluded (<5% of the data).
- Self-reported native English speakers (U.S. nationality or longest residence in the U.S.), with no diagnosed or suspected reading disorder.
- Reading environment and equipment were not controlled (online study).

---

## Data Format

The dataset is provided as two CSV files, one for each dataset split (critical, control) sharing the same columns. Each row corresponds to **one word** read by one participant.
- `StructuralCost_critical.csv`
- `StructuralCost_control.csv`

### Columns

| Column | Description |
|---|---|
| `participantID` | Unique participant identifier |
| `sent_presentation_order` | Order in which the sentence was presented to the participant |
| `expList1`, `expList2` | Experimental list assignment: `expList1` contains critical sentences and `expList2` control ones |
| `setID` | ID of the item set |
| `sentID_in_set` | Sentence ID within its set (i.e. condition) |
| `sentID_in_dataset` | Unique sentence identifier |
| `wordID` | Position of the word within the sentence (0-indexed) |
| `word` | The word |
| `reactionTime` | Self-paced reading time for the word (ms) |
| `nsubj` | The main subject in the sentence |
| `nsubj_i` | The main subject's position in the sentence |
| `root` | The main verb in the sentence |
| `root_i` | The main verb's position in the sentence |
| `dep_length` | Dependency length between the main subject and verb (n words) |
| `tag`| Dataset split identifier |
| `sentence_structure` | Syntactic structure type (condition) |
| `theme` | Thematic domain of the set |
| `numerosity` | Number marking of the main NP |
| `num_words` | Total number of words in the sentence |
| `wmc` | Participant working memory capacity score (OSpan, 0–6) |
| `accuracy` | Participant's overall comprehension accuracy (proportion correct). Per-item accuracy not available. |
| `root_lexical_id` | Lexical ID of the main verb |
| `wiki_freq` | Raw WikiText-103 frequency of the word |
| `log_freq` | Log-transformed WikiText-103 frequency of the word |
| `word_length` | Word length in characters |


---


## Known limitations

- English only; controlled constructions rather than natural text.
- Collected online, so the reading environment was not controlled.
- Only overall comprehension accuracy is stored per participant (not per item), due to an implementation error.

---

## Citation

If you use this dataset, please cite:

> Nusbaumer, N., de-Dios-Flores, I., Bel, C., Pallier, C., Wisniewski, G., & Crabbé, B. (2026). StructuralCost: A controlled reading time dataset for modeling human sentence processing difficulty. In Findings of the Association for Computational Linguistics: EMNLP 2026.

---

## Ethics

This study was approved by an Institutional Review Board (IRB No. 00012024-128). Participants gave informed consent; data were pseudonymized at collection and anonymized before analysis.

## License

Creative Commons Attribution-NonCommercial 4.0 International
