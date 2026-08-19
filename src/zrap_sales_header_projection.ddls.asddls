@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Projection Root'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true

define root view entity ZRAP_SALES_HEADER_PROJECTION
 provider contract transactional_query
as projection on ZRAP_SALES_HEADER
{
    @Consumption.valueHelpDefinition: [{
        entity.name: 'ZRAP_SALES_HEADER',
        entity.element: 'OrderId'
    }]
    key OrderId,
    OrderDate,
    BuyerName,
    MobileNo,
    Address,
    @ObjectModel.text.element: ['CountryText']
    Country,
    CountryText,
    Criticality,
    CreatedBy,
    CreatedAt,
    LastchangedBy,
    LastchangedAt,
    /* Associations */
    _SalesItem : redirected to composition child ZRAP_SALES_ITEM_PROJECTION
}
