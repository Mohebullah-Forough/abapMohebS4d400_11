CLASS zcl_11_unit_4_exer_12_task_s DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_4_EXER_12_TASK_S IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  creating reference variable of the class
    DATA connection TYPE REF TO lcl_connection.

*    creating internal table
    DATA connections TYPE TABLE of REF TO lcl_connection.

*    creating object of the class and calling the constructor
    try.

        connection = NEW #(
            i_carrier_id  = 'AA'
            i_connection_id = '0017'
         ).
         APPEND connection to connections.
        CATCH cx_abap_invalid_value.
     ENDTRY.

     try.

        connection = NEW #(
            i_carrier_id  = 'AA'
            i_connection_id = '0017'
         ).
         APPEND connection to connections.
        CATCH cx_abap_invalid_value.
     ENDTRY.



     loop at connections into connection.
     out->write( connection->get_output( ) ).
    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
