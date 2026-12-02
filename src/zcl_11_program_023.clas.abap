CLASS zcl_11_program_023 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_023 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  reference of the class
    DATA flight TYPE REF TO lcl_flights.

*    internal table
    data  flights TYPE TABLE OF REF TO lcl_flights.
    DATA counter TYPE i VALUE 0.
    DATA rejected TYPE i VALUE 0.

*    creating flights details and adding to the internal table

    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Hektr'
                 i_pass_phone = '22112233'
                 i_airport_from = 'USA'
                 i_airport_to = 'FRA'
                 i_carrier_id = 'HH'
                 i_connection_id = 001
        ).
        APPEND flight to flights.
      CATCH cx_abap_invalid_value.
            rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.




    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Ngoc'
                 i_pass_phone = '55664444'
                 i_airport_from = 'USA'
                 i_airport_to = 'FRA'
                 i_carrier_id = ''
                 i_connection_id = 001

        ).
        APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.




    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Moheb'
                 i_pass_phone = '55664444'
                 i_airport_from = 'USA'
                 i_airport_to = 'FRA'
                 i_carrier_id = 'MM'
                 i_connection_id = 001
        ).
    APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.


    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Vikzr'
                 i_pass_phone = '88644544'
                 i_airport_from = 'DEU'
                 i_airport_to = 'FRA'
                 i_carrier_id = 'VV'
                 i_connection_id = 004
        ).
    APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.




    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Maxim'
                 i_pass_phone = '544466455'
                 i_airport_from = 'ITA'
                 i_airport_to = 'FRA'
                 i_carrier_id = ''
                 i_connection_id = 002
        ).
       APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.


    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Omar'
                 i_pass_phone = '55664444'
                 i_airport_from = 'FRA'
                 i_airport_to = 'DEU'
                 i_carrier_id = 'OO'
                 i_connection_id = 007
        ).
    APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.


    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Axel'
                 i_pass_phone = '56564444'
                 i_airport_from = 'ESP'
                 i_airport_to = 'FRA'
                 i_carrier_id = 'AA'
                 i_connection_id = 005
        ).
        APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.


    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Mnsa'
                 i_pass_phone = '77885544'
                 i_airport_from = 'IND'
                 i_airport_to = 'DUE'
                 i_carrier_id = 'MM'
                 i_connection_id = 006
        ).
    APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.


    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Izudn'
                 i_pass_phone = '777555333'
                 i_airport_from = 'ESP'
                 i_airport_to = 'IND'
                 i_carrier_id = 'II'
                 i_connection_id = 012
        ).
        APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.


    TRY.
        counter = counter + 1.
        flight = NEW #(
                 i_pass_name = 'Priya'
                 i_pass_phone = '66554433'
                 i_airport_from = 'IND'
                 i_airport_to = 'ITA'
                 i_carrier_id = 'PP'
                 i_connection_id = 005
        ).
       APPEND flight to flights.
      CATCH cx_abap_invalid_value.
      rejected = rejected + 1.
        out->write( |              Connection not Booked for passenger: [{ counter }]| ).
    ENDTRY.


    out->write( |       ===========================================================| ).
    out->write( |        Total Number of Bookings: [{ lcl_flights=>totalBooking }]| ).
    out->write( |       ===========================================================| ).
*    showing list of bookings
    loop AT flights into flight.
        out->write( flight->get_details( ) ).
    ENDLOOP.

    out->write( |       ===========================================================| ).
    out->write( |        Rejected List: [{ rejected }]| ).
    out->write( |       ===========================================================| ).


  ENDMETHOD.
ENDCLASS.
