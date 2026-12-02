*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_connection definition.

  public section.

  DATA carrier_id TYPE /dmo/carrier_id.
  DATA connection_id TYPE /dmo/connection_id.

  CLASS-DATA number_of_connections TYPE i.

  METHODS set_attributes
        IMPORTING
            i_carrier_id TYPE /dmo/carrier_id
            i_connection_id TYPE /dmo/connection_id
        RAISING
          cx_abap_invalid_value.

  METHODS get_output RETURNING VALUE(r_output) TYPE string_table.

  protected section.
  private section.

endclass.

class lcl_connection implementation.



  method set_attributes.
        if i_carrier_id is INITIAL or i_connection_id is INITIAL.
            RAISE EXCEPTION TYPE CX_ABAP_INVALID_VALUE.
        ENDIF.
        me->carrier_id = i_carrier_id.
        me->connection_id = i_connection_id.
        number_of_connections = number_of_connections + 1.
  endmethod.

  method get_output.
        APPEND | { carrier_id }| to r_output.
        APPEND | { connection_id } | to r_output.
        APPEND | ======================== | to r_output.
  endmethod.

endclass.
