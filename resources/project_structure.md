# 科研项目目录规范

## 0. 项目初始化与目录组织

项目按文件用途组织。可复用代码放在 `src/`，任务执行脚本放在 `scripts/`，交互式分析放在 `notebooks/`，运行产物放在 `results/`。同一任务在各目录中使用相同的分类和名称。

初始化时只创建项目根目录、`AGENTS.md` 和 `readme.md`。目录树展示各类文件的存放位置，尖括号表示待替换的名称。

## 1. 完整目录结构

```text
Project/
├── AGENTS.md                             # 项目特有的协作规范
├── readme.md                             # 项目介绍、研究目标及当前进展
├── pyproject.toml                        # Python 包定义与安装配置
├── environment.yml                       # 项目环境及依赖配置
│
├── .envs/                                # 项目独立运行环境
│   ├── <project_name>/                   # 项目主环境
│   └── <environment_name>/               # 特定软件或方法的独立环境
│
├── .trash4me/                            # 项目回收站
│   └── <original_path>/                  # 保留原始目录层级及文件名称
│
├── data/                                 # 研究数据
│   ├── datasets/                         # 研究数据集
│   │   └── <dataset_id>/
│   │       ├── raw/                      # 原始数据
│   │       ├── metadata/                 # 样本、临床及数据注释
│   │       └── processed/                # 预处理后的可复用数据
│   ├── reference/                        # 公共参考数据
│   │   ├── genome/                       # 参考基因组
│   │   ├── annotation/                   # 基因及功能注释
│   │   ├── pathways/                     # 通路及基因集数据库
│   │   └── knowledge/                    # 其他公共知识库
│   ├── pretrained/                       # 外部预训练模型及权重
│   │   └── <model_name>/
│   ├── simulation/                       # 固定模拟数据及模拟真值
│   │   └── <simulation_name>/
│   └── splits/                           # 固定的数据集划分及样本清单
│
├── external/                             # 第三方论文、代码及复现材料
│   └── <paper_id>/
│       ├── paper/                        # 原始论文
│       ├── supplementary/                # 论文补充材料
│       ├── code/                         # 作者原始代码及完整仓库
│       ├── data/                         # 作者提供的专用示例及复现数据
│       ├── weights/                      # 作者发布的模型权重
│       └── reproduction/                 # 本项目的复现工作
│           ├── scripts/                  # 复现及适配脚本
│           ├── notebooks/                # 复现分析与结果展示
│           ├── configs/                  # 复现参数配置
│           └── readme.md                 # 来源、复现方法及差异说明
│
├── src/                                  # 核心算法与可复用代码
│   ├── python/                           # Python 代码
│   │   └── <package_name>/
│   │       ├── __init__.py               # Python 包入口
│   │       ├── data.py                   # 数据结构与数据加载
│   │       ├── preprocessing.py          # 数据预处理
│   │       ├── model.py                  # 核心模型及对外接口
│   │       ├── modules/                  # 可复用模型组件
│   │       ├── losses.py                 # 损失函数
│   │       ├── training.py               # 训练逻辑
│   │       ├── inference.py              # 模型推断
│   │       ├── metrics.py                # 评价指标
│   │       ├── statistics.py             # 统计分析方法
│   │       └── plotting.py               # 可复用绘图函数
│   │
│   └── r/                                # R 代码
│       ├── data.R                        # 数据读取及整理
│       ├── preprocessing.R               # 数据预处理
│       ├── statistics.R                  # 统计分析
│       ├── differential.R                # 差异分析
│       ├── enrichment.R                  # 富集分析
│       ├── survival.R                    # 生存分析
│       ├── metrics.R                     # 评价指标
│       └── plotting.R                    # 可复用绘图函数
│
├── scripts/                              # 科研任务执行脚本
│   ├── download/                         # 数据下载
│   │   └── <dataset_id>/
│   ├── preprocessing/                    # 数据整理及预处理
│   │   └── <dataset_id>/
│   ├── simulation/                       # 模拟数据生成
│   │   └── <simulation_name>/
│   ├── analysis/                         # 专项科学分析
│   │   └── <analysis_name>/
│   ├── experiments/                      # 正式模型实验
│   │   └── <experiment_name>/
│   ├── benchmarks/                       # 基线及方法比较
│   │   └── <benchmark_name>/
│   ├── ablation/                         # 消融实验
│   │   └── <ablation_name>/
│   ├── validation/                       # 独立验证
│   │   └── <validation_name>/
│   └── figures/                          # 论文图件绘制与组装
│       ├── figure_01/
│       ├── figure_02/
│       └── supplementary/
│           └── figure_s01/
│
├── notebooks/                            # 交互式科研分析
│   ├── quick_start.ipynb                 # 项目快速使用示例
│   ├── preprocessing/                    # 数据预处理及质量展示
│   │   └── <dataset_id>.ipynb
│   ├── simulation/                       # 模拟数据分析
│   │   └── <simulation_name>.ipynb
│   ├── analysis/                         # 专项科学分析
│   │   └── <analysis_name>.ipynb
│   ├── experiments/                      # 模型实验结果分析
│   │   └── <experiment_name>.ipynb
│   ├── benchmarks/                       # 方法比较
│   │   └── <benchmark_name>.ipynb
│   ├── ablation/                         # 消融实验分析
│   │   └── <ablation_name>.ipynb
│   ├── validation/                       # 独立验证分析
│   │   └── <validation_name>.ipynb
│   └── figures/                          # 论文图件及组图
│       ├── figure_01.ipynb
│       ├── figure_02.ipynb
│       └── supplementary/
│           └── figure_s01.ipynb
│
├── results/                              # 实际研究结果
│   ├── simulation/                       # 模拟实验结果
│   │   └── <simulation_name>/
│   │       └── run_001/
│   ├── analysis/                         # 专项分析结果
│   │   └── <analysis_name>/
│   │       └── run_001/
│   ├── experiments/                      # 正式模型实验结果
│   │   └── <experiment_name>/
│   │       ├── run_001/
│   │       ├── run_002/
│   │       └── run_003/
│   ├── benchmarks/                       # 基线比较结果
│   │   └── <benchmark_name>/
│   │       └── run_001/
│   ├── ablation/                         # 消融实验结果
│   │   └── <ablation_name>/
│   │       └── run_001/
│   ├── validation/                       # 独立验证结果
│   │   └── <validation_name>/
│   │       └── run_001/
│   ├── reproduction/                     # 第三方论文复现结果
│   │   └── <paper_id>/
│   │       └── run_001/
│   └── figures/                          # 论文组图及绘图数据
│       ├── figure_01/
│       │   └── run_001/
│       ├── figure_02/
│       │   └── run_001/
│       └── supplementary/
│           └── figure_s01/
│               └── run_001/
│
├── docs/                                 # 科研文档
│   ├── plan/                             # 研究方案及阶段计划
│   ├── literature/                       # 文献调研与相关工作
│   ├── datasets/                         # 数据来源及数据集说明
│   ├── theory/                           # 数学理论与公式推导
│   ├── methods/                          # 算法设计与方法说明
│   ├── experiments/                      # 实验设计及阶段总结
│   └── reports/                          # 专项研究报告
│
└── manuscript/                           # 论文及投稿材料
    ├── templates/                        # 期刊及会议官方模板
    │   └── <journal_or_conference>/
    ├── paper/                            # 正式论文
    │   ├── main.tex                      # 论文主文件
    │   ├── references.bib                # 参考文献
    │   ├── sections/                     # 各章节正文
    │   │   ├── abstract.tex
    │   │   ├── introduction.tex
    │   │   ├── related_work.tex
    │   │   ├── methods.tex
    │   │   ├── experiments.tex
    │   │   ├── results.tex
    │   │   ├── discussion.tex
    │   │   └── conclusion.tex
    │   ├── figures/                      # 正文正式图件
    │   ├── tables/                       # 正文正式表格
    │   └── supplementary/                # 补充材料
    │       ├── supplementary.tex
    │       ├── figures/
    │       └── tables/
    ├── revisions/                        # 历次论文修订版本
    │   ├── revision_01/
    │   └── revision_02/
    ├── responses/                        # 审稿意见及回复
    │   └── round_01/
    └── submission/                       # 最终投稿材料
        └── <journal_or_conference>/
```

## 2. 统一的运行结果目录

`results/` 下的每个任务独立编号，首次运行使用 `run_001/`，后续独立运行依次使用 `run_002/`、`run_003/`。编号至少保留三位。论文复现和组图任务也遵循这一规则。

下方以模型实验为例。仅输出统计表格时，运行目录可只包含 `tables/`。

```text
run_001/
├── run.json                 # 本次实际使用的参数、数据来源及执行入口
├── checkpoints/             # 模型权重及训练检查点
│   ├── best.pt              # 按既定选择标准保存的最佳权重
│   └── last.pt              # 最近一次保存的检查点
├── predictions/             # 样本级预测结果
├── generated/               # 本次生成或模拟的数据
├── embeddings/              # 特征表示及嵌入
├── metrics/                 # 评价指标
├── tables/                  # 分析及汇总表格
├── figures/                 # 本次分析图件及绘图数据
└── training_history.csv     # 实际训练过程记录
```

- 从检查点继续同一次训练、为该次运行补充评价或重绘分析图时，沿用原运行目录。
- 重新独立执行实验或更改实验条件后重新运行时，在相应任务下使用下一个编号，保留既有结果。

## 3. 多折及多随机种子实验

同一次实验的不同随机种子和交叉验证折归入同一个 `run_001/`。先按随机种子分组，再按折分组。只有一个分组维度时，可仅保留相应层级。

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
├── predictions/             # 跨折或跨随机种子汇总的预测
├── metrics/                 # 汇总指标
├── tables/                  # 汇总表格
└── figures/                 # 汇总图件
```

各折的模型、预测和指标保存在对应折内。跨折或跨随机种子的汇总结果放在运行目录下。汇总时区分逐样本预测的平均值与各次评价指标的平均值。

## 4. 任务入口与输出位置

下表以各任务的首次运行为例。下载和预处理产生的可复用数据按数据集归档。

| 任务 | 执行入口所在目录 | 数据或结果目录 |
|---|---|---|
| 数据下载 | `scripts/download/<dataset_id>/` | `data/datasets/<dataset_id>/raw/` 和 `data/datasets/<dataset_id>/metadata/` |
| 数据预处理 | `scripts/preprocessing/<dataset_id>/` | `data/datasets/<dataset_id>/processed/` |
| 模拟数据生成 | `scripts/simulation/<simulation_name>/` | `results/simulation/<simulation_name>/run_001/` |
| 专项科学分析 | `scripts/analysis/<analysis_name>/` | `results/analysis/<analysis_name>/run_001/` |
| 正式模型实验 | `scripts/experiments/<experiment_name>/` | `results/experiments/<experiment_name>/run_001/` |
| 基线及方法比较 | `scripts/benchmarks/<benchmark_name>/` | `results/benchmarks/<benchmark_name>/run_001/` |
| 消融实验 | `scripts/ablation/<ablation_name>/` | `results/ablation/<ablation_name>/run_001/` |
| 独立验证 | `scripts/validation/<validation_name>/` | `results/validation/<validation_name>/run_001/` |
| 论文复现 | `external/<paper_id>/reproduction/` | `results/reproduction/<paper_id>/run_001/` |
| 正文组图 | `scripts/figures/figure_01/` | `results/figures/figure_01/run_001/` |
| 补充组图 | `scripts/figures/supplementary/figure_s01/` | `results/figures/supplementary/figure_s01/run_001/` |

例如，`patient_specificity` 独立验证任务的脚本、Notebook 和两次运行结果按同一名称对应。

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

## 5. 命名与归档规则

### 5.1 文件名与项目配置

- 自定义目录和文件名优先使用小写英文与下划线。保留 `AGENTS.md`、`.R`、数据库登录号、第三方原始文件名及软件要求的大小写。
- `readme.md` 说明研究目标、使用入口和当前进展。
- 构建 Python 包时使用 `pyproject.toml`。需要记录环境依赖时使用 `environment.yml`，项目独立环境按需放入 `.envs/`。

### 5.2 研究数据与运行产物

- `data/` 存放可跨任务复用的输入。固定模拟数据和真值放入 `data/simulation/`，单次实验生成的数据放入该次运行的 `generated/`。
- 固定样本划分放入 `data/splits/`。仅由某个训练折拟合的预处理参数随该折保存。
- 多个任务共用的外部预训练模型放入 `data/pretrained/`，本项目训练得到的权重放入相应运行或折的 `checkpoints/`。

### 5.3 第三方论文与复现

- 每篇论文在根目录 `external/` 下独立归档。`<paper_id>` 可使用 PMID、适合作为目录名的 DOI 或可明确识别论文的方法名。用 DOI 命名时将其中的 `/` 替换为 `_`，在复现说明中保留原始 DOI。
- 保留 `code/` 中作者仓库的原始结构。复现脚本、适配代码、配置和 Notebook 放入 `reproduction/`，在其中的 `readme.md` 记录来源、执行方式及与原研究的差异。
- 论文专用示例数据和作者权重分别放入该论文的 `data/` 和 `weights/`。已作为项目公共输入归档的材料直接引用现有路径。
- 复现结果统一放入 `results/reproduction/<paper_id>/run_001/` 等编号目录，与 `external/` 使用相同的论文标识。

### 5.4 图件与稿件

导出前按任务和实际运行编号确定最终目录。独立分析图直接写入来源运行的 `figures/`，例如 `results/analysis/<analysis_name>/run_001/figures/`。正式组图及配套绘图数据按图号写入 `results/figures/` 下对应的组图运行目录。

`manuscript/paper/` 收录稿件实际采用的正文、图表和补充材料。目录树以 LaTeX 稿件为例。
