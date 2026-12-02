CLASS zcl_11_program_006 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_006 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(val_1) = 12.
  DATA(val_2) = 6.
  DATA result_val TYPE p DECIMALS 2.


*  arithmetic operations

    out->write( '------------------------------------------------------' ).
    out->write( '     Program showing the Arithmetic Operations' ).
    out->write( '------------------------------------------------------' ).
*  Addition
    result_val = val_1 + val_2.
    out->write( 'Addition: ' &&  result_val ).


*  Subtraction
    result_val = val_1 - val_2.
    out->write( 'Subtraction: ' && result_val ).


*   Multiplication
    result_val = val_1 * val_2.
    out->write( 'Multiplication: ' && result_val ).


*  Devision
    result_val = val_1 / val_2.
    out->write( 'Division: ' && result_val ).

  ENDMETHOD.
ENDCLASS.
