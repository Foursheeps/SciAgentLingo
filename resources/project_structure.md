# Research project directory structure

## 0. Project setup and organization

Organize files by purpose. Put reusable code in `src/`, task scripts in `scripts/`, interactive analyses in `notebooks/`, and run outputs in `results/`. Use the same category and name for a given task across directories.

At initialization, create only the project root, `AGENTS.md`, and `readme.md`. The tree shows where files belong as the project grows. Replace names in angle brackets with the actual names.

## 1. Complete directory structure

```text
Project/
├── AGENTS.md                             # Project-specific collaboration rules
├── readme.md                             # Project overview, research goals, and current status
├── pyproject.toml                        # Python package definition and installation settings
├── environment.yml                       # Project environment and dependencies
│
├── .envs/                                # Isolated project environments
│   ├── <project_name>/                   # Main project environment
│   └── <environment_name>/               # Separate environment for a tool or method
│
├── .trash4me/                            # Project recycle bin
│   └── <original_path>/                  # Original directory hierarchy and filenames
│
├── data/                                 # Research data
│   ├── datasets/                         # Study datasets
│   │   └── <dataset_id>/
│   │       ├── raw/                      # Raw data
│   │       ├── metadata/                 # Sample, clinical, and dataset annotations
│   │       └── processed/                # Reusable preprocessed data
│   ├── reference/                        # Public reference data
│   │   ├── genome/                       # Reference genomes
│   │   ├── annotation/                   # Gene and functional annotations
│   │   ├── pathways/                     # Pathway and gene set databases
│   │   └── knowledge/                    # Other public knowledge bases
│   ├── pretrained/                       # External pretrained models and weights
│   │   └── <model_name>/
│   ├── simulation/                       # Fixed simulated data and ground truth
│   │   └── <simulation_name>/
│   └── splits/                           # Fixed dataset splits and sample lists
│
├── external/                             # Third-party papers, code, and reproduction materials
│   └── <paper_id>/
│       ├── paper/                        # Original paper
│       ├── supplementary/                # Supplementary materials
│       ├── code/                         # Authors’ original code and complete repository
│       ├── data/                         # Examples and reproduction data provided by the authors
│       ├── weights/                      # Model weights released by the authors
│       └── reproduction/                 # Work to reproduce the paper in this project
│           ├── scripts/                  # Reproduction and adaptation scripts
│           ├── notebooks/                # Reproduction analyses and results
│           ├── configs/                  # Parameter settings for reproduction
│           └── readme.md                 # Sources, procedure, and differences from the original study
│
├── src/                                  # Core algorithms and reusable code
│   ├── python/                           # Python code
│   │   └── <package_name>/
│   │       ├── __init__.py               # Python package entry point
│   │       ├── data.py                   # Data structures and loading
│   │       ├── preprocessing.py          # Data preprocessing
│   │       ├── model.py                  # Core model and public interface
│   │       ├── modules/                  # Reusable model components
│   │       ├── losses.py                 # Loss functions
│   │       ├── training.py               # Training logic
│   │       ├── inference.py              # Model inference
│   │       ├── metrics.py                # Evaluation metrics
│   │       ├── statistics.py             # Statistical methods
│   │       └── plotting.py               # Reusable plotting functions
│   │
│   └── r/                                # R code
│       ├── data.R                        # Data import and preparation
│       ├── preprocessing.R               # Data preprocessing
│       ├── statistics.R                  # Statistical analysis
│       ├── differential.R                # Differential analysis
│       ├── enrichment.R                  # Enrichment analysis
│       ├── survival.R                    # Survival analysis
│       ├── metrics.R                     # Evaluation metrics
│       └── plotting.R                    # Reusable plotting functions
│
├── scripts/                              # Scripts for running research tasks
│   ├── download/                         # Data downloads
│   │   └── <dataset_id>/
│   ├── preprocessing/                    # Data preparation and preprocessing
│   │   └── <dataset_id>/
│   ├── simulation/                       # Simulated data generation
│   │   └── <simulation_name>/
│   ├── analysis/                         # Targeted analyses
│   │   └── <analysis_name>/
│   ├── experiments/                      # Model experiments
│   │   └── <experiment_name>/
│   ├── benchmarks/                       # Baseline and method comparisons
│   │   └── <benchmark_name>/
│   ├── ablation/                         # Ablation studies
│   │   └── <ablation_name>/
│   ├── validation/                       # Independent validation
│   │   └── <validation_name>/
│   └── figures/                          # Drawing and assembling manuscript figures
│       ├── figure_01/
│       ├── figure_02/
│       └── supplementary/
│           └── figure_s01/
│
├── notebooks/                            # Interactive research analyses
│   ├── quick_start.ipynb                 # Quick start example
│   ├── preprocessing/                    # Data preprocessing and quality assessment
│   │   └── <dataset_id>.ipynb
│   ├── simulation/                       # Analysis of simulated data
│   │   └── <simulation_name>.ipynb
│   ├── analysis/                         # Targeted analyses
│   │   └── <analysis_name>.ipynb
│   ├── experiments/                      # Analysis of model experiment results
│   │   └── <experiment_name>.ipynb
│   ├── benchmarks/                       # Method comparisons
│   │   └── <benchmark_name>.ipynb
│   ├── ablation/                         # Analysis of ablation studies
│   │   └── <ablation_name>.ipynb
│   ├── validation/                       # Independent validation analyses
│   │   └── <validation_name>.ipynb
│   └── figures/                          # Manuscript figures and panel assembly
│       ├── figure_01.ipynb
│       ├── figure_02.ipynb
│       └── supplementary/
│           └── figure_s01.ipynb
│
├── results/                              # Research outputs
│   ├── simulation/                       # Simulation results
│   │   └── <simulation_name>/
│   │       └── run_001/
│   ├── analysis/                         # Results of targeted analyses
│   │   └── <analysis_name>/
│   │       └── run_001/
│   ├── experiments/                      # Model experiment results
│   │   └── <experiment_name>/
│   │       ├── run_001/
│   │       ├── run_002/
│   │       └── run_003/
│   ├── benchmarks/                       # Baseline comparison results
│   │   └── <benchmark_name>/
│   │       └── run_001/
│   ├── ablation/                         # Ablation study results
│   │   └── <ablation_name>/
│   │       └── run_001/
│   ├── validation/                       # Independent validation results
│   │   └── <validation_name>/
│   │       └── run_001/
│   ├── reproduction/                     # Results from reproducing published studies
│   │   └── <paper_id>/
│   │       └── run_001/
│   └── figures/                          # Assembled manuscript figures and plotting data
│       ├── figure_01/
│       │   └── run_001/
│       ├── figure_02/
│       │   └── run_001/
│       └── supplementary/
│           └── figure_s01/
│               └── run_001/
│
├── docs/                                 # Research documentation
│   ├── plan/                             # Research plan and milestones
│   ├── literature/                       # Literature reviews and related work
│   ├── datasets/                         # Data sources and dataset descriptions
│   ├── theory/                           # Mathematical theory and derivations
│   ├── methods/                          # Algorithm design and methods
│   ├── experiments/                      # Experimental design and progress summaries
│   └── reports/                          # Reports on specific research questions
│
└── manuscript/                           # Manuscript and submission materials
    ├── templates/                        # Official journal and conference templates
    │   └── <journal_or_conference>/
    ├── paper/                            # Manuscript
    │   ├── main.tex                      # Main manuscript file
    │   ├── references.bib                # Bibliography
    │   ├── sections/                     # Text of individual sections
    │   │   ├── abstract.tex
    │   │   ├── introduction.tex
    │   │   ├── related_work.tex
    │   │   ├── methods.tex
    │   │   ├── experiments.tex
    │   │   ├── results.tex
    │   │   ├── discussion.tex
    │   │   └── conclusion.tex
    │   ├── figures/                      # Final figures for the main text
    │   ├── tables/                       # Final tables for the main text
    │   └── supplementary/                # Supplementary materials
    │       ├── supplementary.tex
    │       ├── figures/
    │       └── tables/
    ├── revisions/                        # Successive manuscript revisions
    │   ├── revision_01/
    │   └── revision_02/
    ├── responses/                        # Reviewer comments and responses
    │   └── round_01/
    └── submission/                       # Final submission materials
        └── <journal_or_conference>/
```

## 2. Organizing run outputs

Number runs independently for each task under `results/`. Start with `run_001/` and use `run_002/`, `run_003/`, and so on for subsequent independent runs. Use at least three digits. Apply the same numbering to paper reproduction and figure assembly.

The example below shows a model experiment. A run that produces only statistical tables can contain just `tables/`.

```text
run_001/
├── run.json                 # Actual parameters, data sources, and entry point for this run
├── checkpoints/             # Model weights and training checkpoints
│   ├── best.pt              # Best weights under the predefined selection criteria
│   └── last.pt              # Most recent checkpoint
├── predictions/             # Sample-level predictions
├── generated/               # Data generated or simulated during this run
├── embeddings/              # Feature representations and embeddings
├── metrics/                 # Evaluation metrics
├── tables/                  # Analysis and summary tables
├── figures/                 # Figures and plotting data for this run
└── training_history.csv     # Record of the training process
```

- Reuse the original run directory when resuming training from a checkpoint, adding evaluations to that run, or redrawing its figures.
- For an independent repeat or a rerun under different conditions, use the next run number for that task and keep the existing results.

## 3. Experiments with multiple folds and random seeds

Keep all random seeds and cross-validation folds for one experiment in the same run directory, such as `run_001/`. Group by seed first and fold second. If only one grouping applies, keep just that level.

```text
run_001/
├── run.json
├── seed_42/
│   ├── fold_01/
│   │   ├── checkpoints/
│   │   ├── predictions/
│   │   └── metrics/
│   ├── fold_02/
│   ├── fold_03/
│   ├── fold_04/
│   └── fold_05/
├── seed_123/
├── seed_2026/
├── predictions/             # Predictions aggregated across folds or seeds
├── metrics/                 # Aggregate metrics
├── tables/                  # Summary tables
└── figures/                 # Summary figures
```

Store each fold’s models, predictions, and metrics in its own directory. Save summaries across folds or seeds at the run level. Distinguish averaging predictions for each sample from averaging metrics across evaluations.

## 4. Task entry points and output paths

The table shows the first run of each task. Archive reusable downloads and preprocessed data by dataset.

| Task | Entry point directory | Data or output directory |
|---|---|---|
| Data download | `scripts/download/<dataset_id>/` | `data/datasets/<dataset_id>/raw/` and `data/datasets/<dataset_id>/metadata/` |
| Data preprocessing | `scripts/preprocessing/<dataset_id>/` | `data/datasets/<dataset_id>/processed/` |
| Simulated data generation | `scripts/simulation/<simulation_name>/` | `results/simulation/<simulation_name>/run_001/` |
| Targeted analysis | `scripts/analysis/<analysis_name>/` | `results/analysis/<analysis_name>/run_001/` |
| Model experiment | `scripts/experiments/<experiment_name>/` | `results/experiments/<experiment_name>/run_001/` |
| Baseline and method comparison | `scripts/benchmarks/<benchmark_name>/` | `results/benchmarks/<benchmark_name>/run_001/` |
| Ablation study | `scripts/ablation/<ablation_name>/` | `results/ablation/<ablation_name>/run_001/` |
| Independent validation | `scripts/validation/<validation_name>/` | `results/validation/<validation_name>/run_001/` |
| Paper reproduction | `external/<paper_id>/reproduction/` | `results/reproduction/<paper_id>/run_001/` |
| Main figure assembly | `scripts/figures/figure_01/` | `results/figures/figure_01/run_001/` |
| Supplementary figure assembly | `scripts/figures/supplementary/figure_s01/` | `results/figures/supplementary/figure_s01/run_001/` |

For example, the scripts, notebook, and two runs of the `patient_specificity` independent validation task share the same task name.

```text
Project/
├── scripts/validation/patient_specificity/
│   ├── prepare.py
│   ├── predict.py
│   └── evaluate.py
├── notebooks/validation/patient_specificity.ipynb
└── results/validation/patient_specificity/
    ├── run_001/
    └── run_002/
```

## 5. Naming and archiving

### 5.1 Filenames and project configuration

- Prefer lowercase English names with underscores for custom files and directories. Preserve the capitalization of `AGENTS.md`, `.R`, database accession numbers, original third-party filenames, and names with software-specific case requirements.
- Use `readme.md` to describe the research goals, where to start, and current progress.
- Use `pyproject.toml` to build Python packages and `environment.yml` to record dependencies when needed. Store isolated project environments in `.envs/` as needed.

### 5.2 Research data and run outputs

- Keep inputs shared across tasks in `data/`. Store fixed simulated data and ground truth in `data/simulation/`. Store data generated during a single experiment in that run’s `generated/` directory.
- Keep fixed sample splits in `data/splits/`. Save preprocessing parameters fitted on a particular training fold with that fold.
- Store external pretrained models shared across tasks in `data/pretrained/`. Save weights trained in this project in the `checkpoints/` directory of the corresponding run or fold.

### 5.3 Third-party papers and reproduction

- Give each paper its own directory under `external/` at the project root. Use a PMID, a filesystem-safe DOI, or a method name that uniquely identifies the paper as `<paper_id>`. For a DOI, replace each `/` with `_` in the directory name and record the original DOI in the reproduction notes.
- Preserve the original structure of the authors’ repository in `code/`. Place reproduction scripts, adaptations, configurations, and notebooks in `reproduction/`. In its `readme.md`, document the sources, how to run the analysis, and any differences from the original study.
- Store examples and data specific to the paper in its `data/` directory and author-provided weights in its `weights/` directory. For materials already archived as shared project inputs, refer to the existing paths.
- Store reproduction results in numbered directories such as `results/reproduction/<paper_id>/run_001/`. Use the same paper identifier as in `external/`.

### 5.4 Figures and manuscripts

Before exporting, determine the destination from the task and actual run number. Save individual analysis figures directly to the source run’s `figures/` directory, such as `results/analysis/<analysis_name>/run_001/figures/`. Save assembled manuscript figures and their plotting data under `results/figures/`, grouped by figure number and assembly run.

Keep the text, figures, tables, and supplementary materials used in the manuscript in `manuscript/paper/`. The tree illustrates the layout for a LaTeX manuscript.
