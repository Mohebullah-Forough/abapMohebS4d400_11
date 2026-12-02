@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Help view to show Airline Id'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_i_carrier_view_help 
    as select from /dmo/carrier
{
    @UI.lineItem: [{  
        position: 10
    }]
    key carrier_id as CarrierId,
    
    
    
    @UI.lineItem: [
        {
            position: 20
        }
    ]
    key name as Name
    
    
    
    
    
}
