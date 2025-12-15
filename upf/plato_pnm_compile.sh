#!/bin/sh -f
COMP_OPT=$1
DAIDIR_PATH=$2
PNMDIR=$3
PLATO_PNM_LLIB=$4
MASTER_DAIDIR_PATH=$5   

if [ "${DAIDIR_PATH}" = "" ]; then
    DAIDIR_PATH="simv.daidir"
fi

if [ "${MASTER_DAIDIR_PATH}" = "" ]; then
    MASTER_DAIDIR_PATH=${DAIDIR_PATH}
fi

if [ "${PNM_DIR}" = "" ]; then
    PNMDIR="mvdir"
fi

FULL_PNMDIR_PATH=${DAIDIR_PATH}/${PNMDIR}
PNM_LIB_MAP_FILE=${FULL_PNMDIR_PATH}/synopsys_sim.setup
SYNOPSYS_SIM_SETUP=${PNM_LIB_MAP_FILE}
export FULL_PNMDIR_PATH
export PNM_LIB_MAP_FILE
export PLATO_PNM_LLIB
export SYNOPSYS_SIM_SETUP


source ${MASTER_DAIDIR_PATH}/${PNMDIR}/plato_pnm_env.sh

if [ "$COMP_OPT" = "analyze" ]; then
    make -f ${FULL_PNMDIR_PATH}/Makefile.pnm analyze > /dev/null 2>&1
elif [ "$COMP_OPT" = "elab" ]; then
    make -f ${FULL_PNMDIR_PATH}/Makefile.pnm elab > /dev/null 2>&1
elif [ "$COMP_OPT" = "elab_2step" ]; then
    make -f ${FULL_PNMDIR_PATH}/Makefile.pnm elab_2step > /dev/null 2>&1
fi

