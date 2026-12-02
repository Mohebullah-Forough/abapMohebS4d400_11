CLASS zcl_11_program_012 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_012 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  list of variable to find the area of circle
    DATA radius TYPE i VALUE 5.
    CONSTANTS pi_var TYPE decfloat16 VALUE '3.14'.
    DATA circle_area TYPE decfloat16.

    circle_area = pi_var * radius * radius.

*    printing the area of circle
    out->write(
      EXPORTING
        data   = 'The area of the circle is: ' && circle_area
*        name   =
*      RECEIVING
*        output =
    ).


  ENDMETHOD.
ENDCLASS.
