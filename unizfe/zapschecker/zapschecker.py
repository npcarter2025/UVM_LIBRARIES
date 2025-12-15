#!/depot/Python-3.6.2/bin/python
import sys
import os
import subprocess
import difflib
from collections import defaultdict,Counter
import argparse
import logging
from pathlib import Path
import re
import shutil
import filecmp
import xml.etree.ElementTree as ET
import signal
from modules.enableforcechecker import enableForceChecker
from modules.filemergercheck import fileMergerCheck
from modules.gatherzebustatscheck import gatherZebuStatsCheck
from modules.zemi3xtorcheck import zemi3XtorCheck
from modules.zmemcheck import zMemCheck
sys.path.append("modules")
from modules.elabcheck import elabcheck
from modules.zrtlToEquicheck import zRtlToEquiCheck
from modules.elabcheck import elabzwcheck
from modules import settings
from modules.settings import moduleMapping,init, setSummaryHeader, startMultiProcess, getmoduleMappingResult, resultLog, finalLog, getDesignTop
from modules.rhinodbcheck import rhinodbcheck
from modules.rtldbcheck import rtldbcheck
from modules.protectedsignalscheck import protectedSignalsCheck

init()
def main():
    checkersImplemented = ["elabcheckzw", "rhinodbcheck", "rtldbcheck", "protectedSignalsCheck", "fileMergerCheck", "zemi3XtorCheck", "gatherZebuStatsCheck", "zRtlToEquiCheck", "zMemCheck","enableForceChecker"]
    if not os.path.isdir("cshell"):
        os.mkdir("cshell")
    zebuRoot = os.environ.get('ZEBU_ROOT')
    if zebuRoot is None:
        logging.error('ZEBU_ROOT is not set try again! after setting ZEBU_ROOT')
        return
    elif not os.path.exists(zebuRoot+'/zebu_env.csh'):
        logging.error('{0}/zebu_env.csh does not exist!'.format(zebuRoot))
        return
    else:
        zebuenv = zebuRoot+'/zebu_env.csh'
    parser = argparse.ArgumentParser()
    if '-elabcheck' in sys.argv:
        parser.add_argument('-elabcheck',help='invoke elabdb check for design without zcui run',action='store_true')
        parser.add_argument('-t','--top', required=True, help='provide design top')
        parser.add_argument('-f','--flist', required=True, help='provide design filename list ')
        parser.add_argument('-o','--outfile', required=False, help='output directory ')
        args=parser.parse_args()
        elabResult = elabcheck(args.top,zebuenv,args.flist)
    elif '--guide' in sys.argv or '-g' in sys.argv:
        with open(settings.glb_path+'help.txt', 'r') as file:
            print(file.read())
    else:
        parser.add_argument('-elabcheckzw',help='invoke elabdb check for design with zcui run',action='store_true')
        parser.add_argument('-all',help='invoke all possible checker options at once except elabdb checker',action='store_true')
        parser.add_argument('-rhinodbcheck', help= 'invoke rhinodb check',action='store_true')
        parser.add_argument('-rtldbcheck', help= 'invoke rtldb check',action='store_true')
        parser.add_argument('-protectedSignalsCheck', action='store_true', help='It generates a file named as missing_protected_signals.db if protected signals/modules not matching between nonscalene and scalene')
        parser.add_argument('-t','--top', required=False, help='provide design top')
        parser.add_argument('-zn','--zcuigeneraldir', required=True, help='provide non scalene flow zcui directory')
        parser.add_argument('-zs','--zcuiscalenedir', required=True, help='provide nonscalene flow zcui directory')
        parser.add_argument('-fileMergerCheck', help = 'invoke file merger check', action = 'store_true')
        parser.add_argument('-zemi3XtorCheck', help = 'invoke zemi3Xtor check', action = 'store_true')
        parser.add_argument('-gatherZebuStatsCheck', help = 'invoke gather zebu stats', action = 'store_true')
        parser.add_argument('-zRtlToEquiCheck', help= 'invoke zRtlToEqui check',action='store_true')
        parser.add_argument('-zMemCheck', help= 'invoke zMem check',action='store_true')
        parser.add_argument('-o','--outfile', required=False, help='output directory ')
        parser.add_argument('-mm',required=False, action='store_true',help='use module mapping generated using RTLDB APIs')
        parser.add_argument('-enableForceChecker', help = 'invoke file force check', action = 'store_true')
        parser.add_argument('-disable',required=False, help = 'disable the given list of comma seperated checkers with no spaces', default=[])
        parser.add_argument('-timeout', required=False, help='Optional timeout value for each checker. By default it is 30min ')
        parser.add_argument('-max_partitions', required=False, type=int, default=50, help='set the number of partitions that can be in the design. If the number of partitions are greater than the default/entered then prints warning in the summary section.')
        parser.add_argument('-verbose', required=False,type=int,default=0,help='Add verbosity level. Currently two levels [0,1]')
        args=parser.parse_args()
        if not os.path.exists(args.zcuigeneraldir):
            logging.error('Dir {0} is not found. \n checker execution stopped'.format(args.zcuigeneraldir))
            return
        elif not os.path.isdir(args.zcuigeneraldir):
            logging.error('{0} is not a dir.\n checker execution stopped'.format(args.zcuigeneraldir))
            return
        if not os.path.exists(args.zcuiscalenedir):
            logging.error('Dir {0} is not found. \nchecker execution stopped'.format(args.zcuiscalenedir))
            return
        elif not os.path.isdir(args.zcuiscalenedir):
            logging.error('{0} is not a dir.\n checker execution stopped'.format(args.zcuiscalenedir))
            return
        if not args.top:
            if os.path.isfile(args.zcuigeneraldir+ "/vcs_splitter/vcs.xcui"):
                args.top = getDesignTop(args.zcuigeneraldir+ "/vcs_splitter/vcs.xcui")
            else:
                logging.error('design top cannot be retrived automatically!. please run the checker with -t option by giving design top manually')
                return
        output="modulemap"
        isModmapSuccess=True
        if not args.zcuiscalenedir.endswith("/"):
            args.zcuiscalenedir = args.zcuiscalenedir + "/"
        if not args.zcuigeneraldir.endswith("/"):
            args.zcuigeneraldir = args.zcuigeneraldir + "/"
        protectedSigResultErrorPrintMsg = "\t\t\t       Enable UTF switch 'design -enable_consistency_check {true}' and recompile the design to use this checker."
        if args.timeout:
            try:
                if int(args.timeout) > 0 and int(args.timeout) < 100000:
                    Timeout = int(args.timeout)
                else:
                    Timeout = 100000
            except:
                Timeout = 1800
        else:
            Timeout = 1800
        if args.all or args.zMemCheck or args.protectedSignalsCheck or args.fileMergerCheck or args.zemi3XtorCheck:
            moduleMappingResult = startMultiProcess(moduleMapping,"Module mapping Generation ",args.mm,args.zcuiscalenedir,args.zcuigeneraldir,zebuenv,output,args.top,timeout=Timeout)
        if args.all:
            if args.disable:
                #Following checks to be disbaled if provided through -disable option
                validDisableCheckerList = []
                disabledArgs = args.disable.split(",")
                for disableChecker in disabledArgs:
                    if disableChecker in checkersImplemented:
                        validDisableCheckerList.append(disableChecker)
                    else:
                        logging.error("Invalid disable checker option provided! {0}".format(disableChecker))
                enabledCheckerList = list(set(checkersImplemented) - set(validDisableCheckerList))
                protectedSigResult=fileMergerCheckResult=zemi3XtorCheckResult=zMemcheckResult=rhinodbResult=rtldbResult=zRtlToEquiCheckResult=elabzwResult=enableForceCheckerResult=gatherzebustatsresult=[None,'',"disable"]
                for checker in enabledCheckerList :
                    if checker == "rhinodbcheck" :
                        rhinodbResult = startMultiProcess(rhinodbcheck,"rhinodbcheck",args.zcuigeneraldir,args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
                    if checker == "rtldbcheck" :
                        rtldbResult = startMultiProcess(rtldbcheck,"RTLDB",args.zcuigeneraldir,args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
                    if checker == "elabcheckzw" :
                        elabzwResult = startMultiProcess(elabzwcheck,"ElDB",args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
                    if checker == "gatherZebuStatsCheck" :
                        gatherzebustatsresult= startMultiProcess(gatherZebuStatsCheck,"GatherZebuStats",args.zcuigeneraldir, args.zcuiscalenedir, zebuRoot,timeout=Timeout)
                    if checker == "enableForceChecker" :
                        enableForceCheckerResult = startMultiProcess(enableForceChecker,"Force release",args.zcuiscalenedir, args.zcuigeneraldir,timeout=Timeout)
                    #Following checks are to be performed only if module map is passed
                    scltogenmodMapping,gentosclmodMapping,extrascltogenmodMapping = getmoduleMappingResult(moduleMappingResult)
                    if scltogenmodMapping == {}:
                        logging.error('module Mapping generation failed or not Invoked.module mapping related checks execution stopped.')
                        isModmapSuccess = False
                    if isModmapSuccess:
                        if checker == "protectedSignalsCheck" :
                            protectedSigResult = startMultiProcess(protectedSignalsCheck,"UTF Signal Protection",args.zcuigeneraldir,args.zcuiscalenedir,scltogenmodMapping,timeout=Timeout)
                        if checker == "fileMergerCheck" :
                            fileMergerCheckResult = startMultiProcess(fileMergerCheck,"File Merger",args.zcuiscalenedir, args.zcuigeneraldir, scltogenmodMapping, gentosclmodMapping,extrascltogenmodMapping,zebuenv,timeout=Timeout)
                        if checker == "zemi3XtorCheck" :
                            zemi3XtorCheckResult = startMultiProcess(zemi3XtorCheck,"ZEMI3 Xtor",args.zcuiscalenedir, args.zcuigeneraldir, scltogenmodMapping,timeout=Timeout)
                        if checker == "zMemCheck" :
                            zMemcheckResult = startMultiProcess(zMemCheck,"zMem",args.zcuigeneraldir, args.zcuiscalenedir, scltogenmodMapping,timeout=Timeout)
                    else :
                        protectedSigResult,fileMergerCheckResult,zemi3XtorCheckResult,zMemcheckResult = [False,"Modulemap generation failed!"],[False,"Modulemap generation failed!"],[False,"Modulemap generation failed!"],[False,"Modulemap generation failed!"]
                collectedResults = defaultdict()
                for checker in enabledCheckerList:
                    if checker == "rhinodbcheck":
                        rhinodbResult = rhinodbResult.get()
                        collectedResults["RhinoDB"] = rhinodbResult
                    if checker == "rtldbcheck":
                        rtldbResult = rtldbResult.get()
                        collectedResults["RTLDB"] = rtldbResult
                    if checker == "elabcheckzw":
                        elabzwResult = elabzwResult.get()
                        collectedResults["ElDB"] = elabzwResult
                    if checker == "protectedSignalsCheck":
                        if isModmapSuccess:
                            protectedSigResult = protectedSigResult.get()
                        collectedResults["UTF Signal Protection"] = protectedSigResult
                        if protectedSigResult[-1] == "disable":
                            print(protectedSigResultErrorPrintMsg)
                    if checker == "fileMergerCheck":
                        if isModmapSuccess:
                            fileMergerCheckResult = fileMergerCheckResult.get()
                        collectedResults["File Merger"] = fileMergerCheckResult
                    if checker == "zemi3XtorCheck":
                        if isModmapSuccess:
                            zemi3XtorCheckResult = zemi3XtorCheckResult.get()
                        collectedResults["ZEMI3 Xtor"] = zemi3XtorCheckResult
                    if checker == "zMemCheck":
                        if isModmapSuccess:
                            zMemcheckResult = zMemcheckResult.get()
                        collectedResults["zMem"] = zMemcheckResult
                    if checker == "enableForceChecker":
                        enableForceCheckerResult = enableForceCheckerResult.get()
                        collectedResults["Force release"] = enableForceCheckerResult
                    if checker == "gatherZebuStatsCheck":
                        gatherzebustatsresult = gatherzebustatsresult.get()
                        collectedResults["GatherZebuStats"] = gatherzebustatsresult
                setSummaryHeader(args.zcuiscalenedir,args.max_partitions)
                for i in collectedResults:
                    resultLog(i,collectedResults[i])
                finalLog([elabzwResult,rhinodbResult,rtldbResult,protectedSigResult,fileMergerCheckResult,zemi3XtorCheckResult,zMemcheckResult,enableForceCheckerResult,gatherzebustatsresult])
            else:
                rhinodbResult = startMultiProcess(rhinodbcheck,"RhinoDB",args.zcuigeneraldir,args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
                rtldbResult = startMultiProcess(rtldbcheck,"RTLDB",args.zcuigeneraldir,args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
                enableForceCheckerResult = startMultiProcess(enableForceChecker,"forceChecker",args.zcuiscalenedir, args.zcuigeneraldir,timeout=Timeout)
                elabzwResult = startMultiProcess(elabzwcheck,"ElDB",args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
                gatherzebustatsresult = startMultiProcess(gatherZebuStatsCheck,"GatherZebuStats",args.zcuigeneraldir, args.zcuiscalenedir, zebuRoot,timeout=Timeout)
                scltogenmodMapping,gentosclmodMapping,extrascltogenmodMapping = getmoduleMappingResult(moduleMappingResult)
                if scltogenmodMapping == {}:
                    logging.error('module Mapping generation failed or not Invoked.module mapping related checks execution stopped.')
                    isModmapSuccess = False
                if isModmapSuccess:
                    protectedSigResult = startMultiProcess(protectedSignalsCheck,"UTF Signal Protection",args.zcuigeneraldir,args.zcuiscalenedir,scltogenmodMapping,timeout=Timeout)
                    fileMergerCheckResult = startMultiProcess(fileMergerCheck,"File Merger",args.zcuiscalenedir, args.zcuigeneraldir,scltogenmodMapping, gentosclmodMapping,extrascltogenmodMapping,zebuenv,timeout=Timeout)
                    zemi3XtorCheckResult = startMultiProcess(zemi3XtorCheck,"ZEMI3 Xtor",args.zcuiscalenedir, args.zcuigeneraldir, scltogenmodMapping,timeout=Timeout)
                    zMemcheckResult = startMultiProcess(zMemCheck,"zMem",args.zcuigeneraldir, args.zcuiscalenedir, scltogenmodMapping,timeout=Timeout)
                else:
                    protectedSigResult,fileMergerCheckResult,zemi3XtorCheckResult,zMemcheckResult = [False,"Modulemap generation failed!"],[False,"Modulemap generation failed!"],[False,"Modulemap generation failed!"],[False,"Modulemap generation failed!"]
                if isModmapSuccess:
                    protectedSigResult = protectedSigResult.get()
                    fileMergerCheckResult = fileMergerCheckResult.get()
                    zemi3XtorCheckResult = zemi3XtorCheckResult.get()
                    zMemcheckResult = zMemcheckResult.get()
                rhinodbResult = rhinodbResult.get()
                rtldbResult = rtldbResult.get()
                enableForceCheckerResult = enableForceCheckerResult.get()
                elabzwResult = elabzwResult.get()
                gatherzebustatsresult = gatherzebustatsresult.get()
                setSummaryHeader(args.zcuiscalenedir,args.max_partitions)
                resultLog("ElDB",elabzwResult)
                resultLog("RhinoDB",rhinodbResult)
                resultLog("RTLDB",rtldbResult)
                resultLog("UTF Signal Protection",protectedSigResult)
                if protectedSigResult[-1] == "disable":
                    print(protectedSigResultErrorPrintMsg)
                resultLog("File Merger",fileMergerCheckResult)
                resultLog("ZEMI3 Xtor",zemi3XtorCheckResult)
                resultLog("zMem",zMemcheckResult)
                resultLog("Force release",enableForceCheckerResult)
                resultLog("GatherZebuStats",gatherzebustatsresult)
                finalLog([elabzwResult,rhinodbResult,rtldbResult,protectedSigResult,fileMergerCheckResult,zemi3XtorCheckResult,zMemcheckResult,enableForceCheckerResult,gatherzebustatsresult])
        else:
            protectedSigResult=fileMergerCheckResult=zemi3XtorCheckResult=zMemcheckResult=rhinodbResult=rtldbResult=zRtlToEquiCheckResult=elabzwResult=enableForceCheckerResult =gatherzebustatsresult=[None,'',"notrun"]
            if args.rhinodbcheck:
                rhinodbResult = startMultiProcess(rhinodbcheck,"RhinoDB",args.zcuigeneraldir,args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
            if args.elabcheckzw:
                elabzwResult = startMultiProcess(elabzwcheck,"ElDB",args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
            if args.rtldbcheck:
                rtldbResult = startMultiProcess(rtldbcheck,"RTLDB",args.zcuigeneraldir,args.zcuiscalenedir,args.top,zebuenv,timeout=Timeout)
            if args.gatherZebuStatsCheck :
                gatherzebustatsresult = startMultiProcess(gatherZebuStatsCheck,"GatherZebuStats",args.zcuigeneraldir, args.zcuiscalenedir,zebuRoot,timeout=Timeout)
            if args.zRtlToEquiCheck:
                zRtlToEquiCheckResult = startMultiProcess(zRtlToEquiCheck,"zRtlToEqui",args.zcuigeneraldir, args.zcuiscalenedir,zebuenv,timeout=Timeout)
            if args.enableForceChecker:
                enableForceCheckerResult = startMultiProcess(enableForceChecker,"Force release",args.zcuiscalenedir, args.zcuigeneraldir,timeout=Timeout)
            if args.zMemCheck or args.protectedSignalsCheck or args.fileMergerCheck or args.zemi3XtorCheck:
                scltogenmodMapping,gentosclmodMapping,extrascltogenmodMapping = getmoduleMappingResult(moduleMappingResult)
                if scltogenmodMapping == {}:
                    logging.error('module Mapping generation failed or not Invoked.module mapping related checks execution stopped.')
                    isModmapSuccess = False
            if args.protectedSignalsCheck:
                if isModmapSuccess:
                    protectedSigResult = startMultiProcess(protectedSignalsCheck,"UTF Signal Protection",args.zcuigeneraldir,args.zcuiscalenedir,scltogenmodMapping,timeout=Timeout)
                else:
                    protectedSigResult = [False,"Modulemap generation failed!"]
            if args.fileMergerCheck:
                if isModmapSuccess:
                    fileMergerCheckResult = startMultiProcess(fileMergerCheck,"File Merger",args.zcuiscalenedir, args.zcuigeneraldir, scltogenmodMapping, gentosclmodMapping,extrascltogenmodMapping,zebuenv,timeout=Timeout)
                else :
                    fileMergerCheckResult = [False,"Modulemap generation failed!"]
            if args.zemi3XtorCheck:
                if isModmapSuccess:
                    zemi3XtorCheckResult = startMultiProcess(zemi3XtorCheck,"ZEMI3 Xtor",args.zcuiscalenedir, args.zcuigeneraldir, scltogenmodMapping,timeout=Timeout)
                else :
                    zemi3XtorCheckResult = [False,"Modulemap generation failed!"]
            if args.zMemCheck:
                if isModmapSuccess:
                    zMemcheckResult = startMultiProcess(zMemCheck,"zMem",args.zcuigeneraldir, args.zcuiscalenedir, scltogenmodMapping,timeout=Timeout)
                else :
                    zMemcheckResult = [False,"Modulemap generation failed!"]
            collectedResults = defaultdict()
            if args.elabcheckzw:
                elabzwResult = elabzwResult.get()
                collectedResults["ElDB"] = elabzwResult
            if args.rhinodbcheck:
                rhinodbResult = rhinodbResult.get()
                collectedResults["RhinoDB"] = rhinodbResult
            if args.rtldbcheck:
                rtldbResult = rtldbResult.get()
                collectedResults["RTLDB"] = rtldbResult
            if args.protectedSignalsCheck:
                if isModmapSuccess:
                    protectedSigResult = protectedSigResult.get()
                collectedResults["UTF Signal Protection"] = protectedSigResult
            if protectedSigResult[-1] == "disable":
                print(protectedSigResultErrorPrintMsg)
            if args.fileMergerCheck:
                if isModmapSuccess:
                    fileMergerCheckResult = fileMergerCheckResult.get()
                collectedResults["File Merger"] = fileMergerCheckResult
            if args.zemi3XtorCheck:
                if isModmapSuccess:
                    zemi3XtorCheckResult = zemi3XtorCheckResult.get()
                collectedResults["ZEMI3 Xtor"] = zemi3XtorCheckResult
            if args.zRtlToEquiCheck:
                zRtlToEquiCheckResult = zRtlToEquiCheckResult.get()
                collectedResults["zRtlToEqui"] = zRtlToEquiCheckResult
            if args.zMemCheck:
                if isModmapSuccess:
                    zMemcheckResult = zMemcheckResult.get()
                collectedResults["zMem"] = zMemcheckResult
            if args.enableForceChecker:
                enableForceCheckerResult = enableForceCheckerResult.get()
                collectedResults["Force"] = enableForceCheckerResult
            if args.gatherZebuStatsCheck:
                gatherzebustatsresult = gatherzebustatsresult.get()
                collectedResults["GatherZebuStats"] = gatherzebustatsresult
            setSummaryHeader(args.zcuiscalenedir,args.max_partitions)
            for i in collectedResults:
                resultLog(i,collectedResults[i])
            finalLog([elabzwResult,rhinodbResult,rtldbResult,protectedSigResult,fileMergerCheckResult,zemi3XtorCheckResult,zRtlToEquiCheckResult,zMemcheckResult,enableForceCheckerResult,gatherzebustatsresult])
main()
