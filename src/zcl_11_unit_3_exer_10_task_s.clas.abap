CLASS zcl_11_unit_3_exer_10_task_s DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_3_EXER_10_TASK_S IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  varaibles
  DATA carrier_id TYPE /dmo/carrier_id.
  DATA connection_id TYPE /dmo/connection_id.
  DATA result TYPE string_table.

*  reference of class
   DATA connection TYPE REF TO lcl_connection.
*   internalt table
   DATA connections TYPE table of REF TO lcl_connection.

*   adding carrier and connection and append to internal table
    connection = NEW #( ).
    TRY.
        connection->set_attributes(
          i_carrier_id    = 'AA'
          i_connection_id = 200
        ).
      CATCH cx_abap_invalid_value.
        out->write( |carrier id or connection id is a must | ).
    ENDTRY.
    APPEND connection to connections.

*   adding carrier and connection and append to internal table
    connection = NEW #( ).
    TRY.
        connection->set_attributes(
          i_carrier_id    = 'LH'
          i_connection_id = 500
        ).
      CATCH cx_abap_invalid_value.
        out->write( |carrier id or connection id is a must | ).
    ENDTRY.
    APPEND connection to connections.

*   adding carrier and connection and append to internal table
    connection = NEW #( ).
    TRY.
        connection->set_attributes(
          i_carrier_id    = 'SQ'
          i_connection_id = 700
        ).
      CATCH cx_abap_invalid_value.
        out->write( |carrier id or connection id is a must | ).
    ENDTRY.
    APPEND connection to connections.


*    printing the output
    LOOP AT connections into connection.

       out->write( connection->get_output( )  ).


    ENDLOOP.




  ENDMETHOD.
ENDCLASS.
