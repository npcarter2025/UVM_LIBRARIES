#!/bin/csh
source ZEBU_ENV
cd OUTPUTDIR
rm -rf zRtlToEquiCheck
mkdir -p zRtlToEquiCheck
cd zRtlToEquiCheck
mkdir -p zrtlToEquilogGen zrtlToEquilogScalene
cd zrtlToEquilogGen
zRtlToEquiCheck -z ZCUI_NON_SCALENE -o default_zRtlToEqui
cd ../zrtlToEquilogScalene
zRtlToEquiCheck -z ZCUI_SCALENE -o scalene_zRtlToEqui
