@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Child Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZRAP_SALES_ITEM 
as select from zrap_sales_tab_i

association to parent ZRAP_SALES_HEADER as _SalesHeader
on $projection.OrderId = _SalesHeader.OrderId

{
    key order_id as OrderId,
    key order_item_no as OrderItemNo,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    gross_amount as GrossAmount,
    currency_code as CurrencyCode,
    order_status as OrderStatus,
    lastchanged_by as LastchangedBy,
    lastchanged_at as LastchangedAt,
    
    _SalesHeader
}
