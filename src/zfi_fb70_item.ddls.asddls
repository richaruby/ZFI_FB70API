@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ITEM CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}

define view entity ZFI_FB70_ITEM
  as select from zfi_fb70_itm
  association to parent ZI_HEADERN as _Header
    on  $projection.DocumentId = _Header.DocumentId
{
    key document_id        as DocumentId,
    key item_no            as ItemNo,
        gl_account         as GlAccount,
        debit_credit_ind   as DebitCreditInd,
        net_amount         as NetAmount,
        plant              as Plant,
        profit_segment     as ProfitSegment,

        _Header
}
