*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_connection definition.

  public section.
  DATA pass_name TYPE string READ-ONLY.
  DATA carrier_id TYPE /dmo/carrier_id READ-ONLY.
  DATA connection_id TYPE /dmo/connection_id READ-ONLY.

  class-DATA number_of_connections TYPE i.


  METHODS: set_details
                    IMPORTING
                           i_pass_name TYPE string
                           i_carrier_id TYPE /dmo/carrier_id
                           i_connection_id TYPE /dmo/connection_id
                    RAISING
                      cx_abap_invalid_value.


  METHODS: get_details
                EXPORTING
                        e_pass_name TYPE string
                        e_carrier_id TYPE /dmo/carrier_id
                        e_connection_id TYPE /dmo/connection_id.

  protected section.
  private section.

endclass.

class lcl_connection implementation.

  method get_details.
            e_pass_name = pass_name.
            e_carrier_id = carrier_id.
            e_connection_id = connection_id.
  endmethod.

  method set_details.
            pass_name = i_pass_name.
          if i_carrier_id is INITIAL or i_connection_id is INITIAL.
            RAISE EXCEPTION TYPE cx_abap_invalid_value.
          ENDIF.
            carrier_id = i_carrier_id.
            connection_id = i_connection_id.

            number_of_connections = number_of_connections + 1.


  endmethod.

endclass.
