# Research coding guide

2026-12-22 edition

## 0. Using this guide

**Organize computations around the research question. Make it clear how the code transforms data, computes model outputs, and produces results.**

| Task | Relevant sections |
|---|---|
| Choose an implementation and tools | Sections 0 and 1.4 |
| Write, review, or simplify research code | Section 1 and the relevant language section |
| Manage files, experiment configurations, and run records | Section 2 |
| Write Python, R, or shell code | Sections 3, 4, and 5, respectively |
| Organize notebook cells and save outputs | Sections 1.4 and 6 |
| Present results and diagnostics | Section 7 |

Prefer existing tools and connected services for web searches and access to external resources.

## 1. Writing and reviewing research code

### 1.1 Preserve the meaning of the computation

- When changing only style or structure, preserve data selection, table joins, grouping, preprocessing, label assignment, model settings, loss reduction, calibration sets, thresholds, random seeds, numerical precision, and statistical definitions, including the choice of tests.
- Use the agreed inputs and let errors from underlying tools propagate. Avoid broad exception handlers, silently ignoring errors, and automatically switching algorithms.
- Specify fixed labels explicitly. Derive data-dependent labels from the actual data.

### 1.2 Organize the computation

- Arrange the code in the order of computation.
- Write at most one logical statement per line. Separate stages with blank lines. Follow the file’s existing indentation and line breaks, and limit formatting to the requested changes.
- In Python and R, split long function calls across lines at argument boundaries.
- Break complex nested expressions into meaningful intermediate steps. Keep readable vectorized operations and comprehensions that serve a single purpose.

### 1.3 Naming, comments, and function interfaces

- Use English for identifiers and code comments. Use `snake_case` for variables and functions by default. Preserve existing API names and symbols with a clear mathematical meaning.
- Choose variable names that convey the mathematical or scientific meaning of each quantity. Use comments to explain key computations and design decisions.
- Keep function signatures concise. Document parameter types, shapes, value conventions, and return values.

### 1.4 Code reuse and redundancy

These requirements apply to all coding tasks, including notebook cells. Any implementation you reuse or adapt must satisfy the user’s chosen method, implementation requirements, and computational definitions.

- **Check existing implementations first.** Before writing code, review relevant project code, shared scripts, official implementations from the original authors, established packages, and native framework APIs. Check their inputs, outputs, computational definitions, and conditions of use.
- **Reuse working implementations.** If an existing implementation meets the requirements, use it directly. Do not reimplement the same functionality. Import shared computations into notebooks from reusable project modules.
- **Adapt only what differs.** If an implementation meets some of the requirements, keep the parts that work and adjust only the interfaces, data formats, or computational steps that differ.
- **Justify new code.** Before writing a custom implementation, explain the specific gaps in existing options, the missing functionality, and why it is necessary. Limit new code to that functionality.
- **Avoid redundancy.** Do not introduce redundant code or parameters that have no effect. Avoid unnecessary recomputation, defensive checks, wrappers, abstractions, and large-scale refactoring. During review, identify modules that could be merged or removed and give their locations.

## 2. Files, experiment configurations, and run records

- Keep raw data intact. Prefer current files, code, and runtime environments. Interpret archived material in light of its original source and purpose.
- Create files and directories as needed for the task. Avoid saving duplicate results. Keep the following information separate by purpose.

| Location | Contents |
|---|---|
| Experiment configuration | Parameter values planned for the experiment |
| Notebook code cells | Local settings for the interactive analysis, defined in the cells that use them |
| Run record | Parameter values actually used in that run. Use this record when analyzing completed experiments. |
| Research outputs | Predictions, metrics, tables, figures, and other products of the computation |

## 3. Python

### 3.1 Code organization

- Use `PascalCase` for class names.
- Group imports by purpose.
- Split method chains by operation. Name intermediate results when that makes the data flow easier to follow.
- Use explicit loops when multiple steps or nested comprehensions are hard to read.
- Use named functions for reusable logic. Reserve `lambda` for short expressions passed directly to an API.
- Document each function with a `docstring`. Omit redundant type annotations in analysis code.

### 3.2 PyTorch model weights

Save model weights using the native PyTorch API.

```python
torch.save(model.state_dict(), path)
```

Instantiate a model with the matching architecture before loading and applying the weights.

```python
state_dict = torch.load(path, map_location=device, weights_only=True)
model.load_state_dict(state_dict)
```

## 4. R

- Name data objects with nouns and transformation functions with verbs. Use `<-` for ordinary assignments.
- Split long pipelines into one transformation per line. Name intermediate objects to identify the unit of observation, grouping, or comparison.
- Use pipes for successive transformations of a single object. Express branching logic separately. Prepare data before plotting and put each `ggplot2` layer on its own line.
- Preserve the file’s pipe style (`|>` or `%>%`), supported R versions, and statistical functions. Keep missing-value handling and factor reference levels unchanged when reorganizing code.
- Load packages at the start of the script or notebook. Use explicit namespaces to resolve name conflicts or clarify a function’s origin. Comment on groups, contrasts, statistical assumptions, and the rationale for non-obvious choices. Follow package documentation conventions such as `roxygen2` for package APIs.

## 5. Shell

- Specify the required interpreter. Bash scripts may use Bash features. Use POSIX syntax for `sh` scripts.
- Reserve uppercase names for constants and environment variables. Preserve the system-defined roles of `HOME`, `PATH`, and `CODEX_HOME`.
- Double-quote path and argument expansions. Use `"$@"` to forward the original arguments. In Bash, store argument lists in arrays and expand them with `"${args[@]}"`. Keep commands separate from their arguments and avoid `eval`.
- Run simple commands in sequence. Split long commands across lines. Extract repeated or complex operations into functions when they form a coherent unit.
- Choose whether to use `set -e`, `set -u`, and `pipefail` based on what each command’s exit status means, including expected nonzero statuses. Preserve execution order, quoting semantics, exit behavior, and side effects when reorganizing scripts.

## 6. Notebook organization and output

### 6.1 Research questions and cell responsibilities

- Organize each notebook around one research question. Use Markdown cells to explain methods and findings. Use code cells to perform computations and display results.
- Give each code cell one clear task. Keep headings short and let the computation determine cell length. A complete data simulation can occupy one longer cell.
- Keep analysis and plotting code specific to a notebook in that notebook.
- Read experiment parameters from the sources specified in Section 2.
- Use R code cells for statistical analysis and plotting in R.

### 6.2 Saving outputs

- Save the actual outputs in the original notebook after execution. Export reports or other formats only at the user’s request.

## 7. Results and diagnostics

- Present each result once per notebook, with the relevant metric definitions and denominators. If a parameter dictionary is already visible, skip the duplicate table.
- Prefer to keep inputs and intermediate values needed for later computations in memory. Write them to disk only when the task requires it.
- Show calibration details, repeated precision comparisons, counts of distinct prediction scores, environment summaries, and intermediate distance tables only when the user requests those diagnostics.

## Appendix A. References

The following resources provide examples of coding and formatting practices. The relevant sections of this guide define the requirements.

- [codebeat’s code simplification guide](https://github.com/codebeat/agent-skills-codex/blob/main/skills/code-simplifier/SKILL.md) covers local simplification and explicit control flow.
- [fmschulz’s notebook organization guide](https://github.com/fmschulz/omics-skills/blob/main/skills/notebooks/references/notebook_structure.md) covers cell responsibilities and output organization.
- [ncalm’s Python style guide](https://gist.github.com/ncalm/582c816623b42b83acd5b9c096b89585) covers readable expressions, intermediate variables, and comments.
- [tdstein’s R style guide](https://github.com/tdstein/skills-r/blob/main/skills/r-style/SKILL.md) covers naming, pipes, and statistical context.
- [The tidyverse style guide](https://style.tidyverse.org/) covers R syntax and formatting of plotting expressions.
- [pproenca’s shell guide](https://github.com/pproenca/dot-skills/blob/master/skills/.experimental/shell/SKILL.md) covers interpreters, quoting, arguments, and function organization.
