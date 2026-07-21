# Resume Template (Demo)

公开可参考的双语 LaTeX 简历模板。仓库中的简历内容为**虚构示例**（主人公是一只小猫：就读捕鼠培训班，工作是看管狗狗），仅用于展示版式与用法，不含真实个人信息。

模板基于 [hijiangtao/resume](https://github.com/hijiangtao/resume) 深度定制，版式对齐 `example/` 中的参考底板。

> 若你 fork 自用：请把 `zh_CN/resume.tex` 与 `en/resume.tex` 换成你自己的内容后重新编译。

## 项目结构

```
├── zh_CN/                      # 中文简历
│   ├── resume.tex
│   └── resume.pdf
├── en/                         # 英文简历
│   ├── resume.tex
│   └── resume.pdf
├── template/                   # 共享版式引擎（勿在语言目录里复制）
│   ├── resume.cls              # 字号/行距/边距/间距/宏
│   ├── zh_CN-Adobefonts_*.sty  # 中文字体
│   ├── linespacing_fix.sty
│   └── fontawesome.sty
├── fonts/                      # 随仓库字体（Adobe 宋/黑/楷、FontAwesome）
├── example/                    # 版面参考底板 PDF
├── LAYOUT_TUNING.md            # 版面参数说明（改版式先读这个）
├── build.sh / Makefile
└── README.md / LICENSE
```

## 编译

需要 TeX Live（XeLaTeX）。在仓库根目录执行：

```bash
./build.sh        # 编译中英两份
./build.sh zh     # 只编译中文 → zh_CN/resume.pdf
./build.sh en     # 只编译英文 → en/resume.pdf
./build.sh clean  # 清理中间产物（保留 PDF）
```

也可在对应语言目录内编译：

```bash
cd zh_CN
# Windows TeX Live 用分号；Linux/macOS 用冒号
export TEXINPUTS=".;../template//;"    # Windows
# export TEXINPUTS=".:../template//:"  # Unix
xelatex ./resume.tex   # 跑两遍
```

IDE（如 TeXstudio / VS Code LaTeX Workshop）请把工作目录设为 `zh_CN/` 或 `en/`，并配置 `TEXINPUTS` 包含 `../template//`（Windows 用 `;` 分隔）。

## 字体方案

中文简历在 `zh_CN/resume.tex` 里切换：

- `\documentclass[kai]{resume}`（默认）：全文华文楷体（STKaiti），与参考底板一致
- `\documentclass[song]{resume}`：宋体正文 + 黑体加粗 + Times 西文

英文简历固定 `[song]`（Times New Roman）。

## 调节版式

字号、行距、页边距、各级间距的当前值与底板实测基准，见 [LAYOUT_TUNING.md](./LAYOUT_TUNING.md)。

- 中英共同版式 → 改 `template/resume.cls`
- 仅英文疏密 → 改 `en/resume.tex` 顶部覆写
- 仅中文内容 → 改 `zh_CN/resume.tex`

## License

[MIT](./LICENSE)，随附版权字体不适用该协议。
