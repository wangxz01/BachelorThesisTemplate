% 兼容旧版主文件。新项目直接使用 whu-bachelor-style。
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{whu-math-thesis}[2026/12/29 Compatibility wrapper]
\newcommand{\WHULegacyClass}{}
\PassOptionsToPackage{sort&compress}{gbt7714}
\LoadClass{whu-bachelor-style}
\input{\RootDir examples/math/macros.tex}
\endinput
