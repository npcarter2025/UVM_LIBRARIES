from django.conf.urls import url

from . import views

urlpatterns = [
    # ex: /ztrack/
    url(r'^$', views.index, name='index'),
    url(r'^zTrackDB', views.zTrackDB, name='zTrackDB'),
    url(r'^showTable_', views.showTable , name='showTable'),
    url(r'^showModuleCosts', views.showModuleCosts, name='showModuleCosts'),
    url(r'^showResourcesPerStage', views.showResourcesPerStage, name='showResourcesPerStage'),
    url(r'^zExtractIndex'       , views.zExtractIndex, name='zExtractIndex'),
    url(r'^zExtractCompileTime' , views.zExtractCompileTime , name='zExtractCompileTime' ),
    url(r'^zExtractFESummary'   , views.zExtractFESummary   , name='zExtractFESummary' ),
    url(r'^zExtractFEBundles'   , views.zExtractFEBundles   , name='zExtractFEBundles' ),
    url(r'^zExtractBESummary'   , views.zExtractBESummary   , name='zExtractBESummary' ),
    url(r'^zExtractZMem'        , views.zExtractZMem        , name='zExtractZMem' ),
    url(r'^zExtractHREF'        , views.zExtractHREF        , name='zExtractHREF' ),
    url(r'^zExtractDPI'         , views.zExtractDPI         , name='zExtractDPI'  ),
    url(r'^zExtractSVA'         , views.zExtractSVA         , name='zExtractSVA'  ),
    url(r'^zExtractFPGA'        , views.zExtractFPGA        , name='zExtractFPGA' ),
    url(r'^zExtractDiskReport'  , views.zExtractDiskReport  , name='zExtractDiskReport' ),
]
