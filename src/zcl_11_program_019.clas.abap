CLASS zcl_11_program_019 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_019 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


*   ('------------------------------------------------------' ).
*   ( '    local internal table of type integer ).
*   ( '------------------------------------------------------' ).

    DATA numbers TYPE i value 22.

*    internal integer table
    DATA intr_tbl TYPE TABLE OF i.

*    appending values to the internal table
    APPEND numbers to intr_tbl.

    numbers = 30.
    APPEND numbers to intr_tbl.

    numbers = 4000.
    APPEND numbers to intr_tbl.

*    printing the values of the internal table
    LOOP at intr_tbl into numbers.
        out->write( numbers ).
    ENDLOOP.





  ENDMETHOD.
ENDCLASS.
