# 简历版面设置说明（供后续调节参考）

本文档记录当前简历模板的全部版面设定、各参数的调节位置、参考底板的实测数据，以及尚未做的改进项。目标是让后续维护者（或 AI 模型）能快速、准确地调节版面而不必重新逆向工程。

## 1. 文件结构

| 路径 | 作用 |
|---|---|
| `zh_CN/resume.tex` | 中文简历正文 |
| `en/resume.tex` | 英文简历正文（Times New Roman） |
| `template/resume.cls` | 文档类：所有版面参数（字号、行距、边距、间距）都在这里 |
| `template/zh_CN-Adobefonts_external.sty` | 中文字体定义（`../fonts` + 系统 STKaiti） |
| `template/zh_CN-Adobefonts_internal.sty` | 备用：系统安装的 Adobe 字体 |
| `template/linespacing_fix.sty` | 修复 setspace 的 spacing 环境多余空隙 |
| `template/fontawesome.sty` + `fonts/fontawesome-webfont.ttf` | 图标宏（正文当前未使用，`resume.cls` 仍加载） |
| `fonts/zh_CN-Adobe/` | Adobe 宋/黑/楷（song 方案及 kai 的非楷字族） |
| `example/底板 中金量化版.pdf` | 版面参考底板（下文"底板"），所有间距数值以它为准 |

编译约定：在 `zh_CN/` 或 `en/` 目录下跑 `xelatex ./resume.tex`，并通过 `TEXINPUTS` 找到 `template/`（推荐直接用根目录 `./build.sh`）。Windows TeX Live 的路径分隔符是 `;`，Unix 是 `:`。字体 `Path` 相对语言目录写为 `../fonts/...`。

历史清理：原仓库携带的 `fonts/Main/`（Fontin、TeX Gyre Termes，无任何引用）、`resume.preview.png`、误提交的 `.swp` 已删除，需要时可从 git 历史找回。

## 2. 字体方案（resume.cls 类选项）

- `\documentclass[kai]{resume}`（默认）：全文 STKaiti（华文楷体），中西文统一，与底板一致。STKaiti 无粗体/斜体字重，用 `AutoFakeBold=2.0` / `AutoFakeSlant=0.2` 模拟。
- `\documentclass[song]{resume}`：中文宋体（AdobeSongStd）+ 加粗切黑体（AdobeHeiti，真字重）+ 西文 Times New Roman。传统保守风格。
- 英文简历必须用 `song` 选项：`kai` 模式会引用 `\kaishu`（定义在中文 sty 里），英文文档不加载该 sty 会报错；`song` 模式西文即 Times New Roman。

CJK 字族切换由 `\resume@cjkfamily` 统一控制（`kai` = `\kaishu`，`song` = 空），正文 tex 中**不要**再写全局 `\kaishu`。

## 3. 关键版面参数（全部在 template/resume.cls）

底板实测方法见第 4 节。当前值已按底板校准：

| 参数 | 位置（搜索关键字） | 当前值 | 底板实测值 |
|---|---|---|---|
| 正文字号/行高 | `\resume@bodyfont` | 10.5pt / 11pt | 10.5pt 字号，段内行距 10.5pt（实排）|
| 节标题字号 | `\resume@sectionfont` | 12pt / 14pt | 接近 |
| 姓名字号 | `\resume@namefont` | 16pt / 18pt | 姓名行高约 21.5pt |
| 页边距 | `geometry` | 左右 0.5in，上下 0.4in | 左边距实测 36.8pt ≈ 0.51in |
| bullet 间距 | `\setlist[itemize]` 的 `itemsep` | 1.7pt | 条目间距 12.7pt − 行高 11pt ≈ 1.7pt |
| 列表前后距 | `topsep` | 1.7pt | 同上节奏 |
| 悬挂缩进 | `leftmargin` | 1.4em | 底板 bullet 缩进 51.8−36.8 = 15pt ≈ 1.4em |
| 节标题前/后距 | `\titlespacing*{\section}` | 7pt / 4pt | 节标题前 18.8pt 间隙（含行高） |
| 经历条目前/后距 | `\datedsubsection` 内 `\vspace` | 1.7pt / 1.7pt | 条目标题与上下文间隙 |
| 标题防孤行 | `\Needspace*{5\baselineskip}` | 5 行 | 防止公司/项目标题落在页尾 |

其他约定：

- `\parindent` 全局为 0；不要用空行制造段距，间距一律走上表参数。
- `\contactInfo` 分隔符为 `\textbar`（竖线），与底板一致。
- 页码已用 `\pagenumbering{gobble}` 关闭。
- `hyperref`（`hidelinks`）在 tex 里加载，邮箱是 mailto 链接，外观无变化。

## 4. 版面度量与验证方法（重要）

调整间距前后，务必用实测对比而不是目测：

```bash
# 推荐：在仓库根目录
./build.sh zh

# 提取每行文字坐标做定量对比（注意用 texlive 的 pdftotext，PATH 里另有一个旧版 Xpdf 不支持 -bbox-layout）
/d/texlive/2026/bin/windows/pdftotext -bbox-layout zh_CN/resume.pdf out.xml
pdftoppm -png -r 110 zh_CN/resume.pdf out
```

由 `out.xml` 可计算：

- **真实字号**：取纯汉字的 `<word>`，`(xMax−xMin)/字数` 即字号（汉字均为一个 em 宽）。不要用 line 的 `yMax−yMin`（受字体 ascent/descent 元数据影响，Word 与 XeTeX 产出不可比）。
- **行距**：相邻 line 的 `yMin` 差。注意区分"段内行距"（同一 bullet 内折行）与"条目间距"（bullet 之间），两者不同（底板：10.5pt vs 12.7pt）。

底板（`example/底板 中金量化版.pdf`）实测基准：字号 10.5pt；段内行距 10.5pt；bullet 间 12.7pt；节标题前间隙 18.8pt；左边距 36.8pt；页面排到底部 806pt（A4 高 842pt）。

## 5. 历史坑（不要重蹈）

- `\LoadClass[3pt]{extarticle}` 曾用非法字号选项，已改为 10pt。
- 旧版 `\setlist[itemize]{wide=0pt}` 取消了悬挂缩进，折行顶格非常难看，勿恢复。
- 行距曾被误测为 13pt：那是把 bullet 间距（12.7pt）当成了段内行距。段内实为 10.5pt 实排。
- 仓库曾是浅克隆（shallow clone）导致 push 失败，现已重建为单根提交历史。
- 子目录编译时必须设置 `TEXINPUTS=.../template//:`，且字体 Path 相对语言目录为 `../fonts/`，不要改回根目录相对路径。

## 6. 后续改进空间

- **song 方案未按底板校准**：宋体方案的间距沿用 kai 的参数，若正式启用需单独核对（宋体字面略小，观感可能偏松）。
- **措辞待改（内容层面，需作者确认）**："提高样本期年利率1.5%"宜为"年化收益率"；"MAE提升3倍"对误差指标表述歧义（应为"降低至约 1/3"）；"2024年09月 - 2024年09月"可简写为单月。
- **实习顺序**：目前按底板正序排（东北证券在前）；简历惯例是倒序（在职的红墙泰和在前），可考虑调换。
- **一页余量**：当前中文版恰好一页。若将来内容增加，可用的压缩杠杆依次为：身份行（第一作者/队长等）并入标题行（省约 6 行）→ 删物理竞赛条目（省 3 行）→ 段内行高 11pt→10.5pt（贴近底板极限，楷体笔画会开始贴近）。
- **fontawesome 依赖**：正文没有用到图标，若想进一步精简可从 `resume.cls` 移除 `\RequirePackage{fontawesome}` 并删除相关文件。
- **英文版排版**：英文版在 `en/resume.tex` 预置里覆写了若干参数以压进一页（勿在 cls 里改，以免影响中文版）：正文 10pt/12pt（英文简历标准字号；拉丁文有升降部，不能像中文一样 11pt 实排）；边距 左右 0.45in、上 0.38in、下 0.35in；bullet 间距 1.2pt。身份行（Intern/Team Leader 等）以斜体并入标题行而非单独占行；物理竞赛条目只保留标题行。若内容继续增加，下一步压缩手段是精简 bullet 文字（英文叙述可压缩空间大）。
