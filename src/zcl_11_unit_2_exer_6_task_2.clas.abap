CLASS zcl_11_unit_2_exer_6_task_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_2_EXER_6_TASK_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   ( '------------------------------------------------------' ).
*   ( '     Unit 2 Exercise 6 task 2 from S4D400 Book ' ).
*   ( '------------------------------------------------------' ).

*   list of variables
    CONSTANTS iter_val TYPE i VALUE 10.
    DATA: num TYPE i,
          sumVal TYPE i.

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

*     printing all values from internal table
      IF sy-subrc = 0.
      ENDIF.
       loop at intr_tbl  into data(num2).
            out->write( | Value at  index[{ sy-tabix  }] is { num2 } | ).
       ENDLOOP.


  ENDMETHOD.
ENDCLASS.
