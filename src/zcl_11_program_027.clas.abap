CLASS zcl_11_program_027 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_027 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  list of variables for the columns
    DATA connect TYPE /dmo/connection.

  SELECT SINGLE *
        FROM /dmo/connection            "getting data from /dmo/connection
        WHERE carrier_id = 'LH'
            AND connection_id = '0400'
        INTO @connect.

*    checking for success or failure message
        if sy-subrc <> 0.
             out->write( 'Sorry, no data is found!!' ).
        ELSE.

            out->write( connect ).
        ENDIF.

  ENDMETHOD.
ENDCLASS.
