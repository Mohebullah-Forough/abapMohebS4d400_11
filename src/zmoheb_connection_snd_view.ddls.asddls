@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Second CDS Entity with three Associations'
@Metadata.ignorePropagatedAnnotations: true
define view entity zmoheb_connection_snd_view as select from /dmo/connection as connt
        
  association [1] to /DMO/I_Carrier as _AirlineAssociation           
   on $projection.CarrierId = _AirlineAssociation.AirlineID
   
    association [1] to /DMO/I_Airport as _DepAirport
    on $projection.AirportFromId = _DepAirport.AirportID
  
    association [1] to /DMO/I_Airport as _DestAirport
     on $projection.AirportToId = _DestAirport.AirportID
  
  
       
{
    key connt.carrier_id as CarrierId,
    key connt.connection_id as ConnectionId,
    connt.airport_from_id as AirportFromId,
    connt.airport_to_id as AirportToId,
    connt.departure_time as DepartureTime,
    connt.arrival_time as ArrivalTime,
    connt.distance as Distance,
    connt.distance_unit as DistanceUnit,
    
//    Associations
    _AirlineAssociation,
    _DepAirport,
    _DestAirport
    
    
}
