## Process this file with automake to produce Makefile.in
info_TEXINFOS = sed.texi
man_MANS = sed.1
EXTRA_DIST = sed.1 sed-in.texi pcre.html groupify.sed
noinst_DATA = sed.texi
DISTCLEANFILES = sed.texi
CLEANFILES = sed.html
TEXI2DVI = $(top_srcdir)/config/texi2dvi --expand

# To produce better quality output, in the example sed
# scripts we group comments with lines following them;
# since mantaining the "@group...@end group" manually
# is a burden, we do this automatically
sed.texi: sed-in.texi groupify.sed
	sed -nf groupify.sed < sed-in.texi > sed.texi

# Having a dependancy on sed.info automatically makes
# sed.html dependant on sed.texi and all the included
# sources
if MAKEINFO_HTML
sed.html: sed.texi sed.info
	cd $(srcdir) \
	  && $(MAKEINFO) --html `echo $< | sed 's,.*/,,'`

html: sed.html

.PHONY: html
endif

# These rules are used together with TEXI2HTML
if TEXI2HTML_HTML
sed.html: sed.texi sed.info
	cd $(srcdir) \
	  && $(TEXI2HTML) `echo $< | sed 's,.*/,,'`

html: sed.html

.PHONY: html
endif

# This rule is used if --enable-html is passed
if BUILD_HTML
all: html
endif
