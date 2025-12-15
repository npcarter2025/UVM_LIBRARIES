#perl -pi -e 's/monkey/monkey/g' *.*

#-------------------------------------------------------------------#
# Copyright (c) 2010 Synopsys, Inc.                                 #
#                                                                   #
# This software and the associated documentation are confidential   #
# and proprietary to Synopsys, Inc. Your use or disclosure of this  #
# software is subject to the terms and conditions of a written      #
# license agreement between you, or your company, and Synopsys,     #
# Inc.                                                              #
#-------------------------------------------------------------------#

# Edit the PYLD, give the payload name in quotes
PYLD="user_payload_name"
#Edit if payload is not defined in $PYLD.sv
PYLD_FILE=$PYLD.sv

PKG_NAME=${PYLD}_vmmchannel_pkg
WRAPPER_FILE=${PYLD}_vmmchannel_wrapper.sv

cp -f ${TLI_HOME}/auto_gen_wrapper/usr_wrapper_vmmChannel.sv .
mv usr_wrapper_vmmChannel.sv $WRAPPER_FILE
sed -i s/vmm_tlm_generic_payload/$PYLD/g $WRAPPER_FILE
sed -i s/TLI_SV_BINDINGS/TLI_WRAPPER_PKG/g $WRAPPER_FILE
sed -i s/tli_packunpack/tli_sv_bindings/g $WRAPPER_FILE
sed -i s/payload.sv/$PYLD_FILE/g $WRAPPER_FILE
sed -i s/vmm_channel_binds/$PKG_NAME/g $WRAPPER_FILE
