# =====================================================================
#  Makefile — compilação do manuscrito
#
#    make          compila main.pdf (pdfLaTeX + Biber, via latexmk)
#    make watch    recompila automaticamente a cada alteração
#    make clean    remove artefatos intermediários
#    make cleanall remove artefatos intermediários e o PDF
# =====================================================================

MAIN    := main
LATEXMK := latexmk
FLAGS   := -pdf -interaction=nonstopmode -halt-on-error -file-line-error

.PHONY: all watch clean cleanall

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex referencias.bib $(wildcard figuras/*)
	$(LATEXMK) $(FLAGS) $(MAIN).tex

watch:
	$(LATEXMK) $(FLAGS) -pvc $(MAIN).tex

clean:
	$(LATEXMK) -c $(MAIN).tex
	rm -f $(MAIN).bbl $(MAIN).run.xml

cleanall:
	$(LATEXMK) -C $(MAIN).tex
	rm -f $(MAIN).bbl $(MAIN).run.xml
