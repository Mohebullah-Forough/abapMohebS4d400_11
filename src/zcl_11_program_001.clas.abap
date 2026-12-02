CLASS zcl_11_program_001 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_001 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    out->write( 'Woo!! My Journey into SAP ABAP Cloud Begins Today!' ).
   out->write(
     EXPORTING
        data   = 'Welcome message from a full WRITE method'
*        name   =
*      RECEIVING
*        output =
    ).

  ENDMETHOD.
ENDCLASS.
