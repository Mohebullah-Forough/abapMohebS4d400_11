CLASS z11_cl_review_unit_5_program DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11_cl_review_unit_5_program IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  DATA connection_full TYPE /dmo/i_connection.
*
**  out->write( connection_full ).
*
*SELECT
*    FROM /dmo/i_connection
*    FIELDS *
*    into table @data(result).
*
*    out->write( result ).

*    TYPES: BEGIN OF connection_full,
*            airportfrom TYPE /dmo/airport_from_id,
*            airportto TYPE /dmo/airport_to_id,
*            carrierid TYPE /dmo/carrier_id,
*            end OF connection_full.
*
*    DATA conn TYPE connection_full.
*
**    out->write( connection_full ).
*
*    select
*        from /dmo/connection
*        fields  carrier_id, airport_from_id, airport_to_id
*        INTO @conn.
*
*    out->write( conn ).
*
*    endselect.


*   TYPES: BEGIN OF connection_full,
*            airport_from_id TYPE /dmo/airport_from_id,
*            airport_to_id TYPE /dmo/airport_to_id,
*            carrier_id TYPE /dmo/carrier_id,
*            end OF connection_full.
*
*    DATA conn TYPE connection_full.
*
**    out->write( connection_full ).
*
*    select
*        from /dmo/connection
*        fields  carrier_id, airport_from_id, airport_to_id
*        INTO corresponding fields of @conn.
*
*    out->write( conn ).
*
*    endselect.


* TYPES: BEGIN OF connection_full,
*            airport_fromid TYPE /dmo/airport_from_id,
*            airport_toid TYPE /dmo/airport_to_id,
*            carrierid TYPE /dmo/carrier_id,
*            end OF connection_full.
*
*    DATA conn TYPE connection_full.
*
**    out->write( connection_full ).
*
*    select
*        from /dmo/connection
*        fields  carrier_id as carrierid,
*                airport_from_id as airport_fromid,
*                airport_to_id as airport_toid
*        INTO corresponding fields of @conn.
*
*    out->write( conn ).
*
*    endselect.




*    out->write( connection_full ).

    select
        from /dmo/connection
        fields  carrier_id ,
                airport_from_id as airport_fromid,
                airport_to_id as airport_toid
        INTO   @DATA(conn).

    out->write( conn ).

    ENDSELECT.



*



*




  ENDMETHOD.
ENDCLASS.
