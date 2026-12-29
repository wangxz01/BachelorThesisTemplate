%% This program is a LaTeX class file for bachelor thesis template
%% of Wuhan University 2025
%%
%% Copyright \copyright\ 2019 Fing @ WHU
%% Fing: v0.1, 2019/03/18
%%
%% Modified by AaronComo @ WHU
%% AaronComo: v4.0 Final Release, 2025/05/07
%%
%% This project uses the MIT License, see THIRD_PARTY_NOTICES.md for more details.
%% ----------------------------------------------------------------------

%% Adapted from AaronComo 63650f8. See ../THIRD_PARTY_NOTICES.md.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{\@currpath whu-bachelor-style}[2026/12/29 WHU undergraduate thesis]

%%% ---- 载入Class ----- %%%
\LoadClass[a4paper,openany,oneside]{book} % A4大小，book布局
\PassOptionsToPackage{quiet}{fontspec}
\RequirePackage[AutoFakeBold=true,AutoFakeSlant=true]{xeCJK}
\RequirePackage[zihao=-4,UTF8,heading=true]{ctex}
\RequirePackage{xeCJKfntef}
\providecommand{\ThesisDir}{}
\providecommand{\RootDir}{../}

%%% ---- 定义页边距 ----- %%%
\RequirePackage{geometry}
\geometry{left=3.17cm,right=3.17cm,top=2.54cm,bottom=2.54cm,includefoot,xetex}
\setlength{\headheight}{18.5pt}

\RequirePackage{fancyhdr}             % 页眉页脚宏包
\renewcommand{\headrulewidth}{0.5pt}  % 页眉线宽
\renewcommand{\footrulewidth}{0pt}    % 页脚线宽


% 页眉线淡化
\renewcommand{\headrule}{
  \color{gray}
  \hrule width\headwidth height\headrulewidth \vskip-\headrulewidth
}


% 页眉页脚样式
\IfFontExistsTF{SimSun}{\newfontfamily\WHUPageFont{SimSun}}{\newcommand{\WHUPageFont}{\rmfamily}}
\fancypagestyle{plain}{
    \fancyhf{}
    \fancyhead[C]{\vspace{4pt}\textcolor{gray}{\zihao{5}武汉大学本科毕业论文（设计）}}
    \fancyfoot[C]{\WHUPageFont\zihao{5}\thepage}
}


% 含有页眉但无页码的样式
\fancypagestyle{noPageNum}{
    \fancyhf{}
    \fancyhead[C]{\vspace{4pt}\textcolor{gray}{\zihao{5}武汉大学本科毕业论文（设计）}}
}

\pagestyle{plain}

%%% ---- 定义标题和段落样式 ----- %%%
% 定义1.5倍行距
\RequirePackage{setspace}
\linespread{1.5}
% 设置各个标题样式
\ctexset{chapter={format={\centering \heiti \zihao{-2}}, number={   % 各章标题 黑体小2号 // 修改：标题和数字字号一致
    \arabic{chapter}},name={,},afterskip={1em},beforeskip={0em}}}
\ctexset{section={format={\raggedright \heiti \zihao{4}}}}          % 二级标题 黑体 4号
\ctexset{subsection={format={\raggedright \heiti \zihao{-4}}}}      % 三级标题 黑体小4号
\ctexset{subsubsection={format={\raggedright \heiti \zihao{-4}}}}   % 四级标题 黑体小4号


% 目录样式设置
\RequirePackage{tocloft}
\setcounter{tocdepth}{2}        % 目录层级数
\setcounter{secnumdepth}{3}     % 标题层级数

\renewcommand{\cfttoctitlefont}{\hfill\heiti\zihao{-2}} % 目录标题 黑体小 2 号
\renewcommand{\contentsname}{目\hspace{2em}录}
\renewcommand{\cftaftertoctitle}{\hfill}
\setlength\cftbeforetoctitleskip{0cm}
\setlength\cftaftertoctitleskip{0ex}

\renewcommand{\cftdot}{$\cdot$}
\renewcommand{\cftdotsep}{1}  % 点间距
\renewcommand{\cftchapdotsep}{\cftdotsep}

\renewcommand\cftchapfont{\songti\bfseries\zihao{-4}} % 目录章标题 宋体加粗小四号
\renewcommand\cftsecfont{\songti\zihao{-4}}
\renewcommand\cftsubsecfont{\songti\zihao{-4}}
\renewcommand\cftsubsubsecfont{\songti\zihao{-4}}
\renewcommand\cftchappagefont{\songti\zihao{-4}} % 目录页码字体
\renewcommand\cftsecpagefont{\songti\zihao{-4}}
\renewcommand\cftsubsecpagefont{\songti\zihao{-4}}
\renewcommand\cftsubsubsecpagefont{\songti\zihao{-4}}

\renewcommand\cftchapafterpnum{\vskip5pt}
\renewcommand\cftsecafterpnum{\vskip3pt}
\renewcommand\cftsubsecafterpnum{\vskip2pt}
\setlength{\cftsecindent}{1.85em}
\setlength{\cftsubsecindent}{3.7em}
\setlength{\cftsubsubsecindent}{7.4em}

\newcommand{\whuappendix}{%
  \appendix
  \addtocontents{toc}{\protect\setlength{\protect\cftchapnumwidth}{4em}}%
  \renewcommand{\theequation}{\thechapter\arabic{equation}}%
  \renewcommand{\thefigure}{\thechapter\arabic{figure}}%
  \renewcommand{\thetable}{\thechapter\arabic{table}}}
% 生成目录
\newcommand{\makecontents}{\tableofcontents\clearpage}
\newcommand{\startmainmatter}{\clearpage\pagenumbering{arabic}}

%%% ---- 图表标题设置 ----- %%%
\RequirePackage[labelsep=quad]{caption}     % 序号之后空一格写标题
\DeclareCaptionFont{whufive}{\songti\zihao{5}}
\captionsetup{font={whufive,bf},justification=centering}
\renewcommand\figurename{图}
\renewcommand\tablename{表}

% 使用tabularx创建占满宽度的表格
\RequirePackage{tabularx, makecell}
\newcolumntype{L}{X}
\newcolumntype{C}{>{\centering \arraybackslash}X}
\newcolumntype{R}{>{\raggedleft \arraybackslash}X}

\RequirePackage{longtable}  % 做长表格的包
\RequirePackage{booktabs}   % 做三线表的包
\RequirePackage{etoolbox}   % 用于修改表格的包
\AtBeginEnvironment{tabular}{\zihao{5}} % 表格字体大小 5 号
\AtBeginEnvironment{tabularx}{\zihao{5}}
\AtBeginEnvironment{longtable}{\zihao{5}}

% 列表样式
\RequirePackage{enumerate, enumitem}
\setlist{noitemsep}

% 每页从 ① 开始。脚注正文保持在同一页。
\RequirePackage{perpage}
% book 类的章级清零会被 perpage 当成一次脚注，导致每章首页从 ② 起。
\counterwithout*{footnote}{chapter}
\MakePerPage{footnote}
\interfootnotelinepenalty=10000

\long\def\@makefnmark{%
\hbox {{\normalfont \textsuperscript{\circled{\@thefnmark}}}}}%
\long\def\@makefntext#1{%
  \parindent 1em\noindent \hb@xt@ 1.8em{\hss \circled{\@thefnmark}}#1}%

\skip\footins=10mm plus 1mm
\footnotesep=6pt
\renewcommand{\footnotesize}{\songti\zihao{5}}
\renewcommand\footnoterule{\vspace*{-3pt}\hrule width 0.3\columnwidth height 1pt \vspace*{2.6pt}}

\newcommand*\circled[1]{\tikz[baseline=(char.base)]{%
\node[shape=circle,draw,inner sep=0.5pt] (char) {#1};}} % 圆圈数字①

%%% ---- 引入宏包 ----- %%%
\RequirePackage{amsmath, amssymb}
\RequirePackage[amsmath,thmmarks]{ntheorem}  % 定理
\RequirePackage{graphicx, subcaption}
\RequirePackage{listings}                    % 代码段
\RequirePackage{algorithmic}                 % 算法代码
\RequirePackage[ruled,linesnumbered,vlined]{algorithm2e}
\RequirePackage{tikz, pgfplots}              % 绘图
\pgfplotsset{compat=1.18}
\RequirePackage{fontspec, color, url, array}
\RequirePackage{float}                       % 浮点
\RequirePackage{multirow}                    % 多列表格
% txfonts 提供数学字形，正文及代码继续使用 XeLaTeX 的文字字体。
\let\WHUroman\rmdefault
\let\WHUsans\sfdefault
\let\WHUmono\ttdefault
\RequirePackage{txfonts}
\let\rmdefault\WHUroman
\let\sfdefault\WHUsans
\let\ttdefault\WHUmono

%%% ---- 公共信息、字体和文献样式 ---- %%%
\input{\RootDir whu-common.tex}
\renewcommand{\algorithmcfname}{算法}
\RequirePackage{pdfpages}

%%% ---- 数学定理样式 ----- %%%
\theoremstyle{plain}
\theoremheaderfont{\heiti}
\theorembodyfont{\songti} \theoremindent0em
\theorempreskip{0pt}
\theorempostskip{0pt}
\theoremnumbering{arabic}
\newtheorem{theorem}{\hspace{2em}定理}[section]
\newtheorem{definition}{\hspace{2em}定义}[section]
\newtheorem{lemma}{\hspace{2em}引理}[section]
\newtheorem{corollary}{\hspace{2em}推论}[section]
\newtheorem{proposition}{\hspace{2em}性质}[section]
\newtheorem{example}{\hspace{2em}例}[section]
\newtheorem{remark}{\hspace{2em}注}[section]

\theoremstyle{nonumberplain}
\theoremheaderfont{\heiti}
\theorembodyfont{\normalfont \rmfamily \songti}
\theoremindent0em \theoremseparator{\hspace{1em}}
\theoremsymbol{$\square$}
\newtheorem{proof}{\hspace{2em}证明}


%%% ---- 参考文献设置 ----- %%%
\ctexset{bibname={参考文献}}
\ifdefined\WHULegacyClass\else\WHUBibStyle\fi
\RequirePackage[unicode,hidelinks]{hyperref}
\newcommand{\rawcite}[1]{\begingroup\setcitestyle{numbers,square,comma}\cite{#1}\endgroup}

\renewcommand{\eqref}[1]{\textup{{\normalfont（\ref{#1}）\normalfont}}} % 公式引用使用中文括号

% 清除公式上下间距
\AtBeginDocument{
	\setlength{\abovedisplayskip}{6pt}
	\setlength{\belowdisplayskip}{6pt}
	\setlength{\abovedisplayshortskip}{0pt}
	\setlength{\belowdisplayshortskip}{0pt}
}

\graphicspath{{\ThesisDir figures/}} % 图片文件路径

% --------------------------------------

%%% ---- 自定义命令 ----- %%%

%%% ---- 封面 ----- %%%

\def\ctitle#1{\def\@ctitle{#1}}\def\@ctitle{}         % 题目
\def\cschool#1{\def\@cschool{#1}}\def\@cschool{}      % 院系
\def\cmajor#1{\def\@cmajor{#1}}\def\@cmajor{}         % 专业
\def\cauthor#1{\def\@cauthor{#1}}\def\@cauthor{}      % 作者
\def\cadvisor#1{\def\@cadvisor{#1}}\def\@cadvisor{}   % 老师
\def\cdate#1{\def\@cdate{#1}}\def\@cdate{}            % 日期
\def\cnumber#1{\def\@cnumber{#1}}\def\@cnumber{}      % 学号

% 保留上游封面顺序。字段可换行，长院名不会侵入左侧标签。
\newcommand{\whucoverrow}[2]{%
  \zihao{4}\makebox[3.59cm][l]{#1\hspace{1ex}：}&
  \parbox[c]{6.4cm}{\centering\zihao{4}#2\par}\\[1.5ex]}
\def\maketitlepage{%
  \thispagestyle{empty}
  \begin{center}
    \vspace*{5em}
    \includegraphics[width=0.35\linewidth]{whulogo.pdf}\par
    \vspace{2em}
    {\fangsong\zihao{2}\bfseries 本科毕业论文（设计）\par}
    \vspace{2em}
    \begin{minipage}[c][6cm]{\textwidth}
      \centering\kaishu\zihao{1}\setlength{\baselineskip}{34bp}\@ctitle\par
    \end{minipage}\par
    \vspace{2em}
    {\songti
    \begin{tabular}{cc}
      \whucoverrow{姓\hspace{2em}名}{\@cauthor}
      \whucoverrow{学\hspace{2em}号}{\@cnumber}
      \whucoverrow{专\hspace{2em}业}{\@cmajor}
      \whucoverrow{学\hspace{2em}院}{\@cschool}
      \whucoverrow{指导教师}{\@cadvisor}
    \end{tabular}\par}
    \vfill
    {\songti\zihao{4}\@cdate\par}
  \end{center}
  \clearpage
}

% 原创性声明和版权使用授权书。显式启用扫描页，文件丢失时停止编译。
\newcommand{\SignedStatement}[1]{\def\whuscan{#1}}
\newcommand{\makestatement}{%
  \ifdefined\whuscan
    \includepdf[pages=-,pagecommand={\thispagestyle{empty}}]{\ThesisDir figures/\whuscan}%
  \else
    \whuprintstatement
  \fi
  \clearpage}
\newcommand{\whuprintstatement}{
  \thispagestyle{empty}
  \vspace*{\fill} % 顶部填充
  \begin{center}{\heiti \zihao{-2} 原创性声明}\end{center}
  \par\vspace*{20pt}
  \setlength{\baselineskip}{23.4bp}
  {\zihao{-4}
  本人郑重声明：所呈交的论文（设计），是本人在指导教师的指导下，严格按照学校和学院有关规定完成的。除文中已经标明引用的内容外，本论文（设计）不包含任何其他个人或集体已发表及撰写的研究成果。对本论文（设计）做出贡献的个人和集体，均已在文中以明确方式标明。本人承诺在论文（设计）工作过程中没有伪造数据等行为。若在本论文（设计）中有侵犯任何方面知识产权的行为，由本人承担相应的法律责任。
  \par\vspace*{25pt}
  \par\noindent\hfill
  \makebox[10cm][r]{作者签名：{\hspace{2.5cm}} 指导教师签名：{\hspace{2cm}}}
  \par\noindent\hfill
  \makebox[10cm][r]{日\hspace{2em}期： \hspace{2.5cm} 年\qquad 月\qquad 日\hspace{2cm}}\par}

  \vspace*{76pt}
  \begin{center}{\heiti \zihao{-2} 版权使用授权书}\end{center}
  \par\vspace*{20pt}
  \setlength{\baselineskip}{23.4bp}
  {\zihao{-4}
  本人完全了解武汉大学有权保留并向有关部门或机构送交本论文（设计）的复印件和电子版，允许本论文（设计）被查阅和借阅。本人授权武汉大学将本论文的全部或部分内容编入有关数据进行检索和传播，可以采用影印、缩印或扫描等复制手段保存和汇编本论文（设计）。
  \par\vspace*{25pt}
  \par\noindent\hfill
  \makebox[10cm][r]{作者签名：{\hspace{2.5cm}} 指导教师签名：{\hspace{2cm}}}
  \par\noindent\hfill
  \makebox[10cm][r]{日\hspace{2em}期： \hspace{2.5cm} 年\qquad 月\qquad 日\hspace{2cm}}\par}
  \vspace*{\fill} % 顶部填充
}

%%% ---- 摘要 ----- %%%
% 中文摘要
\newenvironment{cnabstract}[1]{
	\def \cnkeyword {#1}
	\clearpage
    \begin{center} {\vspace*{0.5em} \heiti \zihao{-2} 摘 \hspace{2em} 要} \end{center}
    \baselineskip=23.4bp
}{
	\vspace*{2em}
	\par\noindent {\songti\bfseries\zihao{-4} 关键词：} \cnkeyword
	\clearpage
}

% 英文摘要
\newenvironment{enabstract}[1]{
    \def \enkeyword {#1}
    \clearpage
    \begin{center} {\vspace*{0.5em} \heiti \zihao{-2} \textbf{ABSTRACT}} \end{center}
    \baselineskip=23.4bp
}{
	\vspace*{2em}
	\par\noindent {\bfseries\zihao{-4} Keywords:} \enkeyword
	\clearpage
}
\endinput
