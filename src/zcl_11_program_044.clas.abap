CLASS zcl_11_program_044 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_044 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  creating stucture
  TYPES: BEGIN OF st_connection,
            carrier_id type /dmo/carrier_id,
            connection_id TYPE /dmo/connection_id,
            carrier_name TYPE /dmo/carrier_name,
            airline_from_id TYPE /dmo/airport_from_id,
            END OF st_connection.

*   creating internal table
    TYPES connections TYPE SORTED TABLE OF st_connection
                        WITH UNIQUE KEY carrier_id connection_id.

*    creating internal table from connection
    DATA it_connection TYPE connections.
*    creating worki area from connections
    DATA wa_connection LIKE LINE OF it_connection.

*    adding some values to the work area
    wa_connection-carrier_id = 'MA'.
    wa_connection-connection_id = '0012'.
    wa_connection-carrier_name = 'Moheb Ariline'.
    wa_connection-airline_from_id = '100'.

    INSERT wa_connection INTO TABLE it_connection.

    wa_connection-carrier_id = 'AA'.
    wa_connection-connection_id = '0014'.
    wa_connection-carrier_name = 'Bilal Ariline'.
    wa_connection-airline_from_id = '103'.

    INSERT wa_connection INTO TABLE it_connection.

    out->write(
      EXPORTING
        data   =  it_connection
*        name   =
*      RECEIVING
*        output =
    ).

  ENDMETHOD.
ENDCLASS.
