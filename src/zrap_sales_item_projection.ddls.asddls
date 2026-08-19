@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Child Entity Projection Sales Item'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true

define view entity ZRAP_SALES_ITEM_PROJECTION
as projection on ZRAP_SALES_ITEM
{
    key OrderId,
    key OrderItemNo,
    GrossAmount,
    CurrencyCode,
    OrderStatus,
    LastchangedBy,
    LastchangedAt,
    /* Associations */
    _SalesHeader : redirected to parent ZRAP_SALES_HEADER_PROJECTION
}
