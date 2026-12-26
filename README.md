# 教学讲义与期末复习 PDF 制作 Skill

**把课程资料、教材笔记和练习题库丢给 AI，说一句话，从结构拆解、原理精讲、矢量图解到实测代码、排版成书与逐页视觉验收一步到位。**

自己整理课程讲义或备考冲刺最折磨人的，从来不是缺素材——零散的文档、章节要点、编程示例堆在文件夹里，翻半天理不清轻重缓急；直接丢给普通对话框，AI 要么按章节平均摊薄成流水账提纲，要么编造分值、擅改标准表述、写出跑不通的代码，导出的 PDF 还常常跨页撕裂、满屏留白。

`teaching-handout` 把整套出版级中文讲义制作流水线打包成了可复用的 Skill：

> **建立证据与知识边界 → 梯度骨架设计 → 由浅入深精讲与矢量图解 → 实测代码 & 润色心法 → Typst / XeLaTeX 编译成书 → 逐页视觉验收**

- **日常教学 / 期末备考双模式**：平时做专题教程、自学讲义或实验指导默认按逆向教学设计展开；明确提出复习、备考或题库整理时，自动启用独立的复习分支（三档优先级作战图、原话红框、闭卷自测与错因回跳）。
- **Typst 首选 + XeLaTeX 兼容**：内置开箱即用的 Typst 出版级主题模板（`assets/theme.typ`）与 `scripts/handout.py` 一键建仓、锚点校验脚本；面对百页长篇讲义或已有 LaTeX 工程也能平滑采用 XeLaTeX。
- **单人直出，也支持跨模型接力**：事实正文（`*.typ`）、心法讲解（`prose.json`）与出处索引（`map.csv`）解耦存放，既可以单会话一次做完，也方便由代码模型搭骨架与实测、主笔模型精讲与润色。

---

## 怎么用？两分钟上手

> **前提**：使用支持本地文件读写与命令执行的 AI 助手（如 Codex、Antigravity、Claude Code 等），并具备 Python 3.9+、Typst 与 Poppler（`pdftotext` / `pdftoppm`）环境（选走 XeLaTeX 分支时需本地 TeX 发行版）。

### 第一步：安装 Skill（三选一）

**方式一：最省事，直接复制这句话发给你的 AI 助手**

```text
请读取 https://github.com/2258009564/teaching-handout ，按你支持的方式安装并使用这个 Skill，帮我把这批课程资料做成中文 PDF 讲义。
```

**方式二：命令行一行全局安装**（需 Node.js 22.20+，由 [Skills CLI](https://github.com/vercel-labs/skills) 提供）

```sh
npx skills add 2258009564/teaching-handout -g
```

**方式三：手动导入** — `git clone` 本仓库（或下载 ZIP 解压）到本地 Skills 目录，并让助手读取根目录下的 `SKILL.md`。

### 第二步：把学习资料放进同一个文件夹，随口提需求

装好之后，把课程笔记、教材参考、示例代码或练习题放到同一个目录里，直接发大白话即可：

- **日常教学 / 自学讲义**：
  > 用 `teaching-handout` 把这个目录里的数据库索引资料做成一份面向零基础同学的中文教学讲义 PDF，先给痛点对比和步骤拆解，再配独立迁移练习。
- **期末复习 / 专题精讲**（自动触发复习分支）：
  > 用 `teaching-handout` 按这个目录里的课程资料帮我做一份期末复习讲义 PDF：按核心度分清重点与次重点，代码全部实测跑通，关键概念原话完整保留，书末附闭卷自测和双向回跳索引。

助手会自动核对原始材料、规划不均衡的真实篇幅、绘制矢量图解、实测示例代码、运行检查脚本并逐页看图验收到终稿交付。

---

## 真实成果长这样

以下三份均为使用本套工作流制作完成的**不同课程真实成品 PDF**（覆盖 Typst 与 XeLaTeX 双引擎；*已对课程背景资料及来源信息做打码脱敏处理，保留原始排版*）：

### 1. 软件体系结构期末复习讲义（Typst · 32 页）
内置 Cover A · S3 对称三栏圆徽与 `Segoe Script` 原生矢量手写签名封面、可点击目录与三档优先级作战图、零基础痛点左右对比与内存堆叠指向矢量图、实测可运行 Java 代码与错配反例对比、B/S 三段因果导图 + 红色标准原话框（`#examcard`），以及书末两张挖空图闭卷自测：

![软件体系结构期末复习讲义真实成果：封面、目录、痛点对比与内存矢量图、实测 Java 代码、B/S 因果导图与红框、闭卷挖空自测，背景来源信息已打码](docs/images/showcase-architecture.png)

### 2. Python 期末复习讲义（XeLaTeX · 142 页）
面向系统复习的长篇编程精讲：极简封面、核心数据类型可变性与可哈希性全景图、分段函数曲线四联对比图、推导语法与二维矩阵保形/展平图解、NumPy 核心三维切片矢量图，以及考前 30 分钟一页式速查卡与深色编程骨架卡片：

![Python 期末复习讲义真实成果：封面、数据类型全景图、分段模型曲线图、推导式与 NumPy 彩色图解、考前速查卡，背景来源信息已打码](docs/images/showcase-python.png)

### 3. 软件质量保证与测试期末复习讲义（XeLaTeX · 29 页）
理论与设计题并重的工程课程讲义：四大质量模型表与 LaTeX 指标公式、CMM 五级演进阶梯与 18 个 KPA 彩色全景图、集成测试四大策略直观矢量图、因果图逻辑关系与约束符号图解，以及白盒测试 C 代码、程序流程图、双控制流图（CFG）与完整逻辑覆盖测试用例表：

![软件质量保证与测试期末复习讲义真实成果：封面、质量模型与公式、CMM 五级全景图、集成测试策略图、因果图及白盒控制流图与用例表，背景来源信息已打码](docs/images/showcase-sqa.png)

---

## 它能帮你省掉哪些麻烦？

| 以前自己整理 / 用普通 AI 写讲义的痛点 | 交给这个 Skill 之后 |
| --- | --- |
| **每章平均用力，重点和冷门一样长** | 先核验先修依赖与重点梯度，按核心度分配不均衡的真实篇幅：必考大题配图解、代码、反例与模板，低频或排除项绝不水字数。 |
| **一上来就堆术语定义，初学者看不懂** | 遵循 **痛点对比（`#compare`）→ 矢量图解 → 完整示范与步骤卡（`#stepcard`）→ 易错反例 → 独立迁移**，先把直觉讲透，再落到可复用的操作流水线。 |
| **AI 瞎编分值、偷改标准原话、代码跑不通** | 严格区分“原始材料确认 / 学科补充 / 待回查”；已确认标准原话进红框 `#examcard` 一字不漏；所有示例代码经目标编译器实测，原图笔误或编译问题也会如实标出并给修正对照。 |
| **知识点零散，复习完找不到原出处** | 全书建立稳定 ID 与双向超链接：点页眉随时回目录、点蓝色编号直达书末出处索引、自测参考答案附错因回跳链接。 |
| **导出 PDF 跨页撕裂、孤行留白、满屏乱码** | 落实出版级排印硬标准：封面独页、目录后强制换页、标题 `sticky: true` 防孤行、长表自动重复表头、禁绝全角空格 `U+3000`，并通过 `handout.py check` 与逐页渲染目视验收把关。 |
| **封面简陋，或者被塞进廉价 AI 插画** | 默认提供 Cover A · S3 暖白封面与对称圆徽落款：极简官方矢量徽标 + 可选个人圆形头像 + `Segoe Script` 原生矢量手写签名，任意更换模型名或署名都清晰锐利、无需切图。 |

---

## 单人直出与跨模型协作，隐私全留本地

- **怎么协作都顺手**：你可以在单个 AI 会话里一气呵成生成终稿 PDF；也可以按 [references/agy.md](references/agy.md) 分段接力——先由代码模型（如 `Codex 6.3 Astra`）梳理资料、实测代码并搭好源码骨架与 `map.csv`，再交由主笔模型（如 `Gemini Neon`）深度精讲、补齐矢量图与 `prose.json` 心法，最后统一编译验收。
- **个人文件只留本机**：你的头像图片、可选自定义手签以及课程学习资料都保存在你自己的工作区或本机图片目录里。本公开仓库**不包含**任何个人头像、私人手签图或课程内部材料，默认署名占位为 `Your Name`，开箱即可安全复用或二次分享。

---

## 进阶说明：环境依赖、封面定制与自检命令

普通同学看到这里已经可以直接安装使用。如果你想了解本地依赖、定制封面个人头像与署名，或直接调用模板与自检脚本，点开下方折叠项即可：

<details>
<summary><strong>📦 运行环境与双引擎选型</strong></summary>

| 组件 | 用途与说明 |
| --- | --- |
| **Python 3.9+** | 运行 `scripts/handout.py`（仅用标准库，零额外 `pip` 依赖）。 |
| **Typst（默认首选）** | 编译新建中文教学讲义与期末复习工程，原生读取 `prose.json` 与 `map.csv`，单次编译即收敛页码与双向锚点。 |
| **Poppler（`pdftotext` / `pdftoppm`）** | 供 `handout.py check` 校验终稿 PDF 文本完整落页、无乱码/占位符，并导出逐页 PNG 供视觉巡检。 |
| **XeLaTeX（可选）** | 当已有成熟 `.tex` 工程、复杂 TikZ 绘图或需沿用既有 LaTeX 样式时启用，执行同等的编译、交叉引用与逐页视觉验收标准。 |
| **推荐中文字体** | Windows 开箱验证组合：封面 `STZhongsong`（华文中宋）+ `Segoe Script`（回退 `Monotype Corsiva`）；正文 `Noto Serif` / `STSong` / `SimSun`；标题 `Microsoft YaHei` / `Noto Sans`；代码 `Consolas`。跨平台可在 `assets/theme.typ` 顶部一键替换字体族。 |

</details>

<details>
<summary><strong>🎨 封面三栏个性化配置：署名、圆形头像与可选手签插槽</strong></summary>

内置的 Cover A · S3 封面默认采用 **三枚 `9.2mm` 等径圆徽 + 原生矢量手写体 `Segoe Script`（`14.4pt`、`#102438`）**（仓库仅保留轻量矢量徽标 `mark_openai.svg` 与 `mark_gemini.svg`，无需维护栅格手签图片），也可按实际参与人数精简 `credits` 元组为单栏或双栏。

```powershell
# 基础用法（默认原生矢量手写签名，开箱即用）
python scripts/handout.py init "工作区/讲义源码" --by "Your Name"

# 附带个人圆形头像与自定义代码模型名（建议将常用头像放在本机 Pictures 目录方便复用）
python scripts/handout.py init "工作区/讲义源码" `
  --by "Your Name" `
  --avatar "path/to/your-avatar.jpg" `
  --codex-model "Codex 6.3 Astra"

# 如确需使用自制透明手签 PNG / SVG，也可通过 --sig 启用可选插槽
python scripts/handout.py init "工作区/讲义源码" --by "Your Name" --sig "path/to/your-sig.png"
```

详见 [references/layout.md](references/layout.md)。

</details>

<details>
<summary><strong>🛠️ 模板组件速查、仓库结构与自检命令</strong></summary>

```text
teaching-handout/
├── SKILL.md                  # 技能主规则入口
├── agents/openai.yaml        # 宿主展示元数据
├── assets/                   # Typst 默认开箱模板、主题组件与官方极简矢量徽标
│   ├── theme.typ             # #cover / #contents / #partban / #unit / #compare / #examcard / #stepcard / #prose 等
│   ├── main.typ              # 可直接编译的最小教学讲义示例工程
│   ├── map.csv               # 主题 ID、出处与写作任务映射表
│   ├── prose.json            # 纯中文心法讲解数据文件
│   ├── mark_openai.svg       # 官方极简矢量徽标
│   └── mark_gemini.svg       # 官方极简矢量徽标
├── references/               # 分支与规范细则（教学 / 复习 / 排版 / 协作）
├── scripts/handout.py        # 工程初始化（init）、源码预检（lint）与终稿验收（check）
└── docs/images/              # README 真实成果展示图（背景资料已打码脱敏）
```

**常用自检命令**：

```powershell
# 1. 初始化空工程
python scripts/handout.py init "工作区/讲义源码" --by "Your Name"

# 2. 源码阶段预检（检查 ID 唯一、引用资源、锚点与禁用 U+3000 空格，不编译 PDF）
python scripts/handout.py lint "工作区/讲义源码"

# 3. 终稿编译与全量验收（校验双向标签、prose.json 完整落页、无乱码/泄漏词，并渲染预览图到工作区外）
python scripts/handout.py check "工作区/讲义源码" --final --output "工作区/讲义.pdf" --render "临时目录/预览"
```

</details>

---

## 继续阅读与开源协议

- 完整规则入口：[SKILL.md](SKILL.md) · 日常教学设计：[teaching.md](references/teaching.md) · 期末复习分支：[review.md](references/review.md) · 排版引擎与组件：[layout.md](references/layout.md) · 跨模型协作：[agy.md](references/agy.md)
- 本项目基于 [MIT License](LICENSE) 开源。欢迎带着真实课程排版案例、组件改进或可复现的问题提 Issue / PR（提交前请确认已清除个人隐私与课程背景资料）。
