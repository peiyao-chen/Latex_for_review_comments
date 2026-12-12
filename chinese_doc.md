[English](README.md) | 中文

# ReplyTeX：简洁版论文审稿回复模板

本项目 fork 自 [NeuroDong/Latex_for_review_comments](https://github.com/NeuroDong/Latex_for_review_comments)，上游项目基于 [Journal-Response-Letter-Template-Latex](https://github.com/shellywhen/Journal-Response-Letter-Template-Latex) 修改。感谢原作者及上游维护者提供的模板与后续改进。

本分支保留审稿意见框、作者回复、修改内容摘录及按审稿人组织参考文献等功能，主要简化回复信的结构和排版。

## 本分支的修改

- 标题、稿件编号、论文标题和开头致信连续排版，取消独立标题页与目录。
- 使用两列无边框表格对齐稿件信息，长论文标题的续行与标题内容对齐。
- 开头致信、作者回复和链接统一使用蓝色 `#2050D0`，`Response:` 顶格排版。
- 回复章节标题采用 14 磅、加粗、小型大写及下划线样式，标题文字可以自由填写。
- 页首主标题 `Response Letter` 使用开源的 TeX Gyre Heros Bold，风格接近 Helvetica/Arial；如需更接近 Arial Black，也可以替换 `\\lettertitlefont` 的字体文件。
- 支持三种字体预设：`termes`（默认）、`cm`（Computer Modern/Latin Modern）和 `xits`；每种预设会同时选择相应的 Unicode 数学字体。代码统一使用 Latin Modern Mono。
- `changes` 内图表注采用 11 磅 IEEE 风格：图注左对齐，表注居中并使用小型大写。
- 图表编号可以沿用修改稿中的任意编号，不影响自动编号计数器，并支持交叉引用。
- 代码和 algorithmic 伪代码使用 11 磅等宽字体；移除示例代码多余的整体缩进，缩小伪代码的层级缩进。

## 文件结构

- `reviewresponse.sty`：字体、颜色、信件标题、回复章节标题、意见与回复环境，以及修改内容的图表注。
- `review_response.tex`：主文档、页面布局、参考文献及代码和伪代码设置。
- `cover_letter.tex`：开头致信。
- `Reviewers/`：编辑和审稿人的意见与回复。
- [编译预览](output/pdf/review_response.pdf)。

## 编译方式

使用 **XeLaTeX 或 LuaLaTeX**。默认 `font=termes` 使用 TeX Gyre Termes 及 TeX Gyre Termes Math；TeX Live 已包含这些字体，代码使用 Latin Modern Mono。编译顺序为 LaTeX、Biber、两次 LaTeX，例如：

```sh
xelatex review_response.tex
biber review_response
xelatex review_response.tex
xelatex review_response.tex
```

样式文件会加载 `fontspec` 和 `unicode-math`。迁移旧文档时，请移除 `fourier`、`fontenc` 和 `bm` 等旧字体设置；数学粗体使用 `\symbf{...}`。

## 稿件信息与自定义标题

在宏包的 `manuscript` 参数中填写稿件编号，通过 `\title{...}` 填写论文标题。`\author` 仍可保存作者信息，但简洁版页首不显示作者列表。

标题命令只对传入的文字应用统一样式，例如：

```latex
\responseheading{Response to Associate Editor and Track Editor}
```

原有快捷命令仍然可用，也可为编辑标题传入完整的自定义文字：

```latex
\editor
\AssociateEditor
\AssociateEditor[Response to Associate Editor and Track Editor]
\reviewer
```

`\AssociateEditor` 还会重置对应的意见计数器；`\reviewer` 会递增审稿人编号，并重置该审稿人的意见编号。`\responseheading` 仅创建带样式的章节标题。修改编辑称谓时，如需同步意见框标题，可使用已有的可选参数：

```latex
\begin{revcommentToAssociateAuthor}[title={Comment 1 of Associate Editor and Track Editor}]
Comment text.
\end{revcommentToAssociateAuthor}
```

## 引用修改稿内容与图表编号

使用 `changes` 环境摘录修改稿。普通的 `\caption`、`\captionof` 保留自动编号，环境内的表格采用罗马数字编号。需要直接沿用论文中的编号时，可以写：

```latex
\begin{changes}
% 在这里放置图片，再添加图注。
\changefigurecaption{7}{Figure caption.}\label{fig:quoted}

% 表注放在表格上方。
\changetablecaption{IV}{Table caption.}\label{tab:quoted}
% 在这里放置 tabular 环境。
\end{changes}

See Fig.~\ref{fig:quoted} and Table~\ref{tab:quoted}.
```

编号也可以使用 `S2`、`IV-B` 等字符串。这两个命令不会推进图表计数器，也不会生成图表目录条目。`changes` 内的自动编号和手动编号图表注均使用 11 磅字体。

## 代码与伪代码

`review_response.tex` 将 `listings` 和 `algorithmic` 设置为 11 磅 Latin Modern Mono。`lstlisting` 会保留源代码中的前导空格和制表符，因此应按实际代码层级书写缩进。示例中的最外层代码靠左，循环体缩进四个空格。`algorithmic` 的层级缩进设为 `1em`，关键词保留原有的加粗样式。

## 颜色主题

在宏包参数中选择意见框和修改框的配色，默认主题为 `green`：

```latex
\usepackage[theme=blue,manuscript={YOUR-PAPER-ID}]{reviewresponse}
```

可选主题为 `green`（绿色）、`red`（红色）、`blue`（蓝色）、`purple`（紫色）和 `gray`（灰色）。各主题使用深色意见框标题与同色系浅色修改框边线，意见框正文保留浅灰底色。所有主题的回复文字均保持 `#2050D0`。`revresponse` 和 `revmeta` 内的图表注，包括名称、编号和说明文字，统一使用该蓝色；`changes` 内的正文和图表注均为黑色，图片本身保留原色。

可通过 `\usepackage[font=cm]{reviewresponse}`（或 `font=xits`）选择字体。Termes 提供真正的粗体小型大写；Latin Modern 和 XITS 的粗体没有小型大写特性，因此标题使用粗体全大写。不再使用模拟加粗。
