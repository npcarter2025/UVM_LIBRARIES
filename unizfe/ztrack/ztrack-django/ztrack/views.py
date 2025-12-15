# -*- coding: utf-8 -*-
from __future__ import unicode_literals
from django.http import HttpResponse
from django.shortcuts import render
from django.template import loader
from utils.ztrack_utils import *
from django.db import connection
from django.core.paginator import Paginator, EmptyPage, PageNotAnInteger
import django.apps

# Create your views here.

def index(request):
    template   = loader.get_template('ztrack/index.html')
    context    = { }
    return HttpResponse(template.render(context, request))

def zExtractIndex(request):
    return zExtractCompileTime(request)

def zExtractCompileTime(request):
    template       = loader.get_template('ztrack/zExtractBase.html')
    viewHash       = getZExtractCompileTime()
    versionsHash   = getZExtractVersionDetails()
    columnMapping  = getZTrackHeadersMap()
    stageName      = "compileTime"
    newColumnNames = mapHeaders( columnMapping[stageName], viewHash['cost_types'] )
    versionColumns = mapHeaders( columnMapping[stageName],versionsHash.keys() )
    versionsArray  = mergeForTranspose( versionColumns , versionsHash.values() )
    context        = {
            'columnNames':      newColumnNames ,
            'rows':             viewHash['stages_rows'].values() ,
            'tableName':        stageName,
            'viewName':         stageName,
            'versionsArray':    versionsArray,
            }
    return HttpResponse(template.render(context, request))

def zExtractFESummary(request):
    template           = loader.get_template('ztrack/zExtractBase.html')
    overAllHashs       = getFESummary()
    stageName          = "FESummary"
    columnMapping      = getZTrackHeadersMap()
    maxColumnNames     = mapHeaders( columnMapping[stageName] , overAllHashs['fe_max_cost_types'] )
    regularColumnNames = mapHeaders( columnMapping[stageName] , overAllHashs['fe_type_max_cost_types'] )
    context      = {
            'viewName':                 'feSummary' ,
            'fe_max_cost_types':        maxColumnNames,
            'fe_type_max_cost_types':   regularColumnNames,
            'max_rows':                 overAllHashs['max_rows'].values() ,
            'reg':                      overAllHashs['rows']['reg'].values() ,
            'lut':                      overAllHashs['rows']['lut'].values() ,
            'memsize':                  overAllHashs['rows']['memsize'].values() ,
            'm18x18':                   overAllHashs['rows']['m18x18'].values() ,
            'buft':                     overAllHashs['rows']['buft'].values() ,
            'bufg':                     overAllHashs['rows']['bufg'].values() ,
            'nbio':                     overAllHashs['rows']['nbio'].values() ,
            'nbzv':                     overAllHashs['rows']['nbzv'].values() ,
            'nbbb':                     overAllHashs['rows']['nbme'].values() ,
            'nbme':                     overAllHashs['rows']['dsp48'].values()
    }
    return HttpResponse(template.render(context, request))

def zExtractFEBundles(request):
    template       = loader.get_template('ztrack/zExtractBase.html')
    bundleSummary  = getFEBundleSummary()
    columnMapping  = getZTrackHeadersMap()
    stageName      = "feBundles"
    newColumnNames = mapHeaders( columnMapping[stageName], bundleSummary['keys'] )
    context    = {
            'viewName':   stageName ,
            'bundleKeys': newColumnNames,
            'bundleRows': bundleSummary['rows'].values(),
    }
    return HttpResponse(template.render(context, request))

def zExtractBESummary(request):

    stageName           = "BESummary"
    columnMapping       = getZTrackHeadersMap()
    zTopBuildCostHashs  = getZTopBuildCost()
    zCoreIOMatrixHash   = getZCoreIOSummary()
    zTopClusteringHash  = getZTopClusteringSummary()
    zTopBuildKeys       = mapHeaders( columnMapping[stageName], zTopBuildCostHashs['cost_types'] )
    zCoreIOMatrixKeys   = mapHeaders( columnMapping[stageName], zCoreIOMatrixHash['keys'] )
    zTopClusteringKeys  = mapHeaders( columnMapping[stageName], zTopClusteringHash['keys'] )

    zParCommon          = getCommonZMetricsParams( 'tools/zMetrics/zPar_metrics.xml' )
    zParArray           = mergeForTranspose( zParCommon.keys() , zParCommon.values() )

    zTimeCommon         = getCommonZMetricsParams( 'tools/zMetrics/zTime_metrics.xml' )
    zTimeArray          = mergeForTranspose( zTimeCommon.keys() , zTimeCommon.values() )

    zTopBuildCommon     = getCommonZMetricsParams( 'tools/zMetrics/zTopBuild_metrics.xml' )
    zTopBuildArray      = mergeForTranspose( zTopBuildCommon.keys() , zTopBuildCommon.values() )

    template            = loader.get_template('ztrack/zExtractBase.html')
    context             = {
            'viewName':             'BESummary' ,
            'zTimeArray':           zTimeArray,
            'zParArray':            zParArray,
            'zTopBuildArray':       zTopBuildArray,
            'zTopBuildKeys':        zTopBuildKeys,
            'zTopBuildValues':      zTopBuildCostHashs['cores_cost'].values(),
            'zCoreIOMatrixKeys':    zCoreIOMatrixKeys,
            'zCoreIOMatrixValues':  zCoreIOMatrixHash['rows'],
            'zTopClusteringKeys':   zTopClusteringKeys,
            'zTopClusteringValues': zTopClusteringHash['rows'],
    }
    return HttpResponse(template.render(context, request))

def zExtractZMem(request):
    template   = loader.get_template('ztrack/zExtractBase.html')
    context    = {
            'viewName':   'zMem'
    }
    return HttpResponse(template.render(context, request))

def zExtractHREF(request):
    template       = loader.get_template('ztrack/zExtractBase.html')
    hrefSummary    = getHrefSummary()
    columnMapping  = getZTrackHeadersMap()
    stageName      = "HREF"
    newColumnNames = mapHeaders( columnMapping[stageName], hrefSummary['keys']  )
    context        = {
            'viewName':   stageName,
            'hrefKeys':   newColumnNames,
            'hrefRows':   hrefSummary['rows'].values(),
    }
    return HttpResponse(template.render(context, request))

def zExtractDPI(request):
    template   = loader.get_template('ztrack/zExtractBase.html')
    dpiSummary = getDpiSummary()
    columnMapping  = getZTrackHeadersMap()
    stageName      = "DPI"
    newColumnNames = mapHeaders( columnMapping[stageName], dpiSummary['keys']  )
    context    = { 
            'viewName':   stageName ,
            'dpiKeys':    newColumnNames,
            'dpiRows':    dpiSummary['rows'].values(),
    }
    return HttpResponse(template.render(context, request))

def zExtractSVA(request):
    template   = loader.get_template('ztrack/zExtractBase.html')
    context    = {
            'viewName':   'SVA'
    }
    return HttpResponse(template.render(context, request))

def zExtractFPGA(request):
    template        = loader.get_template('ztrack/zExtractBase.html')
    fpgaCostHashs   = getFPGACost()
    stageName       = "FPGAzExtract"
    columnMapping   = getZTrackHeadersMap()
    newColumnNames  = mapHeaders( columnMapping[stageName], fpgaCostHashs['cost_types'] )
    context         = {
            'viewName':     'FPGA',
            'FPGAKeys':     newColumnNames,
            'FPGAValues':   fpgaCostHashs['fpgas_cost'].values() ,
    }
    return HttpResponse(template.render(context, request))

def zExtractDiskReport(request):
    template   = loader.get_template('ztrack/zExtractBase.html')
    context    = {
            'viewName':   'DiskReport'
    }
    return HttpResponse(template.render(context, request))

def showResourcesPerStage(request):
    template            = loader.get_template('ztrack/showResourcesPerStage.html')
    moduleCostsHashs    = getModuleInstanceCosts()
    zTopBuildCostHashs  = getZTopBuildCost()
    zCoreBuildCostHashs = getZCoreBuildCost()
    zCoreTotalCostHash  = zCoreBuildCostHashs['total_cost']
    fpgaCostHashs       = getFPGACost()
    stageName           = "Module Cost Analysis Per Stage"
    columnMapping       = getZTrackHeadersMap()
    costKeys            = mapHeaders( columnMapping[stageName], moduleCostsHashs['cost_types'] )
    instCostKeys        = mapHeaders( columnMapping[stageName], moduleCostsHashs['inst_cost_types'] )
    zCoreBuildKeys      = mapHeaders( columnMapping[stageName], zCoreBuildCostHashs['cost_types'] )
    zTopBuildKeys       = mapHeaders( columnMapping[stageName],  zTopBuildCostHashs['cost_types'] )
    FPGAKeys            = mapHeaders( columnMapping[stageName], fpgaCostHashs['cost_types'] )


    context   = {
            'costKeys':                   costKeys,
            'instCostKeys':               instCostKeys ,
            'moduleCostsHashValues':      moduleCostsHashs['modules_cost'].values() ,
            'moduleInstCostsHashValues':  moduleCostsHashs['mod_insts_cost'].values() ,
            'zTopBuildKeys':              zTopBuildKeys,
            'zTopBuildValues':            zTopBuildCostHashs['cores_cost'].values() ,
            'zCoreBuildKeys':             zCoreBuildKeys,
            'zCoreBuildValues':           zCoreBuildCostHashs['zcores_cost'].values() ,
            'FPGAKeys':                   FPGAKeys,
            'FPGAValues':                 fpgaCostHashs['fpgas_cost'].values() ,
            }
    return HttpResponse(template.render(context, request))


def zTrackDB(request):
    template         = loader.get_template('ztrack/zTrackDB.html')
    tableNames       = getAllTableNames()
    context          = {
            'tableNames':             tableNames
    }
    return HttpResponse(template.render(context, request))

def showModuleCosts(request):
    template         = loader.get_template('ztrack/showModuleCosts.html')
    moduleCostsHashs = getModuleInstanceCosts()
    stageName        = "Module Cost Analysis"
    columnMapping    = getZTrackHeadersMap()
    costKeys         = mapHeaders( columnMapping[stageName], moduleCostsHashs['cost_types'] )
    instCostKeys     = mapHeaders( columnMapping[stageName], moduleCostsHashs['inst_cost_types'] )
    context          = {
            'costKeys':                   costKeys,
            'instCostKeys':               instCostKeys,
            'moduleCostsHashValues':      moduleCostsHashs['modules_cost'].values() ,
            'moduleInstCostsHashValues':  moduleCostsHashs['mod_insts_cost'].values() ,
    }
    return HttpResponse(template.render(context, request))

def showTable(request):
    limit       = 20
    tableName   = re.sub('/ztrack/showTable_','',request.path)
    modelClass  = django.apps.apps.get_model('ztrack',tableName)
    fieldNames  = getAllFieldsNames(modelClass)
    allList     = modelClass.objects.all()
    paginator   = Paginator(allList, limit) # Show {limit} contacts per page
    page        = request.GET.get('page', 1)

    try:
        toDisplay = paginator.page(page)
    except PageNotAnInteger:
        # If page is not an integer, deliver first page.
        toDisplay = paginator.page(1)
    except EmptyPage:
        # If page is out of range (e.g. 9999), deliver last page of results.
        toDisplay = paginator.page(paginator.num_pages)

    rows      = getTableViewRows( toDisplay , fieldNames )
    template  = loader.get_template('ztrack/showTable.html')
    context   = {
            'toDisplay':   toDisplay  ,
            'tableName':   tableName  ,
            'columnNames': fieldNames ,
            'rows':        rows       ,
            'next_page':   int(page)+1 ,
            'prev_page':   int(page)-1 ,
            'path':        request.path
            }
    return HttpResponse(template.render(context, request))

def faq(request):
    template  = loader.get_template('ztrack/faq.html')
    context   = {}
    return HttpResponse(template.render(context, request))

def detail(request, question_id):
    return HttpResponse("You're looking at question %s." % question_id)

def results(request, question_id):
    response = "You're looking at the results of question %s."
    return HttpResponse(response % question_id)

def vote(request, question_id):
    return HttpResponse("You're voting on question %s." % question_id)
