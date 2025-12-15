#!/bin/csh -fx

syscan $TLI_HOME/tli_tlmfifo/tli_tlm_fifo_getif.cpp \
	-cflags -g -cflags -DTLI_DEBUG \
	-cflags -I${TLM_HOME}/include/tlm \
	-cflags -I${PWD} -cflags -I${TLI_HOME}

syscan $TLI_HOME/tli_tlmfifo/tli_tlm_fifo_putif.cpp \
	-cflags -g -cflags -DTLI_DEBUG \
	-cflags -I${TLM_HOME}/include/tlm \
	-cflags -I${PWD} -cflags -I${TLI_HOME}
