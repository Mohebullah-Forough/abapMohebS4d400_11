CLASS zcl_11_unit_2_exer_5_task_4 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_2_EXER_5_TASK_4 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   ( '------------------------------------------------------' ).
*   ( '     Unit 2 Exercise 5 task 4 from S4D400 Book ' ).
*   ( '------------------------------------------------------' ).

*  variable declaration
   DATA: op TYPE c,
        val1 Type i,
        val2 TYPE i,
        res TYPE i,
        output TYPE string.

*        assigning values to variables
        op = '/'.

        TRY.
                val1 = 12.
                val2 = 3.
            CATCH CX_SY_CONVERSION_NO_NUMBER.
                out->write( |Enter an integer| ).
        ENDTRY.


*    Operations based on input by user

   CASE op.
    WHEN '+'.
        res = val1 + val2.
        output =  |Addition of { val1 } and { val2 } is: { res }| .
    WHEN '-'.
        res = val1 - val2.
        output =  |Subtraction of { val1 } and { val2 } is: { res }| .
    WHEN '*'.
        res = val1 * val2.
        output =  |Multiplication of { val1 } into { val2 } is: { res }| .
    WHEN '/'.
        TRY.    " exception handling if the second operator is zero
            res = val1 / val2.
            output =  |Divition of { val1 } by { val2 } is: { res }| .
        CATCH CX_SY_ZERODIVIDE.
            output =  |The value { val1 } cannot be divided by { val2 } (Invalid Operation) | .
        ENDTRY.

    WHEN OTHERS.
        output =  |Sorry, wrong operator { op } is not valid| .
   ENDCASE.


*    printing the output of the program
     out->write( output ).


  ENDMETHOD.
ENDCLASS.
