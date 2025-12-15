import sqlite3 , time , os , re ,operator ,base64 ,json
from lxml import etree, html
from xml.dom import minidom
from django.db import connection
from django.core.exceptions import ObjectDoesNotExist
from ztrack.models import *
##################################################################################
##################################################################################
##################################################################################
class SQLTable:
    def __init__(self,name):
        self.name 	     = name
        self.columnNames2Idx = {}
        self.columnIdx2Name  = {}
        self.rows 	     = []

    def getColumnNames(self,cursor):
        res  = cursor.execute('select * from ' + self.name + ' ;')
        for idx,val in enumerate(res.description):
            self.columnNames2Idx[val[0]] = idx
            self.columnIdx2Name[idx]     = val[0]

    def getRows(self,cursor,limit=50,offset=0):
        self.rows = cursor.execute('select * from ' + self.name + ' LIMIT ' + str(limit) + ' OFFSET ' + str(offset) + ' ;').fetchall()

##################################################################################
##################################################################################
##################################################################################
class zTrackDB:
    def __init__(self,file=False):
        if file is False:
            self.conn    = connection
            self.cursor  = connection.cursor()
        else:
            self.conn    = sqlite3.connect(file)
            self.cursor  = self.conn.cursor()
        self.tables  = {}
        self.__getAllTableNames()
##################################################################################
##################################################################################
    def __getAllTableNames(self):
        res        = self.cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
        tableNames = []
        for idx,val in enumerate(res.fetchall()):
            tableNames.append( str( val[0] ) )
        for idx,val in enumerate( tableNames ):
            table = SQLTable( val )
            table.getColumnNames( self.cursor )
            self.tables[table.name] = table
##################################################################################
    def getTableRows(self,tableName,limit=50,offset=0):
        self.tables[tableName].getRows(self.cursor,limit,offset)
##################################################################################
    def getAllTablesRows(self,limit=50,offset=0):
        for key,val in self.tables.items():
            val.getRows(self.cursor,limit,offset)



##################################################################################
import django
def getAllTableNames():
    tableNames = []
    tmpNames   = django.apps.apps.get_models()
    for className in tmpNames:
        name     = className.__name__
        appLabel = className._meta.app_label
        if appLabel == 'ztrack' and name != 'DjangoMigrations':
            tableNames.append(name)
    return tableNames

def getAllFieldsNames(modelClass):
    fields = []
    for field in modelClass._meta.fields:
        columnName = str(field.db_column)
        if columnName != 'none' and columnName != 'None' and columnName is not None:
            fields.append( columnName )
    return fields

def getTableViewRows( toDisplay , columnNames ):
    rows = []
    for row in toDisplay:
        tmpRow = []
        for columnName in columnNames:
            if columnName != 'none' and columnName != 'None' and columnName is not None:
                tmpRow.append( row.__dict__[columnName.lower()] )
        rows.append(tmpRow)
    return rows

##################################################################################
##################################################################################
##################################################################################

def getModuleInstanceCosts():
    output              = {}
    modules_cost        = {}
    mod_insts_cost      = {}
    number_of_insts     = {}
    modules             = Designmodulestbl.objects.all()
    cost_types          = [ 'name' , 'reg'  , 'lut'  , 'memsize' , 'm18x18' , 'buft' , 'bufg' , 'nbio' , 'nbzv' , 'nbbb' , 'nbme' , 'dsp48' ]
    inst_cost_types     = [ 'name' , 'num_of_inst' , 'reg'  , 'lut'  , 'memsize' , 'm18x18' , 'buft' , 'bufg' , 'nbio' , 'nbzv' , 'nbbb' , 'nbme' , 'dsp48' ]

    for module in modules:
        moduleName = module.module_name
        try:
            moduleCost = Frontendsummarytbl.objects.get( name=moduleName )
        except ObjectDoesNotExist:
            continue
        number_of_insts[moduleName] = 0
        modules_cost[moduleName]    = []
        mod_insts_cost[moduleName]  = []
        moduleInstances             = Moduleinstancestbl.objects.filter( module_id = module.module_id )
        num                         = len(moduleInstances)
        for costType in cost_types:
            if costType == 'name':
                modules_cost[moduleName].append( moduleName )
                continue
            modules_cost[moduleName].append( moduleCost.__dict__[costType] )
        for item in enumerate( modules_cost[moduleName] ):
            if item[0] == 0:
                mod_insts_cost[moduleName].append( moduleName )
                mod_insts_cost[moduleName].append( num )
                continue
            mod_insts_cost[moduleName].append( num * item[1] )

    output['mod_insts_cost']    = mod_insts_cost
    output['modules_cost']      = modules_cost
    output['cost_types']        = cost_types
    output['inst_cost_types']   = inst_cost_types
    return output


def getZTopBuildCost():
    output     = {}
    cores      = Ztopbuildtbl.objects.all()
    cost_types = [ 'zcore' , 'reg'  , 'lut'  , 'ramlut' , 'lut6' , 'muxcy' , 'bram' , 'dsp' , 'lut_w_o_weighting' , 'io' ]
    cores_cost  = {}
    total_hash  = {}
    for zcore in cores:
        coreName            = zcore.zcore
        cores_cost[coreName] = []
        for costType in cost_types:
            if costType == 'zcore':
                cores_cost[coreName].append( coreName )
                continue
            cores_cost[coreName].append( zcore.__dict__[costType] )

    output['cost_types'] = cost_types
    output['cores_cost'] = cores_cost
    return output

def getZCoreBuildCost():
    output       = {}
    cost_types   = [ 'fpga' , 'reg'  , 'muxf78' , 'lut' , 'muxcy' , 'ramlut' , 'bram' , 'dsp' , 'cut' , 'controls_set' , 'ac_reg_overall' ,  'lut_w_o_weighting' ]
    zcores_cost  = {}
    fpgas        = Zcorebuildnetlistsumtbl.objects.all()
    total_hash   = {}
    for fpga in fpgas:
        fpgaName = fpga.fpga_name
        if re.search('SEPARATOR',fpgaName) or re.search('SUM',fpgaName):
            continue
        try:
            regTable = Zcorebuildnetlistregtbl.objects.get( fpga_name=fpgaName )
        except ObjectDoesNotExist:
            regTable = None

        try:
            lutTable = Zcorebuildnetlistluttbl.objects.get( fpga_name=fpgaName )
        except ObjectDoesNotExist:
            lutTable = None
        try:
            totTable = Zcorebuildnetlisttottbl.objects.get( fpga_name=fpgaName )
        except ObjectDoesNotExist:
            totTable = None

        zcores_cost[fpgaName] = []
        value                 = ''
        for costType in cost_types:
            if total_hash.get(costType,None) is None and costType != 'fpga':
                total_hash[costType] = 0

            if costType == 'fpga':
                value = fpgaName
            elif costType == 'cut':
                if totTable is None:
                    value = '0'
                else:
                    value = totTable.cut
            elif costType == 'ac_reg_overall':
                if regTable is None:
                    value = '0'
                else:
                    value = regTable.ac_reg_overall
            elif costType == 'lut_w_o_weighting':
                if lutTable is None:
                    value = '0'
                else:
                    value = lutTable.lut_w_o_weighting
            else:
                value = fpga.__dict__[costType]

            value = str( value )
            m     = None

            if value == 'None':
                value = '0'
            else:
                m = re.search('\s*(\d+)\s*',value)

            if costType == 'fpga':
                zcores_cost[fpgaName].append( value )
                continue
            if m is None:
                value = int( value )
            else:
                value = int ( m.group(1) )

            zcores_cost[fpgaName].append( value )
            if costType != 'fpga':
                total_hash[costType] += value

    output['cost_types']  = cost_types
    output['zcores_cost'] = zcores_cost
    output['total_cost']  = total_hash
    return output

def getFPGACost():
    output     = {}
    fpgas      = Fpgaslrstatstbl.objects.all()
    cost_types = [ 'fpga' , 'reg'  , 'lut'  , 'lut6' , 'bram' ,'mem_size' , 'm18x18' , 'bufg' , 'buft' , 'nbio' , 'nbbb' , 'nbzv' , 'nbme' , 'dsp48' ]
    fpgas_cost = {}
    for fpga in fpgas:
        fpgaName             = fpga.fpga_name
        fpgaName             = re.sub('.*\.|_core','',fpgaName)
        fpgaName             = re.sub('U','UNIT',fpgaName)
        fpgaName             = re.sub('M','MOD',fpgaName)
        fpgaName             = re.sub('_','.',fpgaName)
        fpgas_cost[fpgaName] = []
        for costType in cost_types:
            if costType == 'fpga':
                fpgas_cost[fpgaName].append( fpgaName )
                continue
            fpgas_cost[fpgaName].append( fpga.__dict__[costType] )

    output['cost_types'] = cost_types
    output['fpgas_cost'] = fpgas_cost
    return output

def getCommonZMetricsParams( fileName ):
    myHash = {}
    objs = Commonparamstbl.objects.filter(key__regex= fileName + ".*" )
    for obj in objs:
        key = re.sub(fileName,'',obj.key)
        key = re.sub(r"^\.",'',key)
        val = obj.value
        myHash[key] = val

    return myHash


def perPageCost( moduleCostsHashs , zTopBuildCostHashs , zCoreBuildCostHashs , fpgaCostHashs ):
    output      = {}
    cost_types  = [ 'stage' , 'reg'  , 'lut' , 'lut6' , 'memsize' , 'm18x18' , 'buft' , 'bufg' , 'nbio' , 'nbzv' , 'nbbb' , 'nbme' , 'dsp48' ,
                    'bram'  , 'mem_size' , 'muxf78' , 'muxcy' , 'ramlut' , 'dsp' , 'cut' , 'controls_set' , 'ac_reg_overall' ,  'lut_w_o_weighting' , 'io' ]
def getZExtractVersionDetails():
    myHash = { "VCS VERSION DETAILS": "N/A" , "VERDI VERSION DETAILS": "N/A" , "ZEBU VERSION DETAILS": "N/A" }

    for key in myHash.keys():
        try:
            obj = Commonparamstbl.objects.get( key=key )
            myHash[key] = obj.value.encode(encoding='UTF-8',errors='strict')
        except ObjectDoesNotExist:
            continue

    for key in myHash.keys():
        version = None
        if myHash[key] == "N/A":
            continue
        elif key == "VCS VERSION DETAILS":
            version = re.search(r'.*vcs\s*script\s*version\s*:(.*).*',myHash[key])
        elif key == "VERDI VERSION DETAILS":
            version = re.search(r'Verdi_(.*)\s*for',myHash[key])
        elif key == "ZEBU VERSION DETAILS":
            version = re.search(r'.*ZeBu\s*Compiler\s*User\s*Interface(.*)\s*build.*',myHash[key])

        if version is not None:
            myHash[key] = version.groups()[0]

    return myHash



def getZExtractCompileTime():
    output      = {}
    cost_types  = [ 'stage_name' , 'time' , 'total_percent' , 'total_wo' , 'total_wo_percent' , 'max_time' , 'max_time_wo' ]
    stages_rows = {}
    stages      = Stageprofilertbl.objects.all()
    for stage in stages:
        stageName = stage.stage_name
        stages_rows[stageName] = []
        for costType in cost_types:
            if costType == 'stage_name':
                stages_rows[stageName].append( stageName )
                continue
            stages_rows[stageName].append( stage.__dict__[costType] )

    output['cost_types']  = cost_types
    output['stages_rows'] = stages_rows
    return output

def getFESummary():
    output                  = {}
    fe_max_cost_types       = ['name' , 'type' , 'value']
    fe_type_max_cost_types  = ['name' , 'reg'  , 'lut'  , 'memsize' , 'm18x18' , 'buft' , 'bufg' , 'nbio' , 'nbzv' , 'nbbb' , 'nbme' , 'dsp48' ]
    max_rows                = {}
    rows                    = {}
    rows['reg']             = {}
    rows['lut']             = {}
    rows['memsize']         = {}
    rows['m18x18']          = {}
    rows['buft']            = {}
    rows['bufg']            = {}
    rows['nbio']            = {}
    rows['nbzv']            = {}
    rows['nbbb']            = {}
    rows['nbme']            = {}
    rows['dsp48']           = {}

    for costType in fe_type_max_cost_types:
        if costType == 'name':
            continue

        results                 = Frontendsummarytbl.objects.order_by('-' + costType )[0:3]
        if not results:
            continue
        max_rows[costType]      = [ results[0].name , costType , results[0].__dict__[costType] ]
        for module in results:
            moduleName = module.name
            tmpHash    = rows[costType]
            for cost in fe_type_max_cost_types:
                if cost == 'name':
                    tmpHash[moduleName] = [ moduleName ]
                    continue
                tmpHash[moduleName].append( module.__dict__[cost] )

    output['fe_max_cost_types']      = fe_max_cost_types
    output['fe_type_max_cost_types'] = fe_type_max_cost_types
    output['max_rows']               = max_rows
    output['rows']                   = rows
    return output


def getZTimeSummary():
    output = {}
    try:
        output['Memory Longest path']    = Commonparamstbl.objects.get( exec_name='zTime' , key='tools/zMetrics/zTime_metrics.xml.longestMemoryPeriod' ).value
        output['Memory [KB]']            = Commonparamstbl.objects.get( exec_name='zTime' , key='tools/zMetrics/zTime_metrics.xml.totalMemoryInKB' ).value
        output['Run Time']               = Commonparamstbl.objects.get( exec_name='zTime' , key='tools/zMetrics/zTime_metrics.xml.userEndTime' ).value
        output['Driver Clk Freq [KHz]']  = Commonparamstbl.objects.get( exec_name='zTime' , key='tools/zMetrics/zTime_fpga_metrics.xml.driverClockFrequencyKHz' ).value
        output['Dirver Clk Period [ns]'] = Commonparamstbl.objects.get( exec_name='zTime' , key='tools/zMetrics/zTime_fpga_metrics.xml.driverClockPeriodNs' ).value
    except Commonparamstbl.DoesNotExist:
        output['Memory Longest path']    = 'N/A'
        output['Memory [KB]']            = 'N/A'
        output['Run Time']               = 'N/A'
        output['Driver Clk Freq [KHz]']  = 'N/A'
        output['Driver Clk Period [ns]'] = 'N/A'

    return output

def getZParSummary():
    output = {}
    try:
        output['Memory [KB]']  = Commonparamstbl.objects.get( exec_name='zPar' , key='tools/zMetrics/zPar_metrics.xml.totalMemoryInKB' ).value
        output['Run Time']     = Commonparamstbl.objects.get( exec_name='zPar' , key='tools/zMetrics/zPar_metrics.xml.userEndTime' ).value
    except Commonparamstbl.DoesNotExist:
        output['Memory [KB]']  = 'N/A'
        output['Run Time']     = 'N/A'

    return output

def getZCoreIOSummary():
    output          = {}
    cores           = Zcorebuildiomatrixtbl.objects.all()
    output['keys']  = [ 'fpga_name' , 'cut'  , 'logical'  , 'estimate' , 'deviat' , 'status' ]
    output['rows']  = []
    for core in cores:
        if re.search('SEPARATOR',core.fpga_name):
            continue

        row = []
        for key in output['keys']:
            row.append( getattr(core,key ))

        output['rows'].append(row)

    return output

def getZTopClusteringSummary():
    output          = {}
    cores           = Ztopclusteringtbl.objects.all()
    output['keys']  = [ 'part_name' , 'lut' , 'lut6' , 'ram' , 'reg' , 'dsp' , 'ramlut' , 'fwc_ip_num' , 'fwc_ip_bits' , 'zrm_slots' , 'zrm_ports' , 'io' , 'status' ]
    output['rows']  = []
    for core in cores:
        if re.search('SEPARATOR',core.part_name):
            continue

        row = []
        for key in output['keys']:
            row.append( getattr(core,key ))

        output['rows'].append(row)

    return output





def getZTopBuildSummary():
    output               = {}
    zTopBuildHash        = getZTopBuildCost()
    output['cost_types'] = zTopBuildHash['cost_types']
    total_cost           = {}
    for key in zTopBuildHash['cores_cost'].keys():
        values = zTopBuildHash['cores_cost'][key]
        for idx,costType in enumerate(zTopBuildHash['cost_types']):
            if costType == 'zcore':
                continue
            else:
                if total_cost.get(costType,None) is None:
                    total_cost[costType]  = values[idx]
                else:
                    total_cost[costType] += values[idx]

    output['total_cost'] = total_cost
    return output


def getDpiSummary():
    output = {}
    keys   = ['idx' , 'module' , 'function name' , 'inst name' , 'file' , 'line' ]
    idx    = 0
    rows   = {}
    dpis   = Dpitbl.objects.all()
    for idx,dpi in enumerate(dpis):
        rows[idx] = [ idx ]
        instance  = dpi.instance
        module    = instance.module
        rows[idx].append( module.module_name )
        rows[idx].append( dpi.func_name )
        rows[idx].append( instance.instance_name )
        rows[idx].append( module.source_file_path )
        rows[idx].append( dpi.line_number )

    output['keys'] = keys
    output['rows'] = rows
    return output

def getHrefSummary():
    output = {}
    keys   = ['idx' , 'module_name' , 'href_count' ]
    idx    = 0
    rows   = {}
    hrefs  = Hreftbl.objects.all()
    for idx,href in enumerate(hrefs):
        rows[idx] = [ idx ]
        rows[idx].append( href.module_name )
        rows[idx].append( href.href_count )

    output['keys'] = keys
    output['rows'] = rows
    return output

def getFEBundleSummary():
    output  = {}
    keys    = ['idx' , 'start_time' , 'end_time' , 'number_of_modules' , 'total_memory' , 'rss_memory' , 'data_memory' ]
    idx     = 0
    rows    = {}
    bundles = Febundletbl.objects.all()
    for idx,bundle in enumerate(bundles):
        rows[idx] = [ idx ]
        rows[idx].append( bundle.start_time )
        rows[idx].append( bundle.end_time )
        rows[idx].append( bundle.number_of_modules )
        rows[idx].append( bundle.total_memory )
        rows[idx].append( bundle.rss_memory )
        rows[idx].append( bundle.data_memory )

    output['keys'] = keys
    output['rows'] = rows
    return output

def getZTrackHeadersMap():
    myDir  = os.path.dirname(__file__ )
    myHash = json.load(open(myDir + "/zTrackHeadersMap.json"))
    return myHash

def mapHeaders( zTrackHeadersMap , columnNames ):
    newColumnNames = []
    for name in columnNames:
        newColumnNames.append( zTrackHeadersMap[name] )
    return newColumnNames

def mergeForTranspose( headers , values ):
    array = []
    for idx,val in enumerate(headers):
        array.append([headers[idx],values[idx]])
    return array
