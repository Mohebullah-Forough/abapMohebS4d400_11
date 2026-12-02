CLASS zcl_11_program_028 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_028 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  list of variables for the columns
    DATA connect TYPE /dmo/connection.

  SELECT  *
        FROM /dmo/connection
        INTO @connect.

    out->write( connect ).
    ENDSELECT..

*


  ENDMETHOD.
ENDCLASS.
