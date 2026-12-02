CLASS zcl_11_program_009 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_009 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


* variable declaration
  DATA: my_var TYPE i,
        result_val TYPE p LENGTH 8 DECIMALS 2,
        char_var TYPE c LENGTH 10 VALUE 'Mohebullah',
        char_var1 TYPE c LENGTH 4 VALUE 'Home',
        str_var TYPE string.

*  assigning values to the variables
    my_var = 12.
    result_val = '12.33'.
    str_var = 'Mohebullah Forough'.



*    printing the variable
    out->write( '--------------------------' ).
    out->write( 'Printing values of varaibles:' ).
    out->write( '--------------------------' ).
    out->write( 'Integer Value: ' &&  my_var ).
    out->write( 'Decimal Value: ' && result_val ).
    out->write( 'Char value with length (10): ' && char_var ).
    out->write(  'Char value with length (4): ' && char_var1 ).
    out->write( 'String value: ' && str_var ).







  ENDMETHOD.
ENDCLASS.
