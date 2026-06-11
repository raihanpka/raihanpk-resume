.PHONY: all swe ai full clean

DATE := $(shell date +"%b %Y")
LATEXMK := latexmk -pdf -interaction=nonstopmode -outdir=resume

NAME_SWE := "CV_Raihan Putra Kirana_SWE_$(DATE)"
NAME_AI  := "CV_Raihan Putra Kirana_AI Engineer_$(DATE)"
NAME_FULL := "CV_Raihan Putra Kirana_Full_$(DATE)"

all: swe ai full

swe:
	$(LATEXMK) -jobname=$(NAME_SWE) resume-swe.tex
	@$(MAKE) tidy

ai:
	$(LATEXMK) -jobname=$(NAME_AI) resume-ai.tex
	@$(MAKE) tidy

full:
	$(LATEXMK) -jobname=$(NAME_FULL) resume-full.tex
	@$(MAKE) tidy

tidy:
	@rm -f resume/*.aux resume/*.fdb_latexmk resume/*.fls resume/*.log resume/*.out
	@rm -f resume/*.synctex.gz resume/custom-commands.aux
	@rm -f *.aux *.fdb_latexmk *.fls *.log *.out *.synctex.gz
	@rm -f custom-commands.aux

clean:
	@rm -rf resume/*
	@echo "resume/ cleaned"
