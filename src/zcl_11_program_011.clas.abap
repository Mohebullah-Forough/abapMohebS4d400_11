CLASS zcl_11_program_011 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_011 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   this program is for practice purpose and include he following topics in simple form included
*           1. in-line variable
*           2. Arithmetic operations
*           3. loop
*           4. condition (if condition)
*           5. Exception handling


*  variable
   DATA(num1) = 4.



*   printing multiplication table


* TRY.  " checking if the input is an integer

    IF num1 > 0.
            Do 10 times.
                out->write( |{ sy-index } * { num1 } = { sy-index * num1 } | ).
            enddo.
    ELSEIF num1 <= 0.
     out->write( |there is no multiplication table for zero or belwo| ).
    ENDIF.

*CATCH CONVT_NO_NUMBER.
*            out->write( | Please enter an integer | ).
*ENDTRY.








  ENDMETHOD.
ENDCLASS.
