@AbapCatalog.sqlViewName: 'ZCR_V_CDS_ART001'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista Articulos arte'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view zcr_cds_art_001 as select from zcr_tab_art
{
key client as client,
key id_art as IdArt,
descr as Descr,
descr2 as Descr2,
color as Color,
piezas as Piezas,
stock as Stock,
url as Url,
//agrego logica para calcular el stock
//0 neutral grey
//1 negatival red
//2 critical yellow
//3 positivo green
case
when stock = 0 then 0
when stock between 1 and 10 then 1
when stock between 11 and 99 then 2
when stock >= 100  then 3
else 0
end as status





    
}
