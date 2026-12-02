CLASS zcl_11_program_016 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_016 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA var_loc TYPE REF TO lcl_travel.
  var_loc = NEW #(  ).
  out->write( |Source Name: { var_loc->srcname } |  ).

  ENDMETHOD.
ENDCLASS.
