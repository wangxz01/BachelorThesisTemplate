# 武汉大学本科毕业论文（设计）LaTeX 模板

一份基本信息，三份独立的 PDF。论文沿用 [AaronComo 的网安版模板](https://github.com/AaronComo/WHU-Bachelor-Thesis-Template)，本项目主要补充任务书和开题报告，并统一三份文档的填写方式。

本项目为非官方模板。已核对计算机学院和数学与统计学院 2027 届的两份 Word 表单，两个学院发放的对应文件逐字节一致。其他学院可使用同一套填写方式，提交前请核对本学院最新表单和接收格式。

| 文档 | 编辑入口 | 示例 PDF |
| --- | --- | --- |
| 任务书 | [taskbook.tex](taskbook.tex) | [查看任务书](taskbook.pdf) |
| 开题报告 | [proposal.tex](proposal.tex) | [查看开题报告](proposal.pdf) |
| 毕业论文 | [thesis/main.tex](thesis/main.tex) 和 [各章内容](thesis/pages/) | [查看完整论文](thesis/main.pdf) |

## 示例预览

| 任务书 | 开题报告 |
| :---: | :---: |
| [![任务书](preview/taskbook-55ba802d1155.png)](taskbook.pdf) | [![开题报告](preview/proposal-4d7c34a8675e.png)](proposal.pdf) |
| **论文封面** | **论文内页 · 绘图与结语** |
| [![封面](preview/thesis-cover-7276e36ff09b.png)](thesis/main.pdf) | [![内页](preview/thesis-body-d927a1c3b2e7.png)](thesis/main.pdf) |

## 开始使用

1. 下载并解压整个项目，保留目录结构。
2. 修改 [info.tex](info.tex) 中的题目、姓名、学号、学院、专业、导师、职称和年月。
3. 打开所需的文档，替换示例内容。三份文档可以分别编译。
4. 使用 **XeLaTeX**。本地推荐用带有中文宏包的完整 TeX Live 或 MacTeX，配合 `latexmk` 自动运行 BibTeX 和交叉引用所需的多轮编译。

在项目根目录运行以下命令，可按需选择其中一条。

```sh
latexmk -xelatex -halt-on-error taskbook.tex
latexmk -xelatex -halt-on-error proposal.tex
latexmk -cd -xelatex -halt-on-error thesis/main.tex
```

有 GNU Make 时可用 `make` 编译全部，或用 `make forms`、`make thesis` 分别编译。用 `make clean` 清理中间文件，`make distclean` 还会移除三个生成的 PDF。

使用 Overleaf 时，上传整个项目，选择 XeLaTeX，并将上表对应的 .tex 文件设为主文档。只下载单个 .tex 会缺少公共样式、字库配置或图片。

**个人信息**　如果希望保留默认示例，可将 `info.tex` 复制为同目录的 `info.local.tex` 后填写。后者优先，默认被 Git 忽略。生成的 PDF 会包含填写的信息并覆盖示例文件，分享或提交代码前请检查 PDF 和预览图。

## 任务书

指导教师可在 [taskbook.tex](taskbook.tex) 顶部选择课题性质、类型和来源。选项文字与注释一致时会自动打勾。课题时间留空可生成手写横线。

- `\ProjectContent{...}` 填课题内容及要求，`\Schedule{...}` 填具体进度，段落之间用空行或 `\par`。
- `\ReferenceList{...}` 可直接写文献，也可采用下方 BibTeX 用法。样例只列两条以展示排版，原表建议 20 篇以上，其中外文文献不低于 2 篇。
- 任务书保留原表十行。后三栏会根据内容增高，长内容可分页，续页重复左侧栏名。

## 开题报告

[proposal.tex](proposal.tex) 的四行信息表下方是一个可跨页的通栏正文框。六项内容分别填在 `\proposalpart{小节名称}{正文}` 的第二个参数中。保留空花括号可以留出手写空间。取消 `\showhints` 的注释可查看空白提示。

正文支持公式、引文和图表。框内请直接插入图片或表格，配合 `\captionof` 编号。一个 `minipage` 需要放得进单页，可按下例让题注和表格保持在一起。

```latex
\begin{minipage}{\linewidth}
  \centering
  \captionof{table}{阶段安排}
  \begin{tabular}{ll}
    \toprule
    阶段 & 工作内容 \\
    \midrule
    第一阶段 & 文献调研 \\
    第二阶段 & 实验与分析 \\
    \bottomrule
  \end{tabular}
\end{minipage}
```

## 使用同一个文献库

三份文档共用 [thesis/ref/refs.bib](thesis/ref/refs.bib)，各自独立编号。论文正文使用 `\cite{liu2013}` 生成上标，讨论某篇文献时可写 `文献\rawcite{lamport1994}`。参考文献按 GB/T 7714—2015 顺序编码制排版。

任务书中，将手写列表替换为

```latex
\ReferenceList{\FormBibliography{liu2013,lamport1994}}
```

开题报告中，将第六节替换为

```latex
\proposalpart{六、主要参考文献}{\FormBibliography{liu2013,lamport1994}}
```

上述写法会列出指定的文献及文中已引用的条目。每份表单只调用一次 `\FormBibliography`。切换文献方式后重新运行 `latexmk`。

## 论文与定稿

- [正文文档类](thesis/whu-bachelor-style.cls) 负责封面、声明、摘要、目录、章节、图表和页码。示例演示常见写法，正式使用时请替换摘要、章节、文献、致谢和附录。末页是印刷用空白封底。
- 数学方向的旧示例保存在 [examples/math](examples/math/)。取消 [main.tex](thesis/main.tex) 中 `\mathexampletrue` 的注释即可切换。示例仍从公共信息中读取封面，题目需自行填写。
- 按学校要求打印声明页，作者和指导教师手写签字后扫描为 PDF。将扫描件存为 `thesis/figures/statement-signed.pdf`，在主文件中启用 `\SignedStatement{statement-signed.pdf}`。它将替换空白声明页。请核对扫描件清晰度和摘要起始页码。
- 封面使用学校参考样张中的校名题字样式。定稿及附件不要添加校名水印、校徽、公章或二维码等标记。

## 字体与依赖

优先使用宋体、黑体、仿宋、楷体及 Times New Roman。找不到对应字体时采用本机 ctex 的中文字体配置和 TeX Gyre Termes 西文字体。替代字体可能改变断行和分页，正式提交前请在装有要求字体的环境中复核。

两份表单使用 [whu-form.sty](whu-form.sty)，公共字段、字体和文献样式见 [whu-common.tex](whu-common.tex)。精简安装需补齐 `ctex`、`xeCJK`、`tcolorbox`、`tikzfill`、`gbt7714`、`latexmk` 等。正文还使用 `pdfpages`、`perpage`（bigfoot）、`ntheorem`、`txfonts`、`pgfplots`、`algorithm2e` 等宏包。

## 依据与致谢

校级依据为《武汉大学本科毕业论文（设计）书写印制规范（2024 年版）》及同版参考模板。2027 届附件来自计算机学院学生通知和[数学与统计学院通知](https://maths.whu.edu.cn/content.jsp?urltype=news.NewsContentUrl&wbtreeid=1020&wbnewsid=170412)（校园网）。仓库不附带学院原始通知包。

感谢 [AaronComo](https://github.com/AaronComo/WHU-Bachelor-Thesis-Template) 和 [whu-thesis](https://github.com/whutug/whu-thesis)。改动范围及上游许可全文见 [第三方声明](THIRD_PARTY_NOTICES.md)。
