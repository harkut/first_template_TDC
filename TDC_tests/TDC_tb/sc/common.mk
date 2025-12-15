##############################################################################
## Temporary and useful definitions
##############################################################################
COLON_L=:
COMMA_L=,
EMPTY_L=
SPACE_L=$(EMPTY_L) $(EMPTY_L)
define NEWLINE_L


endef

##############################################################################
# Restore skipped vars
##############################################################################
ifndef USE_CDS
  USE_CDS=0
endif
ifndef USE_MTI
  USE_MTI=0
endif
ifndef USE_PYTHON3
  USE_PYTHON3=0
endif
ifndef USE_BOOST
  USE_BOOST=0
endif
ifndef USE_LZPUB
  USE_LZPUB=0
endif
ifndef USE_LZVC
  USE_LZVC=0
endif
ifndef USE_LZVC_NOLD
  USE_LZVC_NOLD=0
endif
ifndef USE_LZVC_PORTSTYLE
  USE_LZVC_PORTSTYLE=0
endif
ifndef USE_SYSTEMC
  USE_SYSTEMC=0
endif

##############################################################################
# Check for required environment
##############################################################################
ifndef SPRJ
  $(error SPRJ environment variable must be defined. \
    For example: echo "export SPRJ=/home/splitted_projects" >> $$HOME/.bashrc)
endif
ifeq (1,$(USE_CDS))
  ifndef AMSHOME
    $(error AMSHOME environment variable must be defined. \
      For example: echo "export AMSHOME=/eda/XCELIUM" >> $$HOME/.bashrc )
  endif
  ifeq (1,$(USE_MTI))
    $(error Only USE_MTI or USE_CDS should be equal 1)
  endif
endif
ifeq (1,$(USE_MTI))
  ifndef MTI_HOME
    $(error MTI_HOME environment variable must be defined. \
            Example .bashrc: export MTI_HOME=/opt/questasim)
  endif
  ifeq (1,$(USE_CDS))
    $(error Only USE_MTI or USE_CDS must be equal 1)
  endif

endif

##############################################################################
# Boost
##############################################################################
ifeq (1,$(USE_BOOST))
  ifeq (1,$(USE_MTI))
    BOOST_INCLUDE=$(lastword $(sort \
      $(wildcard $(MTI_HOME)/boost*/include)))
    BOOST_LIB=$(lastword $(sort \
      $(wildcard $(MTI_HOME)/boost*/lib/x86_64-linux-gnu)))
  else
    ifeq (1,$(USE_CDS))
      BOOST_INCLUDE=$(lastword $(sort \
        $(wildcard $(AMSHOME)/boost*/include)))
      BOOST_LIB=$(lastword $(sort \
        $(wildcard $(AMSHOME)/boost*/lib/x86_64-linux-gnu)))
    else
      BOOST_INCLUDE=/usr/include
      BOOST_LIB=/usr/lib/x86_64-linux-gnu
    endif
  endif
  ifeq (,$(BOOST_INCLUDE))
    BOOST_INCLUDE=/usr/include
    BOOST_LIB=/usr/lib/x86_64-linux-gnu
  endif
  CINCLUDES+=-isystem $(BOOST_INCLUDE)
  LDFLAGS+=-L$(BOOST_LIB) -Wl,-rpath,$(BOOST_LIB)
endif # USE_BOOST

##############################################################################
# Python3
##############################################################################
ifeq (1,$(USE_PYTHON3))
  ifndef PYTHON
    ifneq (,$(wildcard /usr/lib/x86_64-linux-gnu/libpython3.*.so))
      PYTHON=$(basename $(notdir $(firstword \
        $(wildcard /usr/lib/x86_64-linux-gnu/libpython3.*.so))))
    else ifneq (,$(wildcard /usr/lib64/libpython3.*.so))
      PYTHON=$(basename $(notdir $(firstword \
        $(wildcard /usr/lib64/libpython3.*.so))))
    else
      $(error Cannot find python3)
    endif
  endif
  CINCLUDES+=-isystem /usr/include/$(subst lib,,$(PYTHON))
  LDLIBS+=-l$(subst lib,,$(PYTHON))
  ifeq (1,$(USE_CDS))
    LDFLAGS+=-L/usr/lib/x86_64-linux-gnu
  endif
endif # USE_PYTHON3

##############################################################################
# SystemC
# required:
##############################################################################
ifeq (1,$(USE_SYSTEMC))
  ifeq (1,$(USE_CDS))
    XMSC_VER:=$(shell xmsc_run --VERSION \
                | sed "s/.\+[ \t]\+\([0-9]\+\)\.\([0-9]\+\)\-.\+/\1\2/")
    CDS_GLIBCXX_USE_CXX11_ABI:=0
    ifeq (2103,$(XMSC_VER))
      CDS_GLIBCXX_USE_CXX11_ABI:=1
    endif

    CDS_GCC:=$(lastword $(sort $(shell find $(AMSHOME)/tools/cdsgcc/gcc/ \
                                        -maxdepth 1 -regex ".*[0-9]")))
    CDS_GCC_VER=$(notdir $(CDS_GCC))

    CINCLUDES+=-isystem $(AMSHOME)/tools/systemc/include_pch
    CINCLUDES+=-isystem $(AMSHOME)/tools/tbsc/include
    CINCLUDES+=-isystem $(AMSHOME)/tools/vic/include
    CINCLUDES+=-isystem $(AMSHOME)/tools/methodology/OVM/CDNS-2.1.2/sc/src
    CINCLUDES+=-isystem $(AMSHOME)/tools/methodology/UVM/CDNS-1.1d/sc/sc
    CINCLUDES+=-isystem $(AMSHOME)/tools/methodology/UVM/CDNS-1.1d/ml/sc
    CINCLUDES+=-isystem $(AMSHOME)/tools/systemc/include/cci
    CINCLUDES+=-isystem $(AMSHOME)/tools/systemc/include/factory
    CINCLUDES+=-isystem $(AMSHOME)/tools/systemc/include/tlm2
    LDFLAGS+=-Wl,-rpath,$(AMSHOME)/tools/lib/64bit \
      -Wl,-rpath,$(AMSHOME)/tools/systemc/lib/64bit/gnu/$(CDS_GCC_VER) \
      -Wl,-rpath,$(AMSHOME)/tools/methodology/UVM/CDNS-1.1d/sc/lib/64bit \
      -Wl,-rpath,$(AMSHOME)/tools/tbsc/lib/64bit/gnu/$(CDS_GCC_VER) \
      -Wl,-rpath,$(AMSHOME)/tools/lib/64bit/SuSE \
      -Wl,-rpath,$(CDS_GCC)/install/lib64
    LDFLAGS+=-L/lib64 \
             -L$(CDS_GCC)/install/lib64 \
             -L$(AMSHOME)/tools/lib \
             -L$(AMSHOME)/tools/tbsc/lib/64bit/gnu/$(CDS_GCC_VER) \
             -L$(AMSHOME)/tools/lib/64bit/SuSE \
             -L$(AMSHOME)/tools/systemc/lib/64bit/gnu/$(CDS_GCC_VER) \
             -L$(AMSHOME)/tools/methodology/UVM/CDNS-1.1d/sc/lib/64bit

    LDFLAGS+=-L/usr/lib/x86_64-linux-gnu
    LDLIBS+=-lrt -lstdc++ -lgcc_s -ltbsc -lscv -lbfd -lsystemc_sh \
            -lscBootstrap_sh -lxmscCoroutines_sh -lovm -lxmsccci_sh \
            -lxmscfactory_sh -lxml_parser -lxmsctlm2_sh -luvm
    CDEFS+=-DXMSC -DNCSC -DSC_INCLUDE_FX -DSC_INCLUDE_DYNAMIC_PROCESSES
    CDEFS+=-D_GLIBCXX_USE_CXX11_ABI=$(CDS_GLIBCXX_USE_CXX11_ABI)
  else
    ifeq (1,$(USE_MTI))
      CINCLUDES+=-isystem $(MTI_HOME)/include
      CINCLUDES+=-isystem $(MTI_HOME)/include/systemc
      CINCLUDES+=-isystem $(MTI_HOME)/include/scv
      CDEFS+=-DSC_INCLUDE_FX -DSC_INCLUDE_DYNAMIC_PROCESSES
    else
      SYSTEMC=/opt/systemc
      CINCLUDES+=-isystem $(SYSTEMC)/include
      LDFLAGS+=-L$(SYSTEMC)/lib-linux64 -lsystemc -lscv
      LDFLAGS+=-Wl,-rpath,$(SYSTEMC)/lib-linux64
      CDEFS+=-DSC_INCLUDE_FX -DSC_INCLUDE_DYNAMIC_PROCESSES
    endif
  endif
endif # USE_SYSTEMC

##############################################################################
# C/C++, link support
# required: OBJ_PATH, DEPDIR
##############################################################################
ifeq (1,$(USE_CDS))
  CDS_GCC:=$(lastword $(sort $(shell find $(AMSHOME)/tools/cdsgcc/gcc/ \
                                      -maxdepth 1 -regex ".*[0-9]")))
  COMPC=$(CDS_GCC)/bin/gcc
  COMPCC=$(CDS_GCC)/bin/g++
  LINK=$(COMPCC)
  CDEFS+=-DCDS=1
else # 0==USE_CDS
  ifeq (1,$(USE_MTI))
    MTI_GCC=$(lastword $(sort $(wildcard $(MTI_HOME)/gcc-*_x86_64)))
    COMPC=$(MTI_GCC)/bin/gcc
    COMPCC=$(MTI_GCC)/bin/g++
#    LINK=sccom -link -scv -suppress 94
    LINK=sccom -link -scv -suppress 94 -B/usr/bin
    SCCOMP=sccom -scv -suppress 94
    VLIB=vlib -type directory
    MTI_SC_OBJS_PATH=work/_sc/$(shell echo $(notdir $(MTI_GCC)) \
      | sed "s/\(gcc-.*\)-\(.*\)/\2_\1/")
    CDEFS+=-DMTI=1 -DMTI_SYSTEMC

$(MTI_SC_OBJS_PATH)/%.o: %.cc
	@if [ ! -d work ]; then $(VLIB) work; fi
	sccom -scv -suppress 94 $<
  else # 0==USE_MTI
    COMPC=gcc
    COMPCC=g++
    LINK=g++
    STRIP=strip
  endif # USE_MTI
endif # USE_CDS

CDEFS+=-DDEBUG=$(DEBUG)
ifndef CCSTD
  CCSTD=-std=c++17
endif
CFLAGS=-MMD -MP -MF $(DEPDIR)/$(@F).d
CFLAGS+=-fPIC
CFLAGS+=-Wall
CFLAGS+=-pedantic
ifeq ($(DEBUG),0)
  CFLAGS+=-O3
  CDEFS+=-DNDEBUG
else
  CDEFS+=-D_DEBUG
  CFLAGS+=-O0 -ggdb$(DEBUG)
endif

$(OBJ_PATH)/%.o: %.cc
	@if [ ! -d $(DEPDIR) ]; then mkdir $(DEPDIR); fi
	@if [ ! -d $(OBJ_PATH) ]; then mkdir $(OBJ_PATH); fi
	$(COMPCC) $(CFLAGS) $(CINCLUDES) $(CDEFS) $(CCSTD) -c $< -o $@

##############################################################################
# REPOS
##############################################################################
REPO_LIST+=$(foreach r,$(REPOS),$(word 1,$(subst $(comma),$(space),$(r))))
REPO_REFSPEC+=$(foreach r,$(REPOS),\
  $(if $(word 2,$(subst $(comma),$(space),$(r))),\
       $(word 2,$(subst $(comma),$(space),$(r))), origin))
REPO_BRANCH+=$(foreach r,$(REPOS),\
  $(if $(word 3,$(subst $(comma),$(space),$(r))),\
       $(word 3,$(subst $(comma),$(space),$(r))), master))

##############################################################################
# LZPUB
# required: LZLIBS_PATH
##############################################################################
ifeq (1,$(USE_LZPUB))
  REPO_LIST+=git@192.168.0.2:lazaviy/lzpub.git
  REPO_REFSPEC+=$(if $(LZPUB_REFSPEC),$(firstword $(LZPUB_REFSPEC)),origin)
  REPO_BRANCH+=$(if $(LZPUB_REFSPEC),$(lastword $(LZPUB_REFSPEC)),master)
  CINCLUDES+=-I$(SPRJ)/lzpub/include
  LDLIBS:=-llzpub $(LDLIBS)
  LZLIBS:=lzpub $(LZLIBS)
endif # USE_LZPUB

##############################################################################
# LZVC
# required: LZLIBS_PATH
##############################################################################
ifeq (1,$(USE_LZVC))
  REPO_LIST+=git@192.168.0.2:lazaviy/lzvc.git
  REPO_REFSPEC+=$(if $(LZVC_REFSPEC),$(firstword $(LZVC_REFSPEC)),origin)
  REPO_BRANCH+=$(if $(LZVC_REFSPEC),$(lastword $(LZVC_REFSPEC)),master)
  CINCLUDES+=-I$(SPRJ)
  ifeq (0,$(USE_LZVC_NOLD))
    LDLIBS:=-llzvc $(LDLIBS)
    LZLIBS:=lzvc $(LZLIBS)
  endif
endif # USE_LZVC

##############################################################################
# LZLIBS general support
# required: LZLIBS_PATH
##############################################################################
ifdef LZLIBS_PATH
  LDFLAGS+=-L$(LZLIBS_PATH) -Wl,-rpath,$(abspath $(LZLIBS_PATH))
endif # LZLIBS_PATH

$(LZLIBS_PATH)/lib%.so: $(SPRJ)/%
	if [ ! -d $(LZLIBS_PATH) ]; then mkdir $(LZLIBS_PATH); fi
	cd $< && $(MAKE) all TARGET_PATH=$(abspath $(LZLIBS_PATH)) \
  USE_MTI=$(USE_MTI) USE_CDS=$(USE_CDS) \
  USE_PYTHON=$(USE_PYTHON) CCSTD=$(CCSTD) PORTSTYLE=$(USE_LZVC_PORTSTYLE)

compile_lzlibs: $(addsuffix .so,$(addprefix $(LZLIBS_PATH)/lib,$(LZLIBS)))

##############################################################################
# MTI verilog support
# required: VLGFLAGS
##############################################################################
ifeq (1,$(USE_MTI))
work/%/_primary.dbs: %.v
	@if [ ! -d work ]; then $(VLIB) -type directory work; fi
	vlog $(VLGFLAGS) $<
work/%/_primary.dbs: %.sv
	@if [ ! -d work ]; then $(VLIB) -type directory work; fi
	vlog $(VLGFLAGS) -sv $<
work/%/_primary.dbs: %.nv
	@if [ ! -d work ]; then vlib -type directory work; fi
	vlog $(VLGFLAGS) $<
endif # USE_MTI

##############################################################################
# VSIM
# required: VSIMFLAGS, VSIMLIBS, RUNARGS, CFG_FILE, VSIM_DO_FILE, VSIM_OPT
#           TARGET, VOPTFLAGS, VSIMADDS
##############################################################################
ifeq (1,$(USE_MTI))
  RUNARGS+=-sc_arg "$(CFG_FILE)"

run: $(TARGET)
ifeq (1,$(VSIM_OPT))
	vopt $(VOPTFLAGS) $(VSIMLIBS) $(RUNARGS) sc_main \
  $(VSIMADDS) -o opt_sc_main
	vsim -c $(RUNARGS) $(VSIMFLAGS) opt_sc_main
else
	vsim -c $(RUNARGS) $(VSIMFLAGS) $(VSIMLIBS) -novopt sc_main \
  $(VSIMADDS)
endif

run-interact: $(TARGET)
ifeq (1,$(VSIM_OPT))
	vopt $(VOPTFLAGS) $(VSIMLIBS) $(RUNARGS) sc_main \
  $(VSIMADDS) -o opt_sc_main
  ifdef VSIM_DO_FILE
	vsim $(RUNARGS) $(VSIMFLAGS) -do $(VSIM_DO_FILE) opt_sc_main
  else
	vsim $(RUNARGS) $(VSIMFLAGS) opt_sc_main
  endif
else
  ifdef VSIM_DO_FILE
	vsim $(RUNARGS) $(VSIMFLAGS) $(VSIMLIBS) -do $(VSIM_DO_FILE) \
  -novopt sc_main $(VSIMADDS)
  else
	vsim $(RUNARGS) $(VSIMCOMMON) $(VSIMFLAGS) $(VSIMLIBS) -novopt \
sc_main $(VSIMADDS)
  endif
endif

vsim:
	vsim $(RUNARGS) $(VSIMFLAGS) $(VSIMLIBS) -novopt
endif # USE_MTI

##############################################################################
# Update Repository
# required: SPRJ, REPO_LIST
##############################################################################
update_repo:
	R=($(basename $(notdir $(REPO_LIST)))); \
	O=($(REPO_LIST)); \
	RS=($(REPO_REFSPEC)); \
	RB=($(REPO_BRANCH)); \
	it=0; \
	td=`pwd`; \
	for i in $${R[@]}; do \
	  if [ -d $(SPRJ)/$${R[$$it]}/.git ]; then \
	    cd $(SPRJ)/$${R[$$it]} && git pull $${RS[$$it]} $${RB[$$it]}; \
	  else \
	    cd $(SPRJ) && git clone -o $${RS[$$it]} -b $${RB[$$it]} \
	      $${O[$$it]}; \
	  fi; \
	  it=$$(($$it+1)); \
	done; \
	cd $$td
