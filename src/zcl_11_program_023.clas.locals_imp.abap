*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations


class lcl_flights definition.

  public section.
  CLASS-DATA totalBooking TYPE i.

  METHODS: constructor
            IMPORTING
                i_pass_name type string
                i_pass_phone type string
                i_airport_from TYPE /dmo/airport_from_id
                i_airport_to type /dmo/airport_to_id
                i_carrier_id TYPE /dmo/carrier_id
                i_connection_id TYPE /dmo/connection_id
            RAISING
              cx_abap_invalid_value.


   METHODS: get_details RETURNING VALUE(pass_list) TYPE string_table.
*             EXPORTING
*                e_pass_name type string
*                e_pass_phone type string
*                e_airport_from TYPE /dmo/airport_from_id
*                e_airport_to type /dmo/airport_to_id
*                e_carrier_id TYPE /dmo/carrier_id
*                e_connection_id TYPE /dmo/connection_id.

  protected section.

  private section.
    DATA pass_name TYPE string.
    DATA pass_phone TYPE string.
    DATA airport_from type /dmo/airport_from_id.
    DATA airport_to type /dmo/airport_to_id.
    DATA carrier_id TYPE /dmo/carrier_id.
    DATA connection_id TYPE /dmo/connection_id.


endclass.

class lcl_flights implementation.

  method constructor.

        IF i_carrier_id is INITIAL or i_connection_id is INITIAL.
            RAISE EXCEPTION TYPE cx_abap_invalid_value.
        ENDIF.
        pass_name = i_pass_name.
        pass_phone = i_pass_phone.
        airport_from = i_airport_from.
        airport_to = i_airport_to.
        carrier_id = i_carrier_id.
        connection_id = i_connection_id.
        totalBooking = totalBooking + 1.
  endmethod.

  method get_details.

            APPEND |   { sy-tabix }.Passenger Name: \t{ pass_name }\t Phone: \t{ pass_phone }\t From: \t{ airport_from }\t To: { airport_to }\t Carrier ID: \t { carrier_id }\t Connection ID: \t { connection_id } | to pass_list.
  endmethod.

endclass.
