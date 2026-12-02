CLASS zcl_11_unit_4_exer_13_task_2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_4_EXER_13_TASK_2 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  creating reference variable
    DATA connection TYPE REF TO lcl_connection.

*    creating internal table
    DATA connections TYPE TABLE OF REF TO lcl_connection.

*    creating object
    TRY.
         connection = NEW #(
                i_carrier_id = 'SQ'
         ).
         APPEND connection to connections.
        CATCH cx_abap_invalid_value.
            out->write( |Error| ).
     ENDTRY.

*     getting the value
       LOOP AT connections into connection.
            out->write( connection->get_connections( ) ).
       ENDLOOP.



  ENDMETHOD.
ENDCLASS.
