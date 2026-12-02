CLASS zcl_11_program_047 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_047 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  creating stucture
  TYPES: BEGIN OF st_connection,
            carrier_id type /dmo/carrier_id,
            connection_id TYPE /dmo/connection_id,
            carrier_name TYPE /dmo/carrier_name,
            airline_from_id TYPE /dmo/airport_from_id,
            END OF st_connection.

*   creating internal table
    TYPES connections TYPE TABLE OF st_connection.

*    creating internal table from connection
    DATA it_connection TYPE connections.
*    creating worki area from connections
    DATA wa_connection LIKE LINE OF it_connection.

*    adding some values to the work area
    wa_connection-carrier_id = 'MA'.
    wa_connection-connection_id = '0012'.
    wa_connection-carrier_name = 'Moheb Ariline'.
    wa_connection-airline_from_id = '100'.

    APPEND wa_connection TO it_connection.

    wa_connection-carrier_id = 'BA'.
    wa_connection-connection_id = '0014'.
    wa_connection-carrier_name = 'Bilal Ariline'.
    wa_connection-airline_from_id = '103'.

    APPEND wa_connection TO it_connection.

*    printing all the internal table
    out->write( it_connection ).

*    getting a specific record of the internal table and storing into work are
    loop at it_connection into wa_connection where carrier_id = 'MA'.
    ENDLOOP.

*    showing the retreived data of workarea
    out->write( wa_connection ).




*updating the connection id carrierId=MA from 0012 to 0002
    wa_connection-connection_id = 002.

*    shwoing the work area having carrierId of MA
    out->write(
      EXPORTING
        data   = wa_connection
*        name   =
*      RECEIVING
*        output =
    ).

*    showing the internal table
    out->write(
      EXPORTING
        data   = it_connection
*        name   =
*      RECEIVING
*        output =
    ).




  ENDMETHOD.
ENDCLASS.
