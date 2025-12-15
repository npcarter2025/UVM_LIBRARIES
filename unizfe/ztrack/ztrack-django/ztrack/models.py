# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey has `on_delete` set to the desired behavior.
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from __future__ import unicode_literals

from django.db import models
from django.db.models.deletion import CASCADE
#from compositefk.fields import CompositeForeignKey, RawFieldValue, LocalFieldValue, CompositeOneToOneField

class Clocktoclocktbl(models.Model):
    from_clock = models.IntegerField(db_column='FROM_CLOCK')  # Field name made lowercase.
    to_clock = models.IntegerField(db_column='TO_CLOCK')  # Field name made lowercase.
    p2p_number_of_driver_clocks = models.IntegerField(db_column='P2P_NUMBER_OF_DRIVER_CLOCKS')  # Field name made lowercase.
    p2n_number_of_driver_clocks = models.IntegerField(db_column='P2N_NUMBER_OF_DRIVER_CLOCKS')  # Field name made lowercase.
    n2n_number_of_driver_clocks = models.IntegerField(db_column='N2N_NUMBER_OF_DRIVER_CLOCKS')  # Field name made lowercase.
    n2p_number_of_driver_clocks = models.IntegerField(db_column='N2P_NUMBER_OF_DRIVER_CLOCKS')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ClockToClockTbl'
        unique_together = (('from_clock', 'to_clock', 'compilation_timestamp'),)


class Clocksrelationstbl(models.Model):
    clock_name = models.TextField(db_column='CLOCK_NAME')  # Field name made lowercase.
    clock_id = models.IntegerField(db_column='CLOCK_ID')  # Field name made lowercase.
    hierarchical_path = models.TextField(db_column='HIERARCHICAL_PATH')  # Field name made lowercase.
    virtual_frequency = models.TextField(db_column='VIRTUAL_FREQUENCY')  # Field name made lowercase.
    multicycle_of_driver_clock = models.IntegerField(db_column='MULTICYCLE_OF_DRIVER_CLOCK')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ClocksRelationsTbl'
        unique_together = (('clock_id', 'compilation_timestamp'),)


class Commonparamstbl(models.Model):
    key = models.TextField(db_column='KEY')  # Field name made lowercase.
    value = models.TextField(db_column='VALUE')  # Field name made lowercase.
    exec_name = models.TextField(db_column='EXEC_NAME')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    def attrs(self):
        for attr, value in self.__dict__.iteritems():
            yield attr, value

    class Meta:
        managed = False
        db_table = 'CommonParamsTbl'
        unique_together = (('key', 'value', 'exec_name', 'compilation_timestamp'),)


class Compprocinfotbl(models.Model):
    cmd = models.TextField(db_column='CMD')  # Field name made lowercase.
    cmdid = models.IntegerField(db_column='CMDID')  # Field name made lowercase.
    commandexecutable = models.TextField(db_column='COMMANDEXECUTABLE')  # Field name made lowercase.
    host = models.TextField(db_column='HOST')  # Field name made lowercase.
    processid = models.IntegerField(db_column='PROCESSID')  # Field name made lowercase.
    maxmemory = models.TextField(db_column='MAXMEMORY')  # Field name made lowercase.
    consumptiontime = models.TextField(db_column='CONSUMPTIONTIME')  # Field name made lowercase.
    invocationtime = models.TextField(db_column='INVOCATIONTIME')  # Field name made lowercase.
    actuastartime = models.TextField(db_column='ACTUASTARTIME')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'CompProcInfoTbl'


class Compilationstbl(models.Model):
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP', unique=True)  # Field name made lowercase.
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'CompilationsTbl'


class Coresandfpgastbl(models.Model):
    core_id = models.IntegerField(db_column='CORE_ID')  # Field name made lowercase.
    core_name = models.TextField(db_column='CORE_NAME')  # Field name made lowercase.
    fpga_id = models.IntegerField(db_column='FPGA_ID')  # Field name made lowercase.
    fpga_name = models.TextField(db_column='FPGA_NAME')  # Field name made lowercase.
    board_id = models.IntegerField(db_column='BOARD_ID')  # Field name made lowercase.
    board_name = models.TextField(db_column='BOARD_NAME')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'CoresAndFpgasTbl'
        unique_together = (('core_id', 'fpga_id', 'board_id', 'compilation_timestamp'),)



class Coveragegroupinstancetbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    name = models.TextField(db_column='NAME')  # Field name made lowercase.
    flop_number = models.IntegerField(db_column='FLOP_NUMBER')  # Field name made lowercase.
    gate_number = models.IntegerField(db_column='GATE_NUMBER')  # Field name made lowercase.
    state_number = models.IntegerField(db_column='STATE_NUMBER')  # Field name made lowercase.
    xmr_number = models.IntegerField(db_column='XMR_NUMBER')  # Field name made lowercase.
    source_file = models.TextField(db_column='SOURCE_FILE')  # Field name made lowercase.
    source_line = models.IntegerField(db_column='SOURCE_LINE')  # Field name made lowercase.
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    cover_group_id = models.IntegerField(db_column='COVER_GROUP_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'CoverageGroupInstanceTbl'
        unique_together = (('name', 'module_id', 'compilation_timestamp'),)


class Coveragegrouptbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    name = models.TextField(db_column='NAME')  # Field name made lowercase.
    source_file = models.TextField(db_column='SOURCE_FILE')  # Field name made lowercase.
    source_line = models.IntegerField(db_column='SOURCE_LINE')  # Field name made lowercase.
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    cover_group_id = models.IntegerField(db_column='COVER_GROUP_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'CoverageGroupTbl'
        unique_together = (('name', 'module_id', 'compilation_timestamp'), ('cover_group_id', 'compilation_timestamp'),)


class Coveragepropertytbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    name = models.TextField(db_column='NAME')  # Field name made lowercase.
    flop_number = models.IntegerField(db_column='FLOP_NUMBER')  # Field name made lowercase.
    gate_number = models.IntegerField(db_column='GATE_NUMBER')  # Field name made lowercase.
    state_number = models.IntegerField(db_column='STATE_NUMBER')  # Field name made lowercase.
    xmr_number = models.IntegerField(db_column='XMR_NUMBER')  # Field name made lowercase.
    source_file = models.TextField(db_column='SOURCE_FILE')  # Field name made lowercase.
    source_line = models.IntegerField(db_column='SOURCE_LINE')  # Field name made lowercase.
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'CoveragePropertyTbl'
        unique_together = (('name', 'module_id', 'compilation_timestamp'),)

class Designmodulestbl(models.Model):
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    line_number = models.IntegerField(db_column='LINE_NUMBER')  # Field name made lowercase.
    lib_name = models.TextField(db_column='LIB_NAME')  # Field name made lowercase.
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    orig_lib_name = models.TextField(db_column='ORIG_LIB_NAME')  # Field name made lowercase.
    orig_module_name = models.TextField(db_column='ORIG_MODULE_NAME')  # Field name made lowercase.
    source_file_path = models.TextField(db_column='SOURCE_FILE_PATH')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'DesignModulesTbl'
        unique_together = (('module_id', 'compilation_timestamp'),)


class Fpgaprofilertbl(models.Model):
    fpga_name = models.TextField(db_column='FPGA_NAME')  # Field name made lowercase.
    run = models.TextField(db_column='RUN', blank=True, null=True)  # Field name made lowercase.
    win = models.TextField(db_column='WIN', blank=True, null=True)  # Field name made lowercase.
    tasks = models.TextField(db_column='TASKS', blank=True, null=True)  # Field name made lowercase.
    r = models.TextField(db_column='R', blank=True, null=True)  # Field name made lowercase.
    l = models.TextField(db_column='L', blank=True, null=True)  # Field name made lowercase.
    cpu_percent = models.TextField(db_column='CPU_PERCENT', blank=True, null=True)  # Field name made lowercase.
    grade = models.TextField(db_column='GRADE', blank=True, null=True)  # Field name made lowercase.
    mif = models.TextField(db_column='MIF', blank=True, null=True)  # Field name made lowercase.
    elapsed = models.TextField(db_column='ELAPSED', blank=True, null=True)  # Field name made lowercase.
    max_percent = models.TextField(db_column='MAX_PERCENT', blank=True, null=True)  # Field name made lowercase.
    parff_scheduled = models.TextField(db_column='PARFF_SCHEDULED', blank=True, null=True)  # Field name made lowercase.
    elapsed_wo = models.TextField(db_column='ELAPSED_WO', blank=True, null=True)  # Field name made lowercase.
    max_percent_wo = models.TextField(db_column='MAX_PERCENT_WO', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'FPGAProfilerTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)


class Fpgaslrstatstbl(models.Model):
    fpga_name = models.TextField(db_column='FPGA_NAME')  # Field name made lowercase.
    reg = models.IntegerField(db_column='REG')  # Field name made lowercase.
    lut = models.IntegerField(db_column='LUT')  # Field name made lowercase.
    lut6 = models.IntegerField(db_column='LUT6')  # Field name made lowercase.
    bram = models.IntegerField(db_column='BRAM')  # Field name made lowercase.
    mem_size = models.IntegerField(db_column='MEM_SIZE')  # Field name made lowercase.
    m18x18 = models.IntegerField(db_column='M18X18')  # Field name made lowercase.
    bufg = models.IntegerField(db_column='BUFG')  # Field name made lowercase.
    buft = models.IntegerField(db_column='BUFT')  # Field name made lowercase.
    nbio = models.IntegerField(db_column='NBIO')  # Field name made lowercase.
    nbbb = models.IntegerField(db_column='NBBB')  # Field name made lowercase.
    nbzv = models.IntegerField(db_column='NBZV')  # Field name made lowercase.
    nbme = models.IntegerField(db_column='NBME')  # Field name made lowercase.
    dsp48 = models.IntegerField(db_column='DSP48')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'FPGASLRStatsTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)


class Frontendsummarytbl(models.Model):
    name = models.TextField(db_column='NAME')  # Field name made lowercase.
    reg = models.IntegerField(db_column='REG')  # Field name made lowercase.
    lut = models.IntegerField(db_column='LUT')  # Field name made lowercase.
    memsize = models.IntegerField(db_column='MEMSIZE')  # Field name made lowercase.
    m18x18 = models.IntegerField(db_column='M18X18')  # Field name made lowercase.
    bufg = models.IntegerField(db_column='BUFG')  # Field name made lowercase.
    buft = models.IntegerField(db_column='BUFT')  # Field name made lowercase.
    nbio = models.IntegerField(db_column='NBIO')  # Field name made lowercase.
    nbzv = models.IntegerField(db_column='NBZV')  # Field name made lowercase.
    nbbb = models.IntegerField(db_column='NBBB')  # Field name made lowercase.
    nbme = models.IntegerField(db_column='NBME')  # Field name made lowercase.
    dsp48 = models.IntegerField(db_column='DSP48')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'FrontEndSummaryTbl'
        unique_together = (('name', 'compilation_timestamp'),)


class Headertbl(models.Model):
    version = models.TextField(db_column='VERSION')  # Field name made lowercase.
    create_time = models.TextField(db_column='CREATE_TIME')  # Field name made lowercase.
    zebu_work = models.TextField(db_column='ZEBU_WORK')  # Field name made lowercase.
    zcui_work = models.TextField(db_column='ZCUI_WORK')  # Field name made lowercase.
    root_scope = models.TextField(db_column='ROOT_SCOPE')  # Field name made lowercase.
    simv_daidir = models.TextField(db_column='SIMV_DAIDIR')  # Field name made lowercase.
    ztrack_db = models.TextField(db_column='ZTRACK_DB')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP', unique=True)  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'HeaderTbl'


class Memorytypetbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    type = models.TextField(db_column='TYPE')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'MemoryTypeTbl'
        unique_together = (('module_id', 'compilation_timestamp'),)


class Moduleinstancestbl(models.Model):
    #module_id             = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    parent_module_id      = models.IntegerField(db_column='PARENT_MODULE_ID')  # Field name made lowercase.
    instance_id           = models.IntegerField(db_column='INSTANCE_ID')  # Field name made lowercase.
    instance_name         = models.TextField(db_column='INSTANCE_NAME')  # Field name made lowercase.
    instance_file_name    = models.TextField(db_column='INSTANCE_FILE_NAME')  # Field name made lowercase.
    instance_line_number  = models.IntegerField(db_column='INSTANCE_LINE_NUMBER')  # Field name made lowercase.
    stage_id              = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp             = models.DateField(blank=True, null=True)
    id                    = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    module                = models.ForeignKey(Designmodulestbl)
    # After legal:
    #module                = CompositeOneToOneField( 'Designmodulestbl' , on_delete=CASCADE, to_fields={
    #    "module_id": "module_id",
    #    "compilation_timestamp": "compilation_timestamp"
    #})
    #compilation = CompositeOneToOneField( 'Compilationstbl' , on_delete=CASCADE, to_fields={
    #    "compilation_timestamp": "compilation_timestamp"
    #})
    #parent_module = CompositeOneToOneField( 'Designmodulestbl' , on_delete=CASCADE, to_fields={
    #    "module_id": "parent_module_id",
    #    "compilation_timestamp": "compilation_timestamp"
    #})

    class Meta:
        managed = False
        db_table = 'ModuleInstancesTbl'
        unique_together = (('instance_id', 'compilation_timestamp'),)




class Rtlbboxinstancetbl(models.Model):
    name = models.TextField(db_column='NAME')  # Field name made lowercase.
    rtl_blackbox_id = models.IntegerField(db_column='RTL_BLACKBOX_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'RtlBBoxInstanceTbl'
        unique_together = (('name', 'compilation_timestamp'),)


class Rtlblackboxtbl(models.Model):
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'RtlBlackBoxTbl'
        unique_together = (('module_id', 'compilation_timestamp'),)


class Rtldesignconstanttbl(models.Model):
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    bit_count = models.IntegerField(db_column='BIT_COUNT')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'RtlDesignConstantTbl'
        unique_together = (('module_name', 'compilation_timestamp'),)


class Rtlmemorytbl(models.Model):
    name = models.TextField(db_column='NAME')  # Field name made lowercase.
    type_id = models.IntegerField(db_column='TYPE_ID')  # Field name made lowercase.
    width = models.IntegerField(db_column='WIDTH')  # Field name made lowercase.
    depth = models.IntegerField(db_column='DEPTH')  # Field name made lowercase.
    nb_ports = models.IntegerField(db_column='NB_PORTS')  # Field name made lowercase.
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'RtlMemoryTbl'
        unique_together = (('name', 'compilation_timestamp'),)


class Rtlnoloadtbl(models.Model):
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    bit_count = models.IntegerField(db_column='BIT_COUNT')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'RtlNoloadTbl'
        unique_together = (('module_name', 'compilation_timestamp'),)


class Rtlundrivenclocktbl(models.Model):
    clock_name = models.TextField(db_column='CLOCK_NAME')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'RtlUndrivenClockTbl'
        unique_together = (('clock_name', 'compilation_timestamp'),)


class Rtlundrivenconstanttbl(models.Model):
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    bit_count = models.IntegerField(db_column='BIT_COUNT')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'RtlUndrivenConstantTbl'
        unique_together = (('module_name', 'compilation_timestamp'),)


class Rtlundrivenresettbl(models.Model):
    reset_name = models.TextField(db_column='RESET_NAME')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'RtlUndrivenResetTbl'
        unique_together = (('reset_name', 'compilation_timestamp'),)


class Signaltoclockrelationstbl(models.Model):
    from_clock = models.IntegerField(db_column='FROM_CLOCK')  # Field name made lowercase.
    from_node = models.TextField(db_column='FROM_NODE')  # Field name made lowercase.
    from_fpga = models.IntegerField(db_column='FROM_FPGA')  # Field name made lowercase.
    to_clock = models.IntegerField(db_column='TO_CLOCK')  # Field name made lowercase.
    to_node = models.TextField(db_column='TO_NODE')  # Field name made lowercase.
    to_fpga = models.IntegerField(db_column='TO_FPGA')  # Field name made lowercase.
    num_of_crossing_fpga = models.IntegerField(db_column='NUM_OF_CROSSING_FPGA')  # Field name made lowercase.
    max_xdr = models.IntegerField(db_column='MAX_XDR')  # Field name made lowercase.
    total_xdr = models.IntegerField(db_column='TOTAL_XDR')  # Field name made lowercase.
    total_timing_delay = models.TextField(db_column='TOTAL_TIMING_DELAY')  # Field name made lowercase.
    from_core_id = models.IntegerField(db_column='FROM_CORE_ID')  # Field name made lowercase.
    to_core_id = models.IntegerField(db_column='TO_CORE_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'SignalToClockRelationsTbl'


class Skippedconstructstbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    type = models.TextField(db_column='TYPE')  # Field name made lowercase.
    reason = models.TextField(db_column='REASON')  # Field name made lowercase.
    additional_details = models.TextField(db_column='ADDITIONAL_DETAILS')  # Field name made lowercase.
    line_number = models.IntegerField(db_column='LINE_NUMBER')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'SkippedConstructsTbl'


class Stageprofilertbl(models.Model):
    stage_name = models.TextField(db_column='STAGE_NAME')  # Field name made lowercase.
    time = models.TextField(db_column='STAGE_TIME', blank=True, null=True)  # Field name made lowercase.
    total_percent = models.TextField(db_column='TOTAL_PERCENT', blank=True, null=True)  # Field name made lowercase.
    total_wo = models.TextField(db_column='TOTAL_WO', blank=True, null=True)  # Field name made lowercase.
    total_wo_percent = models.TextField(db_column='TOTAL_WO_PERCENT', blank=True, null=True)  # Field name made lowercase.
    max_time = models.TextField(db_column='MAX_TIME', blank=True, null=True)  # Field name made lowercase.
    max_time_wo = models.TextField(db_column='MAX_TIME_WO', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'StageProfilerTbl'
        unique_together = (('stage_name', 'compilation_timestamp'),)


class Stagestbl(models.Model):
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    stage_name = models.TextField(db_column='STAGE_NAME')  # Field name made lowercase.
    owner_name = models.TextField(db_column='OWNER_NAME')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateTimeField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'StagesTbl'
        unique_together = (('stage_id', 'compilation_timestamp'),)


class Upfbboxinstancetbl(models.Model):
    name = models.TextField(db_column='NAME')  # Field name made lowercase.
    upf_bbox_id = models.IntegerField(db_column='UPF_BBOX_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'UpfBBoxInstanceTbl'
        unique_together = (('name', 'compilation_timestamp'),)


class Upfbboxtbl(models.Model):
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    type_id = models.IntegerField(db_column='TYPE_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'UpfBBoxTbl'
        unique_together = (('type_id', 'compilation_timestamp'),)


class Upfmoduletypetbl(models.Model):
    type = models.TextField(db_column='TYPE')  # Field name made lowercase.
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    type_id = models.IntegerField(db_column='TYPE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'UpfModuleTypeTbl'
        unique_together = (('type_id', 'compilation_timestamp'),)


class Xmrinfotbl(models.Model):
    xmr_id = models.IntegerField(db_column='XMR_ID')  # Field name made lowercase.
    module_id = models.IntegerField(db_column='MODULE_ID')  # Field name made lowercase.
    xmr_name = models.TextField(db_column='XMR_NAME')  # Field name made lowercase.
    xmr_source_line_number = models.IntegerField(db_column='XMR_SOURCE_LINE_NUMBER')  # Field name made lowercase.
    xmr_expr = models.TextField(db_column='XMR_EXPR')  # Field name made lowercase.
    xmr_bit_width = models.IntegerField(db_column='XMR_BIT_WIDTH')  # Field name made lowercase.
    target_module_id = models.IntegerField(db_column='TARGET_MODULE_ID')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'XmrInfoTbl'
        unique_together = (('xmr_id', 'module_id', 'compilation_timestamp'),)

class Zcorebuildiomatrixtbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    fpga_name = models.TextField(db_column='FPGA_NAME', blank=True, null=True)  # Field name made lowercase.
    cut = models.TextField(db_column='CUT', blank=True, null=True)  # Field name made lowercase.
    logical = models.TextField(db_column='LOGICAL', blank=True, null=True)  # Field name made lowercase.
    estimate = models.TextField(db_column='ESTIMATE', blank=True, null=True)  # Field name made lowercase.
    deviat = models.TextField(db_column='DEVIAT', blank=True, null=True)  # Field name made lowercase.
    status = models.TextField(db_column='STATUS', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'ZCoreBuildIOMatrixTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)



class Zcorebuildnetlistluttbl(models.Model):
    fpga_name = models.TextField(db_column='FPGA_NAME', blank=True, null=True)  # Field name made lowercase.
    lut = models.TextField(db_column='LUT', blank=True, null=True)  # Field name made lowercase.
    muxcy = models.TextField(db_column='MUXCY', blank=True, null=True)  # Field name made lowercase.
    lut_w_o_weighting = models.TextField(db_column='LUT_W_O_WEIGHTING', blank=True, null=True)  # Field name made lowercase.
    ramlut = models.TextField(db_column='RAMLUT', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ZCoreBuildNetlistLutTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)


class Zcorebuildnetlistregtbl(models.Model):
    fpga_name = models.TextField(db_column='FPGA_NAME', blank=True, null=True)  # Field name made lowercase.
    reg = models.TextField(db_column='REG', blank=True, null=True)  # Field name made lowercase.
    muxf78 = models.TextField(db_column='MUXF78', blank=True, null=True)  # Field name made lowercase.
    ac_reg_overall = models.TextField(db_column='AC_REG_OVERALL', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ZCoreBuildNetlistRegTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)


class Zcorebuildnetlistsumtbl(models.Model):
    fpga_name = models.TextField(db_column='FPGA_NAME', blank=True, null=True)  # Field name made lowercase.
    reg = models.TextField(db_column='REG', blank=True, null=True)  # Field name made lowercase.
    muxf78 = models.TextField(db_column='MUXF78', blank=True, null=True)  # Field name made lowercase.
    lut = models.TextField(db_column='LUT', blank=True, null=True)  # Field name made lowercase.
    muxcy = models.TextField(db_column='MUXCY', blank=True, null=True)  # Field name made lowercase.
    ramlut = models.TextField(db_column='RAMLUT', blank=True, null=True)  # Field name made lowercase.
    bram = models.TextField(db_column='BRAM', blank=True, null=True)  # Field name made lowercase.
    dsp = models.TextField(db_column='DSP', blank=True, null=True)  # Field name made lowercase.
    controls_set = models.TextField(db_column='CONTROLS_SET', blank=True, null=True)  # Field name made lowercase.
    status = models.TextField(db_column='STATUS', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ZCoreBuildNetlistSumTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)


class Zcorebuildnetlisttottbl(models.Model):
    fpga_name = models.TextField(db_column='FPGA_NAME', blank=True, null=True)  # Field name made lowercase.
    reg = models.TextField(db_column='REG', blank=True, null=True)  # Field name made lowercase.
    muxf78 = models.TextField(db_column='MUXF78', blank=True, null=True)  # Field name made lowercase.
    lut = models.TextField(db_column='LUT', blank=True, null=True)  # Field name made lowercase.
    ramlut = models.TextField(db_column='RAMLUT', blank=True, null=True)  # Field name made lowercase.
    muxcy = models.TextField(db_column='MUXCY', blank=True, null=True)  # Field name made lowercase.
    bram = models.TextField(db_column='BRAM', blank=True, null=True)  # Field name made lowercase.
    dsp = models.TextField(db_column='DSP', blank=True, null=True)  # Field name made lowercase.
    cut = models.TextField(db_column='CUT', blank=True, null=True)  # Field name made lowercase.
    status = models.TextField(db_column='STATUS', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ZCoreBuildNetlistTotTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)


class Zcorebuildzdelaytbl(models.Model):
    fpga_name = models.TextField(db_column='FPGA_NAME', blank=True, null=True)  # Field name made lowercase.
    zdel_dat_reg = models.TextField(db_column='ZDEL_DAT_REG', blank=True, null=True)  # Field name made lowercase.
    ac_reg_zdelay = models.TextField(db_column='AC_REG_ZDELAY', blank=True, null=True)  # Field name made lowercase.
    zdelay_est_error = models.TextField(db_column='ZDELAY_EST_ERROR', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ZCoreBuildZDelayTbl'
        unique_together = (('fpga_name', 'compilation_timestamp'),)


class Ztopbuildtbl(models.Model):
    zcore = models.TextField(db_column='ZCORE', blank=True, null=True)  # Field name made lowercase.
    reg = models.TextField(db_column='REG', blank=True, null=True)  # Field name made lowercase.
    lut = models.TextField(db_column='LUT', blank=True, null=True)  # Field name made lowercase.
    ramlut = models.TextField(db_column='RAMLUT', blank=True, null=True)  # Field name made lowercase.
    lut6 = models.TextField(db_column='LUT6', blank=True, null=True)  # Field name made lowercase.
    muxcy = models.TextField(db_column='MUXCY', blank=True, null=True)  # Field name made lowercase.
    bram = models.TextField(db_column='BRAM', blank=True, null=True)  # Field name made lowercase.
    dsp = models.TextField(db_column='DSP', blank=True, null=True)  # Field name made lowercase.
    lut_w_o_weighting = models.TextField(db_column='LUT_W_O_WEIGHTING', blank=True, null=True)  # Field name made lowercase.
    io = models.TextField(db_column='IO', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.TextField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.

    class Meta:
        managed = False
        db_table = 'ZTopBuildTbl'
        unique_together = (('zcore', 'compilation_timestamp'),)


class Ztopclusteringtbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    part_name = models.TextField(db_column='PART_NAME', blank=True, null=True)  # Field name made lowercase.
    lut = models.TextField(db_column='LUT', blank=True, null=True)  # Field name made lowercase.
    lut6 = models.TextField(db_column='LUT6', blank=True, null=True)  # Field name made lowercase.
    ram = models.TextField(db_column='RAM', blank=True, null=True)  # Field name made lowercase.
    reg = models.TextField(db_column='REG', blank=True, null=True)  # Field name made lowercase.
    dsp = models.TextField(db_column='DSP', blank=True, null=True)  # Field name made lowercase.
    ramlut = models.TextField(db_column='RAMLUT', blank=True, null=True)  # Field name made lowercase.
    fwc_ip_num = models.TextField(db_column='FWC_IP_NUM', blank=True, null=True)  # Field name made lowercase.
    fwc_ip_bits = models.TextField(db_column='FWC_IP_BITS', blank=True, null=True)  # Field name made lowercase.
    zrm_slots = models.TextField(db_column='ZRM_SLOTS', blank=True, null=True)  # Field name made lowercase.
    zrm_ports = models.TextField(db_column='ZRM_PORTS', blank=True, null=True)  # Field name made lowercase.
    io = models.TextField(db_column='IO', blank=True, null=True)  # Field name made lowercase.
    status = models.TextField(db_column='STATUS', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'ZTopClusteringTbl'
        unique_together = (('part_name', 'compilation_timestamp'),)



class Febundletbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    start_time = models.TextField(db_column='START_TIME', blank=True, null=True)  # Field name made lowercase.
    end_time = models.TextField(db_column='END_TIME', blank=True, null=True)  # Field name made lowercase.
    number_of_modules = models.TextField(db_column='NUMBER_OF_MODULES', blank=True, null=True)  # Field name made lowercase.
    total_memory = models.TextField(db_column='TOTAL_MEMORY', blank=True, null=True)  # Field name made lowercase.
    rss_memory = models.TextField(db_column='RSS_MEMORY', blank=True, null=True)  # Field name made lowercase.
    data_memory = models.TextField(db_column='DATA_MEMORY', blank=True, null=True)  # Field name made lowercase.
    stage_id = models.TextField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'FEBundleTbl'




class Hreftbl(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    module_name = models.TextField(db_column='MODULE_NAME')  # Field name made lowercase.
    href_count = models.IntegerField(db_column='HREF_COUNT')  # Field name made lowercase.
    stage_id = models.TextField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.TextField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'HREFTbl'
        unique_together = (('module_name', 'compilation_timestamp'),)

class Dpitbl(models.Model):
    instance_id = models.IntegerField(db_column='INSTANCE_ID')  # Field name made lowercase.
    func_name = models.TextField(db_column='FUNC_NAME')  # Field name made lowercase.
    line_number = models.IntegerField(db_column='LINE_NUMBER')  # Field name made lowercase.
    stage_id = models.IntegerField(db_column='STAGE_ID')  # Field name made lowercase.
    compilation_timestamp = models.IntegerField(db_column='COMPILATION_TIMESTAMP')  # Field name made lowercase.
    timestamp = models.DateField(blank=True, null=True)
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    instance_obj = models.ForeignKey(Moduleinstancestbl,db_column='instance_id')
    # After legal:
    #instance = CompositeOneToOneField( 'Moduleinstancestbl' , on_delete=CASCADE, to_fields={
    #    "instance_id": "instance_id",
    #    "compilation_timestamp": "compilation_timestamp"
    #})
    #compilation = CompositeOneToOneField( 'Compilationstbl' , on_delete=CASCADE, to_fields={
    #    "compilation_timestamp": "compilation_timestamp"
    #})


    class Meta:
        managed = False
        db_table = 'DpiTbl'
        unique_together = (('instance_id', 'func_name', 'line_number', 'compilation_timestamp'),)





class DjangoMigrations(models.Model):
    id = models.IntegerField(db_column='ID',primary_key=True)  # Field name made lowercase.
    app = models.CharField(max_length=255)
    name = models.CharField(max_length=255)
    applied = models.DateTimeField()

    class Meta:
        managed = False
        db_table = 'django_migrations'
