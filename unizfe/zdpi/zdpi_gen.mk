##########################################################
# Makefile for generating zDPI generated run-time library#
##########################################################

ZEBU_WORK_DIR ?= .
ZDPI_GEN_SRC ?= .
ZDPI_GEN_DIR ?= .
ZDPI_GEN_NAME ?= zdpi_gen
ZDPI_GEN_LIB_NAME ?= zdpi_gen_utils
ZDPI_GEN_SRC_FILE = $(ZDPI_GEN_SRC)/$(ZDPI_GEN_NAME).cc
ZDPI_GEN_LIB_SRC = $(ZDPI_GEN_SRC)/$(ZDPI_GEN_LIB_NAME).cc $(ZDPI_GEN_SRC)/$(ZDPI_GEN_LIB_NAME).hh 

CXX          ?= g++
CXXFLAGS     ?= -O
INCL_PATH     = -I$(ZEBU_ROOT)/include  -I$(ZEBU_WORK_DIR) -I.
ALL_CXXFLAGS  = $(CXXFLAGS) $(INCL_PATH) -fPIC -fexceptions -Wall
LINKFLAGS    ?=
ZEBU_LINKFLAGS =
ifdef ZDPI_GEN_LINK_OPTS
ZEBU_LINKFLAGS = $(ZDPI_GEN_LINK_OPTS)
endif
ALL_LINKFLAGS = -rdynamic -fPIC -lpthread $(ZEBU_LINKFLAGS) $(LINKFLAGS)
LD_LIBS       = -L$(ZEBU_ROOT)/lib

ALL_OBJ = $(ZDPI_GEN_DIR)/$(ZDPI_GEN_LIB_NAME).o $(ZDPI_GEN_DIR)/$(ZDPI_GEN_NAME).o

$(ZDPI_GEN_DIR):
	mkdir -p $@

$(ZDPI_GEN_DIR)/$(ZDPI_GEN_LIB_NAME).o : $(ZDPI_GEN_LIB_SRC)
	$(CXX) $(ALL_CXXFLAGS) -c -o $@ $<

$(ZDPI_GEN_DIR)/$(ZDPI_GEN_NAME).o : $(ZDPI_GEN_SRC_FILE)
	$(CXX) $(ALL_CXXFLAGS) -c -o $@ $<

$(ZDPI_GEN_DIR)/$(ZDPI_GEN_NAME).so : $(ALL_OBJ)
	$(CXX) $(LD_LIBS) $(ALL_LINKFLAGS) -shared  -o $@ $(ALL_OBJ)

comp : $(ZDPI_GEN_DIR) $(ZDPI_GEN_DIR)/$(ZDPI_GEN_NAME).so

clean :
	rm -rf $(ZDPI_GEN_DIR)/$(ZDPI_GEN_NAME).so $(ALL_OBJ)

.PHONY :: comp clean



