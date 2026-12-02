CLASS zcl_11_program_021 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_021 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    list of variables
    DATA pass_name TYPE string.
    DATA carrier_id TYPE /dmo/carrier_id.
    DATA connection_id TYPE /dmo/connection_id.
    DATA pass_num TYPE i.
    DATA rejected_booking TYPE i VALUE 0.
    DATA failed_num TYPE i VALUE 0.


*  creating reference varaible of the local class
    DATA connection TYPE REF TO lcl_connection.

*    creating internal table
    DATA connections TYPE TABLE OF REF TO lcl_connection.

*    creating object and setting values to the local class attributes
    connection = NEW #( ).
    TRY.
        failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Hektr'
          i_carrier_id    = 'AA'
          i_connection_id = 500
        ).
        APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '    Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
    ENDTRY.




     connection = NEW #( ).
    TRY.
         failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Moheb'
          i_carrier_id    = 'LL'
          i_connection_id = 200
        ).
        APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '    Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
    ENDTRY.




     connection = NEW #( ).
    TRY.
        failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Viktr'
          i_carrier_id    = 'LL'
          i_connection_id = 200
        ).
        APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '     Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
    ENDTRY.



     connection = NEW #( ).
    TRY.
        failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Maxim'
          i_carrier_id    = 'SQ'
          i_connection_id = 300
        ).
        APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '    Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
    ENDTRY.




     connection = NEW #( ).
    TRY.
        failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Omar'
          i_carrier_id    = 'KK'
          i_connection_id = 800
        ).
    APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '    Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
    ENDTRY.





     connection = NEW #( ).
    TRY.
        failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Axel'
          i_carrier_id    = ''
          i_connection_id = 800
        ).
    APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '    Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
    ENDTRY.




      connection = NEW #( ).
    TRY.
        failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Mnasa'
          i_carrier_id    = 'BB'
          i_connection_id = 800
        ).
    APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '    Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
    ENDTRY.





      connection = NEW #( ).
    TRY.
        failed_num = failed_num + 1.
        connection->set_details(
          i_pass_name     = 'Priya'
          i_carrier_id    = 'LL'
          i_connection_id = 700
        ).
       APPEND connection to connections.
      CATCH cx_abap_invalid_value.
        out->write( '    Connection is not booked for passenger no. ' && failed_num ).
        rejected_booking = rejected_booking + 1.
*         APPEND connection to connections.
    ENDTRY.




    out->write( |    ============================================================| ).
    out->write( |            Total Number of Connections Booked: [{ lcl_connection=>number_of_connections }]| ).
    out->write( |    ============================================================| ).
*    printing the connection by calling the get_details method
    LOOP AT connections into connection.
        connection->get_details(
          IMPORTING
            e_pass_name     = pass_name
            e_carrier_id    = carrier_id
            e_connection_id = connection_id
        ).

        out->write( |    { sy-tabix }. Passenger Name: \t { pass_name } \t Carrier ID: \t { carrier_id } \t Connection Id: { connection_id }| ).

    ENDLOOP.

        out->write( |    ============================================================| ).
        out->write( |            Rejected Number of Booking: [{ rejected_booking }]| ).
        out->write( |    ============================================================| ).


  ENDMETHOD.
ENDCLASS.
