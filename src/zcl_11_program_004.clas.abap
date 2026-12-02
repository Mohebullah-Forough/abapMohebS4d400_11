CLASS zcl_11_program_004 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_004 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  CONSTANTS userName TYPE string VALUE 'Train_11'.
  DATA(name) = 'Mohebullah'.
  DATA(last_name) = 'Forough'.
*  DATA(dob) = '19900212'.
  DATA dob TYPE d VALUE '19900212'.

*  printing the values
    out->write( '------------------------------------------------------' ).
    out->write( '     Shwoing date using string template' ).
    out->write( '------------------------------------------------------' ).

*  printing date in the ISO format
    out->write( | { name } { last_name } the { userName } user was born on { dob DATE = ISO }| ).
*  printing date in the USER format
    out->write( | { name } { last_name } the { userName } was born on { dob DATE = USER }| ).


  ENDMETHOD.
ENDCLASS.
