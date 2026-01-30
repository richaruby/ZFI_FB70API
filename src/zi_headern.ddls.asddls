@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'HEADER TABLE'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZI_HEADERN
  as select from zfi_fb70_hdr as hdr
  composition [0..*] of ZFI_FB70_ITEM as _Items
{
    key hdr.document_id       as DocumentId,
        hdr.company_code      as CompanyCode,
        hdr.transaction_type  as TransactionType,
        hdr.invoice_date      as InvoiceDate,
        hdr.posting_date      as PostingDate,
        hdr.reference         as Reference,
        hdr.gross_amount      as GrossAmount,
        hdr.currency          as Currency,
        hdr.tax_calc_check    as TaxCalcCheck,
        hdr.tax_code          as TaxCode,
        hdr.business_place    as BusinessPlace,
        hdr.section_code      as SectionCode,
        hdr.text              as Text,
        hdr.gst_partner       as GstPartner,
        hdr.place_of_supply   as PlaceOfSupply,
        hdr.baseline_date     as BaselineDate,
        hdr.payment_term      as PaymentTerm,
        hdr.assignment        as Assignment,
        hdr.header_text       as HeaderText,
        hdr.withholding_tax   as WithholdingTax,

        _Items
}
