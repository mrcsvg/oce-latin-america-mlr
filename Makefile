# =====================================================================
#  Makefile — compilação do manuscrito
#
#    make          compila main.pdf (pdfLaTeX + Biber, via latexmk)
#    make cega     compila main-cega.pdf, sem autoria (avaliação por pares)
#    make cibse    compila o artigo do CIbSE (cibse/main.pdf)
#    make watch    recompila automaticamente a cada alteração
#    make clean    remove artefatos intermediários
#    make cleanall remove artefatos intermediários e o PDF
# =====================================================================

MAIN    := main
LATEXMK := latexmk
FLAGS   := -pdf -interaction=nonstopmode -halt-on-error -file-line-error

.PHONY: all cega cibse watch clean cleanall

all: $(MAIN).pdf

$(MAIN).pdf: $(MAIN).tex referencias.bib $(wildcard figuras/*)
	$(LATEXMK) $(FLAGS) $(MAIN).tex

cega: $(MAIN).tex referencias.bib $(wildcard figuras/*)
	$(LATEXMK) $(FLAGS) -jobname=$(MAIN)-cega -usepretex='\def\VERSAOCEGA{1}' $(MAIN).tex

cibse:
	$(MAKE) -C cibse

watch:
	$(LATEXMK) $(FLAGS) -pvc $(MAIN).tex

clean:
	$(LATEXMK) -c $(MAIN).tex
	rm -f $(MAIN).bbl $(MAIN).run.xml

cleanall:
	$(LATEXMK) -C $(MAIN).tex
	rm -f $(MAIN).bbl $(MAIN).run.xml
