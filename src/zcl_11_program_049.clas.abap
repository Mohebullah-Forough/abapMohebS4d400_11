CLASS zcl_11_program_049 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_049 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  SELECT SINGLE
*    FROM /dmo/i_connection
*    FIELDS
*        departureAirport,
*        destinationAirport as ArialAirport,
*        \_Airline-name      as AirlineName
*   INTO @DATA(connections).

*    SELECT
*        FROM /dmo/connection as con
*        LEFT OUTER JOIN /dmo/airport as air
*        ON con~airport_from_id = air~airport_id
*        FIELDS
*             connection_id, airport_from_id,departure_time,
*             name
*        INTO table  @DATA(result).
*
*        out->write( result ).


    SELECT
        FROM  (  /dmo/connection as con
                LEFT OUTER JOIN /dmo/airport as air
                ON con~airport_from_id = air~airport_id
              )
              LEFT OUTER JOIN /dmo/airport as des
              ON con~airport_to_id = des~airport_id
        FIELDS
             connection_id,
             departure_time,
             airport_from_id as depId,
             air~name as departure,
             arrival_time as arival,
             des~airport_id as desId,
             des~name as destination

        WHERE con~carrier_id = 'LH'
        INTO table  @DATA(result).

        out->write( result ).









  ENDMETHOD.
ENDCLASS.
