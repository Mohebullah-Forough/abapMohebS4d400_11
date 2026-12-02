CLASS zcl_11_program_032 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_032 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   TYPES:BEGIN OF connection,
           airport_from_id TYPE /dmo/airport_from_id,
           connection_id TYPE /dmo/connection_id,
           message TYPE symsg,
           departure_time TYPE /dmo/flight_departure_time,

          END OF connection.

    DATA connect TYPE connection.

*    filling the local structure
    connect-airport_from_id = 'AA'.
    connect-connection_id = '2222'.
*    filling the nested structure
    connect-message-msgty = 'E'.
    connect-message-msgid = '001'.
    connect-message-msgno = '12'.
    connect-departure_time = '012200'.



*    accessing the data of the structure
    out->write( connect ).

  ENDMETHOD.
ENDCLASS.
