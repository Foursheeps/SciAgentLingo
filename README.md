# SciAgentLingo

**English** · [简体中文](README.zh-CN.md)

**SciAgentLingo is a language for collaborating with AI agents on research.** Describe the research question in your own words. Add a few short commands to tell the agent who you are, what to do, and how to deliver the result.

```text
PI RS WR MD ZP Report the patient count and accuracy for each independent validation cohort.
```

| `PI` | `RS` | `WR MD` | `ZP` |
| :--- | :--- | :--- | :--- |
| You lead the study. The agent is your researcher. | Read and report saved results | Write a Markdown file | Package it as a ZIP |

To see the results in chat, shorten the prefix to `PI RS` and keep the same question.

[How it works](#how-it-works) · [Try it](#try-it) · [Installation](#installation) · [Guides](#guides) · [Scripts](#scripts) · [MIT license](LICENSE)

## How it works

[AGENTS.md](AGENTS.md) defines the vocabulary and how commands combine. The agent interprets each request in the context of the conversation and the project's conventions, then uses the tools available to it. This repository includes instructions and examples for Codex.

### Roles

The role code identifies **your role**. For the same passage, an author can ask the agent to review the methods, and a reviewer can ask it to draft the authors' response.

| Code | You | Agent | Example |
| --- | --- | --- | --- |
| `AU` | Author | Reviewer | `AU Review the sample split in this methods section.` |
| `RV` | Reviewer | Author | `RV Why must all samples from one patient stay in the same fold?` |
| `PI` | Principal investigator | Researcher | `PI RS Report the patient count and positive class proportion in each fold.` |
| `AD` | Algorithm designer | Algorithm engineer | `AD CK Check how the code splits training and validation data.` |

A role applies to one message. Switch roles in your next message or omit the role to continue the discussion in ordinary conversation.

### Combining commands

Put uppercase commands at the start of a message, separated by spaces. The agent processes them from left to right. Each step takes the previous result as its input by default. Use the rest of the message to specify the target, constraints, or filename.

| Message | What the agent does |
| --- | --- |
| `AD CK` | Inspect the current algorithm and code, locate problems, and leave files unchanged |
| `AD CK PL` | Review the implementation, propose a plan, and wait for approval |
| `AD DO Change only the split function. Keep the metrics unchanged.` | Apply the approved plan to the specified function |
| `AD PC CC` | Show pseudocode alongside the actual implementation |
| `AT RD coding_guide.md` | Read the coding guide from `resources/` |

Send `MD` alone to see the preceding reply as Markdown source in chat. Use `WR MD report.md` to save the current content to a file, or `WR MD ZP` to save and package it.

The [command reference](AGENTS.md#7-commands) covers 25 commands for roles (4), general tasks (13), and file operations (8). Each step keeps its own authorization requirements. Starting a training run requires explicit approval even after the agent has written the training code.

## Try it

The study defines which observations count toward accuracy. This example uses three simulated observations to show how the agent applies the study rules and the validation threshold. Open the repository root in Codex and send the following message in a new session. No Python or R installation is required.

```text
AD CK Read examples/study/AGENTS.md and examples/study/scripts/validation/AGENTS.md.
Patient A has label 1 and two sample scores, 0.25 and 0.75.
Patient B has label 0 and one sample score, 0.25.
Check whether this calculation follows the independent validation rules.
Give the numerator, denominator, and accuracy.
accuracy = mean((sample_score >= 0.50) == label)
```

<details>
<summary>See the expected finding</summary>

The expression counts samples. Two of three classifications are correct, giving 2/3. The study evaluates patients, so the first step is to average each patient's sample scores.

| Patient | Mean score | Predicted class | True class |
| --- | ---: | ---: | ---: |
| A | 0.50 | 1 | 1 |
| B | 0.25 | 0 | 0 |

A score equal to the threshold counts as positive, so patient A is positive. Both predictions are correct. Patient-level accuracy is **2/2 (100%)**.

</details>

## Installation

English is the default. Place [AGENTS.md](AGENTS.md) and the entire [resources/](resources/) directory together at one of the locations below. For Simplified Chinese, follow the [Chinese installation instructions](README.zh-CN.md#安装). Both editions use the same scripts.

| Scope | Destination | Project-specific rules |
| --- | --- | --- |
| One project | Project root | Merge rules into the root `AGENTS.md`. Keep subdirectory rules local to their tasks. |
| All projects | Codex home, normally `~/.codex/` or the directory set by `CODEX_HOME` | Maintain a separate `AGENTS.md` in each project root. |

For a manual installation, copy this repository's [LICENSE](LICENSE) into the destination's `resources/` directory and keep the project's own license in place. If any names already exist, compare the files before merging and preserve your project settings and authorization limits.

For a first global installation, run this Bash block from the repository root. It stops before copying if it finds an existing configuration.

```bash
(
  set -eu
  dest="${CODEX_HOME:-$HOME/.codex}"
  for item in AGENTS.md AGENTS.override.md resources; do
    if [ -e "$dest/$item" ] || [ -L "$dest/$item" ]; then
      printf 'Existing configuration at %s. Merge manually.\n' "$dest/$item" >&2
      exit 1
    fi
  done
  mkdir -p "$dest"
  cp -R resources "$dest/"
  cp LICENSE "$dest/resources/LICENSE"
  cp AGENTS.md "$dest/"
)
```

Start a new session in your research project. Send `AT LS` to list the contents of `resources/`. The `AT` command selects this directory for the current message only. Backups of the global configuration require a separate opt-in and a destination.

### Projects and subprojects

The [study instructions](examples/study/AGENTS.md) define patients, samples, and scores. The [validation instructions](examples/study/scripts/validation/AGENTS.md) add the threshold and metrics. Adapt each file to the corresponding part of your study.

Codex reads global instructions first, then project instructions from the project root down to the working directory. Within a directory, `AGENTS.override.md` takes priority. Instructions closer to the working directory can override earlier rules. SciAgentLingo keeps shared rules in one place by resolving conflicting or duplicate rules in subdirectories. See [OpenAI's guide to loading AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md).

## Guides

The agent reads the guides relevant to the task. Writing plotting code, for example, calls for both the coding and plotting guides.

| Document | Coverage |
| --- | --- |
| [Research coding guide](resources/coding_guide.md) | Code reuse, redundancy, Python, R, Shell, notebooks, and reporting results |
| [Scientific plotting guide](resources/plotting_guide.md) | Chart selection, data panels, method diagrams, figure assembly, and export |
| [Research project structure](resources/project_structure.md) | Data, source code, third-party materials, and numbered experiment runs |
| [Phrases to avoid](resources/phrases_to_avoid.md) | 240 examples in 60 categories across 11 groups |

## Scripts

The language itself requires no additional packages. Install dependencies in the target project's environment when you need a script.

| File | Purpose | Dependencies |
| --- | --- | --- |
| [execute_notebook.py](resources/script/execute_notebook.py) | Start a fresh Jupyter kernel and save each executed cell in place. `--cells` counts from 0. | Python, `nbclient`, `nbformat`, and the target kernel |
| [run_r_notebook.R](resources/script/run_r_notebook.R) | Run a notebook in a fresh R session and save in place at the end by default. `--first-cell` counts from 1. | R, `jsonlite`, and `base64enc` for embedded PNGs |
| [r_figure_components.R](resources/script/r_figure_components.R) | Load with `source()` to export figures or separate panels, legends, and color bars. | R, `ggplot2`, `ragg`, plus `cowplot` and `gtable` for splitting components |
| [ppt_figure_assembly.py](resources/script/ppt_figure_assembly.py) | Import functions to position PNG panels, editable captions, and speaker notes. | Python, `python-pptx`, and `Pillow` |
| [run_direct.sh](resources/script/run_direct.sh) | Clear proxy variables for the child process. `--dns` temporarily selects a resolver. `--tuna` selects the Tsinghua mirror and bundled [condarc](resources/script/condarc). | Bash, plus Linux and `bwrap` for `--dns` |

Both notebook runners count Markdown cells when indexing. Include prerequisite cells when running a subset. They execute code and write back to the source file, so use trusted notebooks. Command-line scripts document their options in `--help`.

## License

The project's original instructions, guides, examples, and scripts are available under the [MIT License](LICENSE). You may use, modify, redistribute, and commercialize them. Retain the copyright and permission notices in all copies or substantial portions. Third-party materials and dependencies retain their own licenses.
