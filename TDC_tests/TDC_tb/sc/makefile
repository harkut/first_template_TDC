##############################################################################
# Usage
# > make all
##############################################################################
##############################################################################
# Definitions
##############################################################################
ifndef DEPDIR
  DEPDIR:=.d
endif
ifndef MAKE
  MAKE:=make
endif
ifndef DEBUG
  DEBUG:=0
endif
ifndef OBJ_PATH
  OBJ_PATH:=.
endif

USE_CDS:=1
USE_PYTHON3:=0
USE_BOOST:=1
USE_LZPUB:=1
USE_LZVC:=1
USE_LZVC_PORTSTYLE:=1
# USE_LZVC_NOLD=1 - не использовать димаческую библиотеку LZVC
USE_LZVC_NOLD:=0
USE_SYSTEMC:=1
LZLIBS_PATH:=lzlibs

##############################################################################
ifeq (clean,$(MAKECMDGOALS))
else ifeq (distclean,$(MAKECMDGOALS))
else
  include common.mk
endif # clean,distclean

##############################################################################
# C++\SystemC
##############################################################################
CINCLUDES+=-I$(SPRJ)/lzpub/include
CDEFS+=-DPORTSTYLE=1
CDEFS+=-DCFGDB=$(shell find $(SPRJ)/pll/ -name cfgdb_tdc.py)

TARGET=TDC_tb.so
CCSRC=TDC_tb.cc

CCOBJS=$(addprefix $(OBJ_PATH)/,$(CCSRC:.cc=.o))

vpath %.cc . $(SPRJ)/lzpub/src

##############################################################################
# Targets
##############################################################################
all: $(LZLIB_SHAREDOBJS) $(TARGET)

$(TARGET): $(VLOGOBJS) $(CCOBJS) $(RUNPREREQ)
	$(LINK) $(LDFLAGS) -shared -o $@ $(CCOBJS) $(LDLIBS)

##############################################################################
# Cleanup
##############################################################################
.PHONY: clean distclean compile_netlist

ifndef TOPMAKEFILE
  export TOPMAKEFILE:=$(CURDIR)/makefile
endif

ifndef IS_TOP
  IS_TOP:=1
  CLEAN_SUBDIRS:=$(SRC_PATH)
else
  CLEAN_SUBDIRS:=$(wildcard */.)
endif

clean:
	@-rm -rfv *~ \#*\# *.bak __pycache__ *.log .simvision waves.shm \
                  xcelium.d *.diag crashrecovery.tcl .bpad *.key *.history \
                  sigusrdump.out xmprof.out work transcript vsim.wlf
	@for i in $(CLEAN_SUBDIRS); do \
          if [ -d $$i ]; then \
            if [ -f $$i/makefile ]; then \
              $(MAKE) -C $$i -k $@; \
            else \
              $(MAKE) -C $$i -f $(TOPMAKEFILE) -k $@ IS_TOP=$(IS_TOP); \
            fi \
          fi \
        done

distclean: clean
	@-rm -rfv $(DEPDIR) $(OBJ_PATH)/*.o $(LZLIBS_PATH) $(TARGET)

##############################################################################
-include $(wildcard $(patsubst %,$(DEPDIR)/%.o.d,$(basename $(CCSRC))))
