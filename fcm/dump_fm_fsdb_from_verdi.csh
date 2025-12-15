#!/bin/bash

# This script is called by Verdi in Fault mode when hthe user request to dump the FSDB for one or more FIDs
#
# Arguments: none
# Required env vars with example settings:
#   setenv SNPS_FDB_SERVER            'myfusahost5:12345'
#   setenv SNPS_FDB_PROJECT           'pr17'
#   setenv SNPS_FDB_FAULT_CAMPAIGN    'dut'
# and also these env vars:
#   VERDI_FA_FSDB_PREFIX              'gmfm'
#   VERDI_FUSA_CURRENT_FAULT_ID_LIST  'test3,157'



fsdbDumpMode=${FSDB_FAULT_DUMP_MODE:-gmfm}
fsdbFilePrefix=${VERDI_FA_FSDB_PREFIX:-gmfm}
input=`echo ${VERDI_FUSA_CURRENT_FAULT_ID_LIST} | sed 's/,/ /g'`
inputArray=($input)
faultIds=()
testcaseNames=()
i=-1
for item in "${inputArray[@]}"; do
    ((i++))
    if (( $i % 2 == 0 )); then
        # testcase name
        # search testNames for new testname
        # 1. if found, save index in $index
        # 2. if not found create new entry "testname" in $testNames and store index in $index
        index=0
        found=-1
        if (( ${#testcaseNames[@]} != 0 )); then
            for tcName in "${testcaseNames[@]}"; do
                if [[ "${tcName}" == "${item}" ]]; then
                    found=${index}
                    break;
                fi
                ((index++))
            done
        fi
        if (( $found == -1 )); then
            index=${#testcaseNames[@]}
            testcaseNames[${index}]=${item}
        fi
    else
        # faultID
        # 1. if first faultId, add right away
        # 2. if there are already faultIds:
        #     - get string $faulIds[$index] => ${currFaultIds}
        #     - convert that string to an array
        #     - iterate over array and search for $item
        #       - if found, do nothing
        #       - if not found:
        #         add $item to the ${currFaultIds} string and store ${currFaultIds} in $faultIds[$index]
        numberFaultIds=${#faultIds[@]}
        if (( ${numberFaultIds} == 0 )); then
            faultIds[0]=${item}
        else
            if (( ${index} < ${numberFaultIds} )); then
                currFaultIds=${faultIds[${index}]}
                currFaultIds=(${currFaultIds})
            else
                currFaultIds=()
            fi
            found=0
            for s in "${currFaultIds[@]}"; do
                if [[ $s == ${item} ]]; then
                    found=1
                    break
                fi
            done
            if (( $found == 0 )); then
                if [[ ${currFaultIds} == "" ]]; then
                    currFaultIds="${item}"
                    faultIds[${numberFaultIds}]=${item}
                else
                    currFaultIds="${currFaultIds[@]} ${item}"
                    faultIds[${index}]="${currFaultIds}"
                fi
            fi

        fi
    fi
done

# now call vc_fcm to dump the data
c=0
for testname in "${testcaseNames[@]}"; do
    id=`echo ${faultIds[$c]} | sed 's/ /+/g' `
    echo "Start FM FSDB dump (mode ${fsdbDumpMode}) for fault(s) '$id' of campaign='${SNPS_FDB_FAULT_CAMPAIGN}' project='${SNPS_FDB_PROJECT}' testcase='${testname}' on server='${SNPS_FDB_SERVER}' into file '${fsdbFilePrefix}_${testname}_${id}.fsdb'" >> verdi_dump.log
    echo "vc_fcm -fdb_server ${SNPS_FDB_SERVER} -fdb_project ${SNPS_FDB_PROJECT} -tcl \"fcm::set_fc -fc $SNPS_FDB_FAULT_CAMPAIGN; dump -fids {${faultIds[$c]}} -mode ${fsdbDumpMode} -tc ${testname} -fsdb ${fsdbFilePrefix}_${testname}_${id}.fsdb\"" >> verdi_dump.log
    vc_fcm -fdb_server ${SNPS_FDB_SERVER} -fdb_project ${SNPS_FDB_PROJECT} -tcl "fcm::set_fc -fc $SNPS_FDB_FAULT_CAMPAIGN; dump -fids {${faultIds[$c]}} -mode ${fsdbDumpMode} -tc ${testname} -fsdb ${fsdbFilePrefix}_${testname}_${id}.fsdb"
    echo "exit code $?" >> verdi_dump.log
    ((c++))
done

