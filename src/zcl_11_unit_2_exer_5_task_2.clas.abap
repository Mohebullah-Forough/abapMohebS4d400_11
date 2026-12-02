CLASS zcl_11_unit_2_exer_5_task_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_2_EXER_5_TASK_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  ( '------------------------------------------------------' ).
*  ( '     Unit 2 Exercise 5 task 2 from S4D400 Book ' ).
*  ( '------------------------------------------------------' ).

*  operator varaible
   DATA: op TYPE c,
        val1 Type i,
        val2 TYPE i,
        res TYPE i.

*       assigning values to variables
        op = '/'.
        val1 = 12.
        val2 = 3.


*    Operations based on input by user

   CASE op.
    WHEN '+'.
        res = val1 + val2.
        out->write( |Addition of { val1 } and { val2 } is: { res }| ).
    WHEN '-'.
        res = val1 - val2.
        out->write( |Subtraction of { val1 } and { val2 } is: { res }| ).
    WHEN '*'.
        res = val1 * val2.
        out->write( |Multiplication of { val1 } into { val2 } is: { res }| ).
    WHEN '/'.
       res = val1 / val2.
        out->write( |Divition of { val1 } by { val2 } is: { res }| )..
*    WHEN OTHERS.
*        out->write( |Sorry, wrong operator ...| ).
   ENDCASE.


  ENDMETHOD.
ENDCLASS.
