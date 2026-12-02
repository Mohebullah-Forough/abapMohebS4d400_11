CLASS zcl_11_unit_2_exer_4_task_3 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_2_EXER_4_TASK_3 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(number1) = -8.
  DATA(number2) = 3.
  DATA(result) = number1 / number2.
  DATA result2 TYPE p LENGTH 3 DECIMALS 2.
  result2 = number1 / number2.


*  here we will lose some data due to inline declaration
*  because result is of type interger
    out->write( '------------------------------------------------------' ).
    out->write( '     S4D400 Unit 2 Exercise 4' ).
    out->write( '------------------------------------------------------' ).
    out->write( '       Lose of values' ).
    out->write( |Number1 is: { number1 } |  ).
    out->write( |Number2 is: { number2 } |  ).
    out->write( |Result is: { result } |  ).


*  there is no lose of data
*  because result2 is type decimal
    out->write( '------------------------------------------------------' ).
    out->write( '       No Lose of values' ).
     out->write( |Number1 is: { number1 } |  ).
    out->write( |Number2 is: { number2 } |  ).
    out->write( |Result is: { result2 } |  ).


  ENDMETHOD.
ENDCLASS.
