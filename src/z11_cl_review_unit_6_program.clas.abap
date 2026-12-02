CLASS z11_cl_review_unit_6_program DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11_cl_review_unit_6_program IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    ======================================================
*                    EXAMPLE 1
*    ======================================================




*   simple scalar internal table
*    types num TYPE i.
*    DATA tab TYPE table of num.
*    append 12 to tab.
*    append 13 to tab.
*    append 14 to tab.
*    append 15 to tab.
*
*    out->write( tab[ 5 ] ).



*    ======================================================
*                    EXAMPLE 2
*    ======================================================


*    TYPES: BEGIN OF st_connection,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF st_connection.
*
*    DATA internal TYPE st_connection.

*    DATA standart_internal TYPE STANDARD TABLE OF st_connection
*                            WITH NON-UNIQUE DEFAULT KEY.
*
*    DATA sorted_internal TYPE SORTED TABLE OF st_connection
*                        WITH UNIQUE KEY carrier_id.
*    DATA sorted_internal_2 TYPE SORTED TABLE OF st_connection
*                        WITH NON-UNIQUE  KEY carrier_id.
*    DATA hashed_internal TYPE HASHED TABLE OF st_connection
*                        WITH UNIQUE KEY carrier_id.
*
*    out->write( internal ).
*    out->write( standart_internal ).
*    out->write( sorted_internal ).
*    out->write( sorted_internal_2 ).
*    out->write( hashed_internal ).






*    ===================================================================================
*                    EXAMPLE 3 (Declaring internal table from global internal table
*    ===================================================================================

*    DATA myinternaltbl  TYPE Z11_INTERNAL_TBL1.
*    DATA mysecondtbl TYPE z11_internal_tbl2.
*    APPEND 12 to mysecondtbl.
*
*
*   out->write( myinternaltbl ).
*   out->write( mysecondtbl ).




*    ==============================================================================
*                    EXAMPLE 4  (Filling complex internal table)
*    ==============================================================================

* TYPES: BEGIN OF st_connection,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF st_connection.
*
*    DATA internal TYPE TABLE of st_connection.
*
*
*    APPEND value #(
*                        carrier_id = 11
*                        connection_id = 12
*                        airport_from_id = 34 ) to internal.
*     out->write( internal ).





*    ==============================================================================
*                    EXAMPLE 5  (Filling complex internal table)
*    ==============================================================================
*
* TYPES: BEGIN OF st_connection,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF st_connection.
*
*    DATA internalTable TYPE table OF  st_connection.
*    DATA workarea LIKE LINE OF internalTable.
*
*
*    workarea = value #(
*                        carrier_id = 11
*                        connection_id = 12
*                        airport_from_id = 34 ).
*    APPEND workarea TO internalTable.
*     out->write( internalTable ).



*  ==============================================================================
*                    EXAMPLE 6  (Filling complex internal table directly)
*    ==============================================================================

* TYPES: BEGIN OF conn_structure,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF conn_structure.
*
*    DATA internalTable TYPE table OF  conn_structure.
*    internalTable = VALUE #(
*                            ( carrier_id = '12' connection_id = '23' airport_from_id = 'SA' )
*                            ( carrier_id = '13' connection_id = '24' airport_from_id = 'SB' )
*                            ( carrier_id = '14' connection_id = '25' airport_from_id = 'Sc' )
*                         ).
*
*
*     out->write( internalTable[ 2 ] ).
*     out->write( internalTable ).



*    ==============================================================================
*                    EXAMPLE 7  (using correspond keyword)
*    ==============================================================================
*
* TYPES: BEGIN OF first_structure,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF first_structure.
*
*TYPES: BEGIN OF second_structure,
*           carrier_id       TYPE /dmo/carrier_id,
*           departure_time   TYPE /dmo/flight_departure_time,
*           arrival_time     TYPE /dmo/flight_arrival_time,
*           END OF second_structure.
*
*
*
*    DATA first_internal TYPE table OF  first_structure.
*    DATA second_internal TYPE TABLE OF second_structure.
*
*    first_internal = VALUE #(
*                            ( carrier_id = '12' connection_id = '23' airport_from_id = 'SA' )
*                            ( carrier_id = '13' connection_id = '24' airport_from_id = 'SB' )
*                            ( carrier_id = '14' connection_id = '25' airport_from_id = 'Sc' )
*                         ).
*    second_internal = CORRESPONDING #( first_internal ).
*    out->write( first_internal ).
*    out->write( second_internal ).


*    ==============================================================================
*                    EXAMPLE 8  (Accessing internal table using INDEX)
*    ==============================================================================

* TYPES: BEGIN OF conn_structure,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF conn_structure.
*
*    DATA internalTable TYPE table OF  conn_structure.
*    internalTable = VALUE #(
*                            ( carrier_id = '12' connection_id = '23' airport_from_id = 'SA' )
*                            ( carrier_id = '13' connection_id = '23' airport_from_id = 'SA' )
*                            ( carrier_id = '14' connection_id = '24' airport_from_id = 'SB' )
*                            ( carrier_id = '15' connection_id = '25' airport_from_id = 'Sc' )
*                         ).
*
*
*     out->write( internalTable[ airport_from_id = 'SA' ] ).




**    ==============================================================================
**                    EXAMPLE 9  (using loop to access the internal table)
**    ==============================================================================
*
* TYPES: BEGIN OF conn_structure,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF conn_structure.
*
*    DATA internalTable TYPE table OF  conn_structure.
*    DATA workarea LIKE LINE OF internalTable.
*
*    internalTable = VALUE #(
*                            ( carrier_id = '12' connection_id = '23' airport_from_id = 'SA' )
*                            ( carrier_id = '13' connection_id = '20' airport_from_id = 'SA' )
*                            ( carrier_id = '14' connection_id = '24' airport_from_id = 'SB' )
*                            ( carrier_id = '15' connection_id = '25' airport_from_id = 'Sc' )
*                         ).
*
*
*     LOOP AT internalTable INTO workarea WHERE carrier_id = 13 AND connection_id = 20.
*        out->write( workarea ).
*     ENDLOOP.





**    ==============================================================================
**                    EXAMPLE 10  (using MODIFY keyword to update in internal table from WA)
**    ==============================================================================
*
* TYPES: BEGIN OF conn_structure,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF conn_structure.
*
*    DATA internalTable TYPE STANDARD TABLE OF  conn_structure
*                        WITH NON-UNIQUE KEY carrier_id .
*
*    DATA workarea LIKE LINE OF internalTable.
*
*    internalTable = VALUE #(
*                            ( carrier_id = '14' connection_id = '24' airport_from_id = 'SB' )
*                            ( carrier_id = '12' connection_id = '0023' airport_from_id = 'SA' )
*                            ( carrier_id = '13' connection_id = '20' airport_from_id = 'SA' )
*                            ( carrier_id = '15' connection_id = '25' airport_from_id = 'Sc' )
*                            ( carrier_id = '12' connection_id = '50' airport_from_id = 'AF' )
*                         ).
*
*
**        workarea = internalTable[ carrier_id = 12 ].
**        workarea-connection_id = 100.
**        MODIFY  internalTable from workarea.
*
*     LOOP AT internalTable INTO workarea  .
*        workarea = internalTable[ carrier_id = 12  ].
*        workarea-connection_id = 100.
*        workarea-airport_from_id = 'PK'.
*        MODIFY  internalTable from workarea.
*     ENDLOOP.


*     out->write( internalTable ).








**   ==============================================================================
**                    EXAMPLE 12  (using MODIFY keyword to update multiple rows)
**    ==============================================================================
*
* TYPES: BEGIN OF conn_structure,
*           carrier_id type /dmo/carrier_id,
*           connection_id TYPE /dmo/connection_id,
*           airport_from_id TYPE /dmo/airport_from_id,
*           END OF conn_structure.
*
*    DATA internalTable TYPE STANDARD TABLE OF  conn_structure
*                        WITH NON-UNIQUE KEY carrier_id .
*
*    DATA workarea LIKE LINE OF internalTable.
*
*    internalTable = VALUE #(
*                            ( carrier_id = '14' connection_id = '24' airport_from_id = 'SB' )
*                            ( carrier_id = '12' connection_id = '0023' airport_from_id = 'SA' )
*                            ( carrier_id = '13' connection_id = '20' airport_from_id = 'SA' )
*                            ( carrier_id = '15' connection_id = '25' airport_from_id = 'Sc' )
*                            ( carrier_id = '12' connection_id = '50' airport_from_id = 'AF' )
*                         ).
*
*
*     LOOP AT internalTable INTO workarea WHERE carrier_id = 12 .
*        workarea-connection_id = 100.
*        workarea-airport_from_id = 'PK'.
*        MODIFY  internalTable from workarea.
*     ENDLOOP.
*
*
*    out->write( internalTable ).






*    ==============================================================================
*                    EXAMPLE 13  (using ABAP SQL and copying data into work area )
*    ==============================================================================

 TYPES: BEGIN OF conn_structure,
           carrier type /dmo/carrier_id,
           connection_id TYPE /dmo/connection_id,
           airport_from_id TYPE /dmo/airport_from_id,
           END OF conn_structure.

    DATA internalTable TYPE  TABLE OF  conn_structure.
    DATA workarea LIKE LINE OF internalTable.



*    SELECT SINGLE
*        FROM /dmo/connection
*        FIELDS carrier_id, connection_id, airport_from_id
*        INTO @workarea.
*    out->write( workarea ).

*    SELECT
*        FROM /dmo/connection
*        FIELDS carrier_id, connection_id, airport_from_id
*        INTO @workarea.
*    ENDSELECT.
*
*    out->write( workarea ).




*    SELECT
*        FROM /dmo/connection
*        FIELDS carrier_id, connection_id, airport_from_id
*        INTO @workarea.
*        out->write( workarea ).
*    ENDSELECT.






*    ==============================================================================
*                    EXAMPLE 14  (using ABAP SQL and copying data into internal table  )
*    ==============================================================================


*    SELECT
*        FROM /dmo/connection
*        FIELDS carrier_id, connection_id, airport_from_id
*        INTO TABLE  @internalTable.
*
*    out->write( internalTable ).


*    SELECT
*        FROM /dmo/connection
*        FIELDS *
*        INTO CORRESPONDING FIELDS OF TABLE @internalTable.
*
*    out->write( internalTable ).


*
*    SELECT
*        FROM /dmo/connection
*        FIELDS carrier_id as carrier, connection_id, airport_from_id
*        INTO CORRESPONDING FIELDS OF TABLE @internalTable.
*
*    out->write( internalTable ).

*
*    SELECT
*        FROM /dmo/connection
*        FIELDS *
*        INTO TABLE @DATA(inline_internalTab).
*
*    out->write( inline_internalTab ).


*    ==============================================================================
*                    EXAMPLE 15  (using UNION and UNION ALL   )
*    ==============================================================================

    SELECT
        FROM /dmo/i_carrier
        FIELDS 'Airline' as Type , airlineid as id, name

    union

    SELECT
        FROM /dmo/i_airport
        fields 'Airport' as Type, airportid as id, name
      INTo table @DATA(inline_internalTab).

    out->write( inline_internalTab ).





  ENDMETHOD.
ENDCLASS.
