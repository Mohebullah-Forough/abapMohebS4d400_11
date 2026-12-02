CLASS zcl_11_program_041 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_041 IMPLEMENTATION.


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


*    adding some values to the internal table
    APPEND VALUE #(
        carrier_id = 'MA'
        connection_id = '0012'
        carrier_name = 'Moheb Ariline'
        airline_from_id = '100'
    ) TO it_connection.

    APPEND VALUE #(
        carrier_id = 'MM'
        connection_id = '0016'
        carrier_name = 'Ali Ariline'
        airline_from_id = '123'
    ) TO it_connection.



    out->write( it_connection ).

  ENDMETHOD.
ENDCLASS.
