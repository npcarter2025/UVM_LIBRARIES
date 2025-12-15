{{!All Sub sections use lower case names and variables are UPPER-CASE}}


{{#library_mapping}}
Total Cells = {{DBCELLCOUNT}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{BI_NEWLINE}}

{{#cell}}
<-------------------------------------------->{{BI_NEWLINE}}
Cell : {{CELLNAME}}{{BI_NEWLINE}}
Library = {{LIBNAME}}  : Library Path =  {{LIBPATH}}{{BI_NEWLINE}}
{{BI_NEWLINE}}
Cell Id = {{CELLID}}    Cell Type: {{CELLTYPE}}{{#pswCellInfo}}{{#ISPSWCOARSEGRAIN}}: coarse_grain{{/ISPSWCOARSEGRAIN}}{{#ISPSWFINEGRAIN}}: fine_grain{{/ISPSWFINEGRAIN}}{{/pswCellInfo}}{{BI_NEWLINE}}
Cell Function: {{CELLFUNC}}{{BI_NEWLINE}}
IsPowerAwareModuleCell: {{PACELL}}{{BI_NEWLINE}}
IsNameBasedMatchingDone: {{NAMEBASEDMATCHING}}{{BI_NEWLINE}}
PortBasedCorruption: {{PORTBASEDCORR}}{{BI_NEWLINE}}
is_soi: {{FDSOI}}{{BI_NEWLINE}}
is_macro_cell: {{MACROCELL}}{{BI_NEWLINE}}
{{#USINGRELATIVE}}is_using_same_pg_pin_as_related_power_and_ground: True{{USINGRELATIVE}}{{BI_NEWLINE}}{{/USINGRELATIVE}}
{{BI_NEWLINE}}
------------------PG PINS---------------{{BI_NEWLINE}}
{{#PgPin}}
Pin --> {{PGPINNAME}} : Id = {{PGPINID}}, Type = pg_type : {{PGTYPE}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}
Direction in DB: {{PG_DIRRECTION}}, Resolved Direction: {{PG_RESOLVED_DIRRECTION}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}
Power Aware: {{PG_POWERAWARE}}{{BI_NEWLINE}}
{{#PgFunctionPresent}}{{BI_SPACE}}{{BI_SPACE}}PG Function : {{PGFUNC}}{{#MuxPgFunctionPresent}} : MUX Function : Select = {{SELECT}} : Select Enable Pin = {{ENABLEPIN}} : Select Disable Pin = {{DISABLEPIN}}{{/MuxPgFunctionPresent}}{{BI_NEWLINE}}{{/PgFunctionPresent}}
{{#SwitchFunctionPresent}}{{BI_SPACE}}{{BI_SPACE}}Switch Function : {{SWITCHFUNC}}{{BI_NEWLINE}}{{/SwitchFunctionPresent}}
{{#RelatedBiasPinPresent}}{{BI_SPACE}}{{BI_SPACE}}Related Bias Pin : {{BIASPIN}}{{BI_NEWLINE}}{{/RelatedBiasPinPresent}}
{{#IsRelativePower}}{{BI_SPACE}}{{BI_SPACE}}Is Relative Power : True{{BIASPIN}}{{BI_NEWLINE}}{{/IsRelativePower}}
{{#IsRelativeGround}}{{BI_SPACE}}{{BI_SPACE}}Is Relative Ground : True{{BIASPIN}}{{BI_NEWLINE}}{{/IsRelativeGround}}
{{/PgPin}}
{{BI_NEWLINE}}
----------------LOGIC PINS---------------{{BI_NEWLINE}}
{{#Pin}}
Pin --> {{PINNAME}}  Direction :{{DIRRECTION}}  Type : Logic Type --> {{PINTYPE}} Width : {{WIDTH}}{{BI_NEWLINE}}

{{#RelatedPin}}
{{BI_SPACE}}{{BI_SPACE}}
Related Power Pin --> {{POWERPIN}}{{BI_NEWLINE}}  
{{BI_SPACE}}{{BI_SPACE}}
Related Ground Pin --> {{GROUNDPIN}}{{BI_NEWLINE}}
{{/RelatedPin}}

{{#IfBusElements}}
Bus Elements{{BI_NEWLINE}}
{{#BusElements}}
Idx : {{BUSINDEX}} Pin --> {{PINNAME}}  Direction :{{DIRRECTION}}  Type : Logic Type --> {{PINTYPE}} Width : {{WIDTH}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}
Related Power Pin --> {{POWERPIN}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}
Related Ground Pin --> {{GROUNDPIN}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}
Bit : [{{BUSINDEX}}]{{BI_NEWLINE}}
{{/BusElements}}
{{/IfBusElements}}

{{#IfBundleElements}}
Bundle Elements{{BI_NEWLINE}}
{{#BundleElements}}
{{BI_SPACE}}{{BI_SPACE}}
Pin --> {{PINNAME}}  Direction :{{DIRRECTION}}  Type : Logic Type --> {{PINTYPE}} Width : {{WIDTH}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}
Related Power Pin --> {{POWERPIN}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}
Related Ground Pin --> {{GROUNDPIN}}{{BI_NEWLINE}}
{{#PowerDownFunctionPresent}}
{{BI_SPACE}}{{BI_SPACE}}
Power Down Function --> {{POWERDOWNFUNC}}{{BI_NEWLINE}}
{{/PowerDownFunctionPresent}}
{{/BundleElements}}
{{/IfBundleElements}}


{{#RelatedPwellPinPresent}}
{{BI_SPACE}}{{BI_SPACE}}
Related Pwell Pin --> {{PWELLPIN}}{{BI_NEWLINE}}
{{/RelatedPwellPinPresent}}

{{#RelatedNwellPinPresent}}
{{BI_SPACE}}{{BI_SPACE}}
Related Nwell Pin --> {{NWELLPIN}}{{BI_NEWLINE}}
{{/RelatedNwellPinPresent}}

{{#PowerDownFunctionPresent}}
{{BI_SPACE}}{{BI_SPACE}}
Power Down Function: {{POWERDOWNFUNC}}{{BI_NEWLINE}}
{{/PowerDownFunctionPresent}}

{{#FunctionPresent}}
{{BI_SPACE}}{{BI_SPACE}}
Function: {{FUNC}}{{BI_NEWLINE}}
{{/FunctionPresent}}

{{/Pin}}
{{BI_NEWLINE}}
----------------ANALOG PINS---------------{{BI_NEWLINE}}
{{#AnalogPin}}
Pin --> {{PINNAME}} Type = analog_type{{BI_NEWLINE}}
{{/AnalogPin}}
{{BI_NEWLINE}}
<--------------------------------------------->{{BI_NEWLINE}}
{{BI_NEWLINE}}{{BI_NEWLINE}}

{{#SwitchPinPresent}}
{{#SwitchPin}}
Switch Pin : Pin -->{{PINNAME}} Direction :{{DIRRECTION}}  Type : Logic Type --> {{PINTYPE}} Width : {{WIDTH}}{{BI_NEWLINE}}

{{#RelatedPin}}
{{BI_SPACE}}{{BI_SPACE}}
Related Power Pin --> {{POWERPIN}}{{BI_NEWLINE}}  
{{BI_SPACE}}{{BI_SPACE}}
Related Ground Pin --> {{GROUNDPIN}}{{BI_NEWLINE}}
{{/RelatedPin}}

{{/SwitchPin}}
{{/SwitchPinPresent}}

{{#IsolationSpecificData}}
----Isolation Specific Data----{{BI_NEWLINE}}{{BI_NEWLINE}}{{BI_NEWLINE}}
{{#RelatedEnablePin}}Related Enable Pin: {{ENABLEPIN}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/RelatedEnablePin}}
{{#RelatedDataPin}}
Related Data Pin: {{DATAPIN}}{{BI_NEWLINE}}{{BI_NEWLINE}}
{{/RelatedDataPin}}
{{/IsolationSpecificData}}

{{#LevelShifterSpecificData}}
----Level Shifter Specific Data-----{{BI_NEWLINE}}{{BI_NEWLINE}}
Level Shifter Type: {{LSTYPE}}{{BI_NEWLINE}}{{BI_NEWLINE}}
{{#PrimarySupplyPin}}Primary Supply Pin: {{SUPPLYPIN}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/PrimarySupplyPin}}
{{/LevelShifterSpecificData}}

{{#RetentionCellSpecificData}}
-------------Retention Cell Specific Data------------{{BI_NEWLINE}}{{BI_NEWLINE}}
{{#SavePin}}{{BI_SPACE}}Retention Save Pin: {{SAVEPIN}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/SavePin}}
{{#RetorePin}}{{BI_SPACE}}Retention Restore Pin: {{RESTOREPIN}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/RetorePin}}
{{#PrimPowerPin}}{{BI_SPACE}}Primary Power Pin: {{PRIMPOWER}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/PrimPowerPin}}
{{#PrimGroundPin}}{{BI_SPACE}}Primary Ground Pin: {{PRIMGND}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/PrimGroundPin}}
{{#BackupPowerPin}}{{BI_SPACE}}Backup Power Pin: {{BACKUPPOWER}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/BackupPowerPin}}
{{#BackupGroundPin}}{{BI_SPACE}}Backup Ground Pin: {{BACKUPGND}}{{BI_NEWLINE}}{{BI_NEWLINE}}{{/BackupGroundPin}}
{{/RetentionCellSpecificData}}

{{/cell}}
{{/library_mapping}}








{{#library_match}}
{{BI_NEWLINE}}{{BI_NEWLINE}}
{{#cell}}
<-------------------------------------------->{{BI_NEWLINE}}
Cell:   {{CELLNAME}}  : {{ISMATCHED}} {{NOTMATCHREASON}}{{BI_NEWLINE}}
DB     ----> LibName: {{LIBNAME}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
LibPath: {{LIBPATH}}{{BI_NEWLINE}}
Model  ----> FileName: {{FILENAME}}{{BI_NEWLINE}}
{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}{{BI_SPACE}}
Line Number: {{LINENUMBER}}{{BI_NEWLINE}}{{BI_NEWLINE}}
{{/cell}}

{{/library_match}}
