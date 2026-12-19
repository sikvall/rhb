VERSION=12-RC2
XINDEX_UCA:=$(shell xindex --help 2>&1 | grep -q -- '-u,' && echo -u)

all:
	pdflatex -jobname="rhb-${VERSION}" rhb
	pdflatex -jobname="rhb-${VERSION}" rhb
	xindex -c svenska -l sv $(XINDEX_UCA) -a -b rhb-${VERSION}
	pdflatex -jobname="rhb-${VERSION}" rhb
	mkdir -p pdf
	mv *.pdf pdf

clean:
	rm -f *.log *.aux *.out *.toc pdf/*.pdf
	rm -f *.tdo *.tar *.gz *.bz2 *.idx *.ilg *.ind *.lof *.lot
	rm -f *.maf *.mtc*
