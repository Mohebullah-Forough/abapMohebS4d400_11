CLASS zcl_11_program_033 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_033 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES:BEGIN OF connection,
           airport_from_id TYPE /dmo/airport_from_id,
           connection_id TYPE /dmo/connection_id,
           departure_time TYPE /dmo/flight_departure_time,

          END OF connection.

    DATA connect TYPE connection.

*    filling the local structure using VALUE
    connect = value #(
                airport_from_id = 'AA'
                connection_id = '2222'
                departure_time = '012200' ) .

      connect = value #(
                airport_from_id = 'BB'
                connection_id = '444'
                departure_time = '022000' ) .


*    the second structure will override the first structure
    out->write( connect ).


  ENDMETHOD.
ENDCLASS.
