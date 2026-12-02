CLASS zcl_11_unit_4_exer_13_task_1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_4_EXER_13_TASK_1 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  creating reference variable
    DATA connection TYPE REF TO lcl_connection.

*    creating internal table
    DATA connections TYPE TABLE OF REF TO lcl_connection.

*    creating object
     try.
          connection = NEW #(
        i_carrier_id = 'SQ'
        i_connection_id = '0001'
     ).
     APPEND connection to connections.

       catch cx_abap_invalid_value.
        out->write( |Sorry, exception| ).
     endtry.

     try.
          connection = NEW #(
        i_carrier_id = ''
        i_connection_id = '0058'
     ).
     APPEND connection to connections.

       catch cx_abap_invalid_value.
        out->write( |Sorry, exception| ).
     endtry.

     LOOP AT connections into connection.
            out->write( connection->show_details( ) ).
     ENDLOOP.


  ENDMETHOD.
ENDCLASS.
