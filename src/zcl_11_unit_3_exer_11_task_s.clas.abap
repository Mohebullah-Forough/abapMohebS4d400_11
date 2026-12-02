CLASS zcl_11_unit_3_exer_11_task_s DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_3_EXER_11_TASK_S IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  variables list
    DATA carrier_id TYPE /dmo/carrier_id.
    DATA connection_id TYPE  /dmo/connection_id.

*   reference variable
    DATA connection TYPE REF TO lcl_connection.

*    internal table
    DATA connections TYPE TABLE OF REF TO lcl_connection.

*    creating object of the class and adding values to the connetionId and carrierId
    connection = NEW #(
            carrier_id = 'LH'
            connection_id = 200
            ).
     APPEND connection to connections.


    connection = NEW #(
            carrier_id = 'AA'
            connection_id = 300
            ).
     APPEND connection to connections.

     connection = NEW #(
            carrier_id = 'SQ'
            connection_id = 400
            ).
     APPEND connection to connections.

     connection = NEW #(
            carrier_id = 'AA'
            connection_id = 500
            ).
     APPEND connection to connections.

     connection = NEW #(
            carrier_id = 'HG'
            connection_id = 800
            ).
     APPEND connection to connections.

     connection = NEW #(
            carrier_id = 'LL'
            connection_id = 400
            ).
     APPEND connection to connections.

    loop at connections into connection.
         out->write( connection->get_attribute( ) ).

    ENDLOOP.
     out->write( '======================================' ).
     out->write( |Total number of bookings: { connection->get_number_of_booking( ) }| ).


  ENDMETHOD.
ENDCLASS.
