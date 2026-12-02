CLASS zcl_11_program_013 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_013 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA: gv_value1 TYPE i VALUE 12,
       gv_value2 type i VALUE 13,
       gv_value3 TYPE p LENGTH 5 DECIMALS 2,
       curr_code TYPE c LENGTH 3 value 'EUR'.

*       printing the variables using the string template | |
    out->write( '------------------------------------------------------' ).
    out->write( '     Program showing the String template' ).
    out->write( '------------------------------------------------------' ).

    out->write( | Total of { gv_value1 } and { gv_value2 } is { gv_value1 + gv_value2 } { curr_code }  | ).








  ENDMETHOD.
ENDCLASS.
