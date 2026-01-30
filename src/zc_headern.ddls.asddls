@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Search.searchable: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZC_HEADERN
  provider contract transactional_query
  as projection on ZI_HEADERN
{

  @Search.defaultSearchElement: true  
  key  DocumentId,
       CompanyCode,
       TransactionType,
       InvoiceDate,
       PostingDate,
       Reference,
       GrossAmount,
       Currency,
       TaxCalcCheck,
       TaxCode,
       BusinessPlace,
       SectionCode,
       Text,
       GstPartner,
       PlaceOfSupply,
       BaselineDate,
       PaymentTerm,
       Assignment,
       HeaderText,
       WithholdingTax,
       
      _Items : redirected to composition child ZCFI_FB70_ITEM // Make association public
}
