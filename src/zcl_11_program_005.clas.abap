CLASS zcl_11_program_005 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_005 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  program to show voting rights using if condition

    DATA(name) = 'Moheb'.
    DATA(age) = 4.

    out->write( '------------------------------------------------------' ).
    out->write( '     Program to show conditions using IF statemetns' ).
    out->write( '------------------------------------------------------' ).


    out->write( 'Welcome to voting center ' ).
    out->write( |Mr./Mrs.  { name } | ).
    if age > 18.
        out->write( |Your age is { age } and can vote | ).
    ELSEIF age < 18.
        out->write( |Your age is { age } but you cannot vote | ).
    ELSEIF age <> 18.
        out->write( |Your age is 18 and you can also vote this year| ).
    ENDIF.





  ENDMETHOD.
ENDCLASS.
