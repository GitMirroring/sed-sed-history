## Process this file with automake to produce Makefile.in
bin_PROGRAMS = sed

sed_SOURCES = sed.c compile.c execute.c regex.c fmt.c
noinst_HEADERS = sed.h

INCLUDES = -I$(top_srcdir)/lib -I$(top_srcdir)/intl \
	-I$(top_srcdir)

sed_LDADD = ../lib/libsed.a @INTLLIBS@
sed_DEPENDENCIES = ../lib/libsed.a

$(PROGRAMS): $(LDADD)


