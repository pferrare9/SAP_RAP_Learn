@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Root Entity'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZRAP_SALES_HEADER 
as select from zrap_sales_tab_h

composition[1..*] of ZRAP_SALES_ITEM as _SalesItem

{
   key order_id as OrderId,
   order_date as OrderDate,
   buyer_name as BuyerName,
   mobile_no as MobileNo,
   address as Address,
   country as Country,
   case country
        when 'RUS' then 'Russia'
        when 'IND' then 'India'
        when 'USA' then 'United States of America'
        when 'JAP' then 'Japan'
        when 'UK' then 'United Kingdom'
        else 'None'
        end as CountryText,
   case country
        when 'RUS' then 1
        when 'IND' then 3
        when 'USA' then 2
        when 'JAP' then 1
        when 'UK' then 3
        else 0
        end as Criticality,
   created_by as CreatedBy,
   created_at as CreatedAt,
   lastchanged_by as LastchangedBy,
   lastchanged_at as LastchangedAt,
   
   //Exposing the composition
   _SalesItem                                                                                                                                         
}
