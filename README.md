surprisal-rt-correlation/
├── data/
│   ├── raw/
│   │   ├── exp_1_length_complexity.csv          # sentences to extract surprisals from
│   │   └── reading_times_exp_1.csv              # word-level RTs with participant info
│   ├── processed/
│   │   └── wikitext-103/                        # KenLM training corpus (downloaded)
│   └── outputs/
│       ├── surprisals/
│       │   ├── kenlm_5gram_surprisals.csv       # word-level, one row per sentence
│       │   ├── gpt2_surprisals.csv
│       │   ├── pythia70m_surprisals.csv
│       │   └── pythia12b_surprisals.csv
│       └── merged/
│           └── surprisals_rt_merged.csv         # joined surprisals + RT data
├── models/
│   └── kenlm_5gram_wikitext103.arpa             # trained KenLM model
├── src/
│   ├── 01_train_kenlm.py                        # train 5-gram on WikiText-103
│   ├── 02_extract_kenlm_surprisals.py
│   ├── 03_extract_gpt2_surprisals.py
│   ├── 04_extract_pythia_surprisals.py          # handles both 70M and 12B
│   ├── 05_merge_data.py                         # join surprisals with RT data
│   └── 06_analyze_correlations.py               # compute correlations, regression models
├── notebooks/
│   └── exploratory_analysis.ipynb               # visualization, diagnostics
├── environment.yml                               # conda environment specification
├── requirements.txt                              # pip dependencies
└── README.md


## Procedure to extract the surprisals
### Preprocess the data for which you want to extract the surprisal
Use ModelingRT conda env.
Follow the procedure in `surprisal_analysis/1_preprocessin/preprocessing.sh`. This includes:
    - formatting and tokenizing Wikitext-103 for KenLM training
    - formatting and tokenizing the behavioral sentences (the tokenized version is used for KenLM's surprisal extraction)
    - formatting the reading time files
    - formatting the metadata files


### Training KenLM
1. Clone KenLM from kpu’s repository
2. Build the model in models/kenlm following the procedure in `models/kenlm/building_training_kenlm.sh`. This step outputs the .bin files from the trained model
    - the model is trained on WikiText-103 instead of the Wikitext-2 as initially encoded 
    Reason: wider lexical coverage, which is better for the surprisal that will be extracted 

### Surprisal extraction
Follow the procedure in `surprisal_analysis/2_surprisal_computation/surprisals.sh`
1. This step extracts KenLM's surprisals from the already tokenized sentences (using either GPT-2 or Pythia tokenizer).
    - this requires the .bin files from the trained model and the tokenized behvioral sentences for the surprisal extraction
    - KenLM surprisal are already word-level
2. To extract the surprisals from the pretrained LLMs, we follow the word probability computation from Pimentel and Meister (2024), as corrected by GW. That version needs pixi to run.
    - after having obtained the initial surprisals, a formatting step is necessary to match KenLM's files




