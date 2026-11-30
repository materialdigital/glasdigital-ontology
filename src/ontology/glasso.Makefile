## Customize Makefile settings for glasso
## 
## If you need to customize your Makefile, make
## changes here rather than in the main Makefile


$(COMPONENTSDIR)/glasso-terms.owl: $(TEMPLATEDIR)/glasso.tsv $(MIRRORDIR)/pmdco.owl $(TMPDIR)/stamp-component-glasso-terms.owl
	$(ROBOT) template --input $(MIRRORDIR)/pmdco.owl \
		--template $(TEMPLATEDIR)/glasso.tsv \
		$(ANNOTATE_CONVERT_FILE)