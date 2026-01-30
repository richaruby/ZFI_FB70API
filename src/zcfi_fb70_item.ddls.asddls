@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCFI_FB70_ITEM 
as projection on ZFI_FB70_ITEM
{
    key  DocumentId,
    key  ItemNo,
        GlAccount,
         DebitCreditInd,
       NetAmount,
        Plant,
        ProfitSegment,
        
        _Header : redirected to parent ZC_HEADERN 
}
