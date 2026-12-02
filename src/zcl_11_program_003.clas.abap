
CLASS zcl_11_program_003 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
        class-methods showSum
                        importing
                                val1 type i
                                val2 type i
                        exporting
                                result type i.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_003 IMPLEMENTATION.


    method showSum.
        result = val1 + val2.
    endmethod.


  METHOD if_oo_adt_classrun~main.

  data: sumVal type i.

  zcl_11_program_003=>showSum(
    exporting
        val1 = 12
        val2 = 24
    importing
        result = sumVal
  ).

  out->write( 'The total Sum is: ' && sumVal ).


  ENDMETHOD.
ENDCLASS.
