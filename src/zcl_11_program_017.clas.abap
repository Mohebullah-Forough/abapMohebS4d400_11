CLASS zcl_11_program_017 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_017 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA pass_name TYPE string.
    DATA trl_class TYPE string.
    DATA conn_id TYPE /dmo/connection_id.

*  creating reference varaible of lcl_flight class
    DATA passenger TYPE REF TO lcl_flight.

*    internal table for passanger
    DATA passengers_list TYPE TABLE OF REF TO lcl_flight.

*    creating object of the flight class
     passenger = NEW #(  ).
     passenger->set_passenger(
       EXPORTING
           i_pass_name = 'Moheb'
           i_trl_class = 'Economic'
           i_conn_id   = 200
     ).

*   appending the value to internal table
    APPEND passenger to passengers_list.

    passenger = NEW #(  ).
     passenger->set_passenger(
       EXPORTING
           i_pass_name = 'Azaad'
           i_trl_class = 'Business'
           i_conn_id   = 500
     ).

    APPEND passenger to passengers_list.


    passenger = NEW #(  ).
    passenger->set_passenger(
       EXPORTING
           i_pass_name = 'Sara'
           i_trl_class = 'Economic'
           i_conn_id   = 800
     ).

*   appending the value to internal table
    APPEND passenger to passengers_list.

    passenger = NEW #(  ).
    passenger->set_passenger(
       EXPORTING
           i_pass_name = 'Ahmad'
           i_trl_class = 'Business'
           i_conn_id   = 500
     ).

*   appending the value to internal table
    APPEND passenger to passengers_list.

    passenger = NEW #(  ).
    passenger->set_passenger(
       EXPORTING
           i_pass_name = 'Amjid'
           i_trl_class = 'Business'
           i_conn_id   = 100
     ).

*   appending the value to internal table
    APPEND passenger to passengers_list.

    out->write( '=================================================================' ).
    out->write( |          Number of Seats booked: { lcl_flight=>bookedSeats } | ).
    out->write( '=================================================================' ).

out->write( '=======================>> USING THE OBJECT TO CALL INSTANCE VARAIBLES <<============================================' ).
*    calling the get_passenger method using the object name to call the instance variables of the local class


    loop at passengers_list into passenger.
         passenger->get_passenger(
           IMPORTING
             e_pass_name = passenger->pass_name
             e_trl_class = passenger->trl_class
             e_conn_id   = passenger->conn_id
         ).
       out->write( |Passenger Name \t { passenger->pass_name } \t Travel Class: \t { passenger->trl_class } \t Connection id: \t { passenger->conn_id }| ).
    ENDLOOP.



    out->write( cl_abap_char_utilities=>newline && '=======================>> USING THE LOCAL VARAIBLES OF GLOBAL CLASS <<============================================' ).

* ===================================

*    calling the get_passenger method with using local varaibles in global class
    loop at passengers_list into passenger.
         passenger->get_passenger(
           IMPORTING
             e_pass_name = pass_name
             e_trl_class = trl_class
             e_conn_id   = conn_id
         ).
    out->write( |Passenger Name \t { pass_name }\tTravel Class: \t { trl_class } \tConnection id: \t{ conn_id }| ).
    ENDLOOP.



  ENDMETHOD.
ENDCLASS.
