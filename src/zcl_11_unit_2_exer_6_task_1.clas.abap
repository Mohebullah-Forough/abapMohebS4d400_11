CLASS zcl_11_unit_2_exer_6_task_1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_2_EXER_6_TASK_1 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   ( '------------------------------------------------------' ).
*   ( '     Unit 2 Exercise 6 task 1 from S4D400 Book ' ).
*   ( '------------------------------------------------------' ).

*   list of variables
    CONSTANTS iter_val TYPE i VALUE 10.
    DATA: num TYPE i,
          sumVal TYPE i VALUE 0.

    DATA intr_tbl TYPE TABLE of i.

*    loop to get the sum of all numbers ( Fibonacci numbers )
*     add adding value to internal table

     Do iter_val  times.
        sumVal += sy-index.
        num = sumVal.
        APPEND num to intr_tbl.
     ENDDO.

*    print the total as first output
     out->write( |Total is { sumVal }| ).
     out->write( |====================== | ).




  ENDMETHOD.
ENDCLASS.
