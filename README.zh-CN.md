# SciAgentLingo

[English](README.md) · **简体中文**

**SciAgentLingo 是一套建立在 AI Agent 之上的科研协作语言系统。** 你用自然语言描述研究问题，用简短的指令约定双方的角色、操作顺序和交付形式。

```text
PI RS WR MD ZP 汇总独立验证中各队列的患者数和准确率。
```

| `PI` | `RS` | `WR MD` | `ZP` |
| :--- | :--- | :--- | :--- |
| 你是课题负责人，Agent 是研究人员 | 读取并汇报已保存的结果 | 写入 Markdown 文件 | 打包为 ZIP |

只想在对话里看结果时，把开头的指令缩短为 `PI RS`，后面的研究问题保持不变。

[语言规则](#语言规则) · [试用示例](#试用示例) · [安装](#安装) · [指南与清单](#指南与清单) · [配套脚本](#配套脚本) · [MIT 许可](LICENSE)

## 语言规则

SciAgentLingo 用 [AGENTS.zh-CN.md](AGENTS.zh-CN.md) 定义词汇和组合规则。Agent 结合当前对话和项目约定理解指令，调用可用工具完成任务。本仓库提供面向 Codex 的配置和示例。

### 角色决定双方的分工

角色代号表示**你的身份**。同一段论文，作者可以请 Agent 评审，审稿人也可以让 Agent 模拟作者答辩。

| 代号 | 你的身份 | Agent 身份 | 消息示例 |
| --- | --- | --- | --- |
| `AU` | 论文作者 | 审稿人 | `AU 审查这段方法里的样本划分。` |
| `RV` | 审稿人 | 论文作者 | `RV 为什么同一患者的样本必须分到同一折？` |
| `PI` | 课题负责人 | 研究人员 | `PI RS 汇报每一折的患者数和阳性比例。` |
| `AD` | 算法设计者 | 算法工程师 | `AD CK 核查代码中划分训练集和验证集的逻辑。` |

角色只在当前消息生效。下一条消息可以换角色，也可以省略角色代号，沿用当前讨论对象继续普通对话。

### 指令按顺序组合

大写指令放在消息开头，用空格连接。Agent 从左到右处理指令，后一步默认使用前一步的结果。把自然语言说明放在末尾，可以指定对象、条件和文件名。

| 消息 | 执行范围 |
| --- | --- |
| `AD CK` | 只读核查当前算法与代码，指出问题位置 |
| `AD CK PL` | 核查后提出修改方案，等待确认 |
| `AD DO 只修改划分函数，保持评价指标不变。` | 按已确认的方案修改指定函数 |
| `AD PC CC` | 对照展示伪代码与实际核心代码 |
| `AT RD coding_guide.zh-CN.md` | 以 `resources/` 为默认目录，读取代码指南 |

单发 `MD` 会在对话中显示上一条答复的 Markdown 源文。`WR MD report.md` 会把当前内容写入文件，`WR MD ZP` 会在写入后继续打包。

[指令表](AGENTS.zh-CN.md#7-快捷指令)收录了 4 个角色指令、13 个通用指令和 8 个文件指令，共 25 个。组合指令沿用每一步的授权范围。编写训练代码后，启动训练仍需明确授权。

## 试用示例

准确率的分母取决于项目约定。这个例子用三条模拟记录，演示 Agent 如何结合项目定义和子项目阈值检查计算。用 Codex 打开仓库根目录，在新会话中发送以下内容，无需安装 Python 或 R。

```text
AD CK 请用中文回答。读取 examples/study/AGENTS.zh-CN.md 和 examples/study/scripts/validation/AGENTS.zh-CN.md。
患者 A 的真实标签为 1，两个样本的分数分别为 0.25 和 0.75。
患者 B 的真实标签为 0，一个样本的分数为 0.25。
请核查下面的计算是否符合独立验证约定，写出分子、分母和准确率。
accuracy = mean((sample_score >= 0.50) == label)
```

<details>
<summary>查看预期判断</summary>

这行代码按样本计数，三条记录中有两条分类正确，得到 2/3。项目约定按患者评价，同一患者的样本先取平均值。

| 患者 | 平均分 | 预测类别 | 真实类别 |
| --- | ---: | ---: | ---: |
| A | 0.50 | 1 | 1 |
| B | 0.25 | 0 | 0 |

阈值包含等号，患者 A 的 0.50 归为阳性。两名患者的预测都正确，患者级准确率为 **2/2（100%）**。

</details>

## 安装

仓库默认使用英文。安装中文版时，将 [AGENTS.zh-CN.md](AGENTS.zh-CN.md) 复制到目标位置并命名为 `AGENTS.md`，同时复制完整的 [resources/](resources/) 目录。两种语言共用同一套脚本。

| 使用范围 | 放置位置 | 项目特有规则 |
| --- | --- | --- |
| 单个项目 | 目标项目根目录 | 合并到根目录的 `AGENTS.md`，子目录只补充局部约定 |
| 全部项目 | Codex 主目录，默认为 `~/.codex/`，设置了 `CODEX_HOME` 时使用该目录 | 在各项目根目录单独维护 `AGENTS.md` |

手动安装时，把本仓库的 [LICENSE](LICENSE) 一并复制到目标目录的 `resources/` 下，保留目标项目原有的许可证。已有同名文件时，先比较内容，保留自己的项目参数和授权范围。

下面的 Bash 命令适用于首次全局安装，在本仓库根目录运行。目标位置已有配置时，命令会停止复制。

```bash
(
  set -eu
  dest="${CODEX_HOME:-$HOME/.codex}"
  for item in AGENTS.md AGENTS.override.md resources; do
    if [ -e "$dest/$item" ] || [ -L "$dest/$item" ]; then
      printf '已有配置，请手动合并 %s\n' "$dest/$item" >&2
      exit 1
    fi
  done
  mkdir -p "$dest"
  cp -R resources "$dest/"
  cp LICENSE "$dest/resources/LICENSE"
  cp AGENTS.zh-CN.md "$dest/AGENTS.md"
)
```

复制后，在研究项目目录开启新会话。输入 `AT LS` 即可列出 `resources/` 下的文件。`AT` 只在当前消息中指定资源目录。全局配置备份需单独启用并指定目标目录。

### 项目与子项目

示例中的[项目约定](examples/study/AGENTS.zh-CN.md)定义患者、样本和评分方式，[子项目约定](examples/study/scripts/validation/AGENTS.zh-CN.md)只补充独立验证的阈值和评价指标。使用中文示例时，将每个目录中的 `AGENTS.zh-CN.md` 复制为该目录的 `AGENTS.md`，再根据自己的研究设计调整内容。

Codex 启动时先读取全局指令，再从项目根目录逐层读取到工作目录。同一目录中的 `AGENTS.override.md` 优先，更靠近工作目录的指令可覆盖上层规则。本项目把“以全局为准”作为维护约定，遇到冲突时在子目录消除重复或冲突的规定。详见 [OpenAI 的 AGENTS.md 加载说明](https://learn.chatgpt.com/docs/agent-configuration/agents-md)。

## 指南与清单

Agent 根据任务读取相应文档。编写绘图代码时，同时读取代码指南和绘图指南。

| 文件 | 内容 |
| --- | --- |
| [科研代码指南](resources/coding_guide.zh-CN.md) | 代码复用、冗余控制、Python、R、Shell、Notebook 和结果展示 |
| [科研绘图指南](resources/plotting_guide.zh-CN.md) | 图型选择、数据面板、方法图、组图与导出 |
| [科研项目目录规范](resources/project_structure.zh-CN.md) | 数据、源码、第三方复现材料与编号实验目录 |
| [防御话术与冗余表达禁用清单](resources/phrases_to_avoid.zh-CN.md) | 11 组、60 类、240 种典型表述 |

## 配套脚本

使用角色和组合指令无需安装额外软件包。调用脚本时，按任务在目标项目的运行环境中准备依赖。

| 文件 | 用途 | 依赖 |
| --- | --- | --- |
| [execute_notebook.py](resources/script/execute_notebook.py) | 用新 Jupyter 内核执行 Notebook，逐个单元原位保存。`--cells` 从 0 编号 | Python、`nbclient`、`nbformat` 和目标内核 |
| [run_r_notebook.R](resources/script/run_r_notebook.R) | 在新 R 会话中执行 Notebook，默认在结束时原位保存。`--first-cell` 从 1 编号 | R、`jsonlite`，嵌入 PNG 时用 `base64enc` |
| [r_figure_components.R](resources/script/r_figure_components.R) | 用 `source()` 载入，导出整图或拆分面板、图例和色条 | R、`ggplot2`、`ragg`，拆分时用 `cowplot`、`gtable` |
| [ppt_figure_assembly.py](resources/script/ppt_figure_assembly.py) | 导入函数，排布 PNG 面板、可编辑图注和幻灯片备注 | Python、`python-pptx`、`Pillow` |
| [run_direct.sh](resources/script/run_direct.sh) | 在子进程中清除代理变量。`--dns` 临时指定解析器，`--tuna` 选择清华镜像并使用配套 [condarc](resources/script/condarc) | Bash，`--dns` 还需 Linux 和 `bwrap` |

两个 Notebook 脚本的单元编号都包含 Markdown 单元，指定部分单元时要包含其依赖。脚本会执行文件中的代码并写回源文件，请选用可信的 Notebook。命令行脚本的参数可通过 `--help` 查看。

## 开源许可

本项目的原创提示词、指南、示例和脚本采用 [MIT 许可证](LICENSE)。允许使用、修改、再分发和商用。复制全部或实质性部分时，须保留版权声明和许可声明。第三方资料和依赖遵循各自的许可条款。
