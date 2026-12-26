# 排版引擎、组件库与视觉排印规范

## 1 引擎选择

- **优先 Typst**：新建中文教学讲义、期末复习讲义、需要 JSON/CSV 数据驱动或频繁增删改稿的项目，一律首选 Typst。原生读入 `prose.json`、`map.csv` 与外部源码文件，目录与双向页码单次编译即收敛，速度极快。
- **沿用 XeLaTeX**：仅当已有成熟 `.tex` 宏包体系、复杂 TikZ 绘图或用户明确要求维护 LaTeX 工程时沿用 XeLaTeX，并执行同等交叉引用、缺字、Overfull 与视觉检查。

## 2 视觉体系与默认字体（Windows 本机已验证）

- **版心与色彩**：A4 纸张，左右页边距 `15mm`，上 `18.5mm`、下 `16.5mm`。封面暖白 `#fcfbf7` + 海军蓝 `#102438` 顶栏 + 青绿 `#0e7769` 底边；正文主色海军蓝 `#16324f`、强调青 `#0e7769`、辅助蓝 `#1d61a7`、必背红 `#9f2b2b`、警示琥珀 `#995010`。同一信息只强调一次，不堆叠刺眼高饱和色块。
- **字体配对**：
  - 封面主副标题：`STZhongsong`（华文中宋，34pt / 24pt）
  - 封面签名：`Segoe Script`（`14.4pt`、`#102438`，原生矢量手写体，回退 `Monotype Corsiva` / `Noto Serif`）
  - 正文：`Noto Serif` + `STSong` / `SimSun`（`10.0pt`，行距 `0.66em`，段距 `0.56em`）
  - 标题与界面标签：`Microsoft YaHei` + `Noto Sans`
  - 代码：`Consolas` + `Microsoft YaHei`（块代码 `8.7pt`）

## 3 封面三栏对称圆徽规范（Cover A · 方案 S3）

`cover(...)` 组件位于 `assets/theme.typ`，默认参数如下：

```typst
#cover(
  "课程名", "版次", "ENGLISH HEADER", "一句讲清解决什么问题", "三大核心卖点  /  分隔",
  avatar: none,         // 可选：本机头像副本 "avatar.jpg" / "avatar.png"
  series: "教学讲义",   // 复习分支改 "期末复习讲义"
  by: "Your Name",
  role: "内容核验与本人校对",
  credits: (
    ("Codex 6.3 Astra", "代码实测与工程骨架", "mark_openai.svg"),
    ("Gemini Neon", "深度精讲、图解与润色", "mark_gemini.svg"),
  ),
)
```

- 每个徽标位统一 `9.2mm` 正圆外框：`.svg` 自动渲染为白底居中极简几何徽标（`5.2mm`），`.jpg`/`.png` 自动渲染为双圈裁切圆形头像；签名默认采用原生矢量手写体 `Segoe Script`（`14.4pt`、`#102438`），任意更换模型名或作者名都能保持高清锐利且无需切图。
- 单人或双人制作时，可直接传 `credits: ()` 或仅传一项，网格自动按列数均分；省略圆徽路径时自动回退为纯排印签名。

### 个人头像与可选自定义手签图配置

1. **配置圆形头像**：在初始化工程时传入 `--avatar "path/to/your-avatar.jpg"`（建议将常用头像放在本机 `Pictures` 目录，方便助手查找复用），脚本会自动复制为工程内的 `avatar.jpg` / `avatar.png` 并居中裁切为双圈圆徽。
2. **自定义透明手签图（可选插槽）**：默认 `Segoe Script` 矢量手写体已经开箱即用；如确需替换成个人手写墨迹图，`cover(...)` 仍保留右栏 `sig` 参数与 `credits` 每项的可选第 4 元素（支持透明 PNG / SVG，深蓝墨迹 `#102438`），可在 `init` 时通过 `--sig "path/to/your-sig.png"` 注入。

## 4 主题组件速查（`assets/theme.typ`）

| 组件 | 用途 | 分页行为 |
|---|---|---|
| `#badge("S"\|"A"\|"B"\|"R")` | 三档优先级徽章（`★★★ 核心必考` / `★★ 高频考点` / `★ 零基础地基` / `○ 备查 · 上次已考`） | 内联 |
| `#partban(num, title, desc)` | 篇首大分隔横幅，之后首个 `#unit` 必须传 `brk: false` | 前换页 |
| `#unit(title, id, tier, brk)` | 一级深蓝通栏章节标题，支持锚点 `<id>` 与优先级徽章 | 默认前换页 |
| `#sec[...]` | 二级青色竖线小节标题，`sticky: true` 防孤行 | 跟随下文 |
| `#boxnote(title, body, kind)` | 短提示框（`key` / `warn` / `task` / `exam` / `think`） | `breakable: false` |
| `#examcard(title, body)` | 考场标准原话/长答案红框，防长段整块跳页留大白 | `breakable: true` |
| `#stepcard(num, title, body)` | 编号蓝框步骤卡（如五步翻译流水线） | `breakable: false` |
| `#compare(lt, lb, rt, rb)` | 左右双栏痛点/正反例对比卡 | `breakable: false` |
| `#tab(cols, headers, ..rows)` | 斑马纹细线表，自动重复表头（`table.header`） | 自然跨页 |
| `#code(body, lang, size)` | 浅蓝底等宽代码块，行长先换行再微调字号 | `breakable: false` |
| `#flow(..nodes)` | 横向步骤流程图（青色箭头串联） | 单行自适应 |
| `#source(id, where, what, tier)` | 章节顶部蓝标出处条，点击直达书末 `<src-id>` | 单行 |
| `#prose(entries, id)` | “举一反三 · 本节心法”卡片，读取 `prose.json` | `breakable: false` |

## 5 排印与视觉巡检清单（逐页核查）

1. **目录后必须换页**：封面第 1 页，目录独占第 2 页（或第 2–3 页），正文第 01 节起新页。
2. **零孤行与零半空页**：没有“只有标题没有正文”的页底，没有“只有 `#partban` 没正文”的空页，没有只剩 2–4 行散尾的尾巴页；图文并排时优先用 `grid` 双栏收紧高度，而非强缩到字小看不清。
3. **矢量图优先**：技术原理图、内存图、架构对比图用 SVG 矢量绘制，字号保证纸面清晰、无文字压线、无乱码方块；原始拍照或课堂截图需裁白边并控制宽度。
4. **洁净字符与零泄露**：正文和 `prose.json` 禁用 `U+3000` 全角空格；正文不出现 `TODO`、`FIXME`、`undefined`、内部工作流/工具代号或交接用语。
