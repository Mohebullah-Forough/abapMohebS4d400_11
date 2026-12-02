CLASS zcl_11_program_015 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_015 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   ('------------------------------------------------------' ).
*   ( '    local internal table of type string ).
*   ( '------------------------------------------------------' ).

*    string data type internal table
     DATA name TYPE string.
     DATA names type TABLE of string.

*     appending values to the internal table
      name = 'Management'.
      APPEND name to names.

      name = 'SAP Classic'.
      APPEND name to names.

      name = 'SAP ABAP Cloud'.
      APPEND name to names.

      name = 'SAP BTP'.
      APPEND name to names.

*      retereiving data from internal table using the READ TABLE operations
       READ TABLE  names into name with key table_line = 'SAP ABAP Cloud'.


       IF names is not INITIAL.
        out->write( |Course name: { name }| ).
       ENDIF.


*       retereiving data from internal table using loop

        loop at names into name.
            out->write( |Course Name: { name }| ).

        ENDLOOP.



  ENDMETHOD.
ENDCLASS.
