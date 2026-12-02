CLASS zcl_11_program_037 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_037 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


  TYPES:BEGIN OF connection,
           airport_from_id TYPE /dmo/airport_from_id,
           connection_id TYPE /dmo/connection_id,
           departure_time TYPE /dmo/flight_departure_time,

          END OF connection.

      TYPES:BEGIN OF scnd_connection,
           airport_from_id TYPE /dmo/airport_from_id,
           connection_id TYPE /dmo/connection_id,
           message TYPE symsg,
           departure_time TYPE /dmo/flight_departure_time,

          END OF scnd_connection.



*    first structure
    DATA connect TYPE connection.
*    second structur
    data scnd_connect TYPE scnd_connection.

*    filling first  structure
    connect-airport_from_id = 'AA'.
    connect-connection_id = '2222'.
    connect-departure_time = '012200'.

     scnd_connect = CORRESPONDING #( connect ).

*    printing the second structure
    out->write( scnd_connect ).

  ENDMETHOD.
ENDCLASS.
