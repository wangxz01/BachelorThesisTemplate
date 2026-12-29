# latexmk 追踪 info.tex、章节和文献的变化，按需运行 BibTeX。
LATEXMK ?= latexmk
FLAGS = -xelatex -interaction=nonstopmode -halt-on-error -file-line-error

.PHONY: all forms taskbook proposal thesis previews clean distclean
all: forms thesis
forms: taskbook proposal

taskbook proposal:
	$(LATEXMK) $(FLAGS) $@.tex

thesis:
	cd thesis && $(LATEXMK) $(FLAGS) main.tex

# 仅发布示例时手动调用，避免把个人信息写入公开预览图。
previews:
	python3 scripts/update_previews.py

clean:
	$(LATEXMK) -c taskbook.tex proposal.tex
	cd thesis && $(LATEXMK) -c main.tex
	$(RM) thesis/main.thm

distclean: clean
	$(RM) taskbook.pdf proposal.pdf thesis/main.pdf
