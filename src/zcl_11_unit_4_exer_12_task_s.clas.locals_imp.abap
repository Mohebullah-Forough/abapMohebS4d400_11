*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_connection definition.

  public section.
    METHODS: constructor
            IMPORTING
                i_carrier_id TYPE /dmo/carrier_id
                i_connection_id TYPE /dmo/connection_id
            RAISING
              cx_abap_invalid_value.

     METHODS: get_output RETURNING VALUE(r_output) TYPE string_table.

  protected section.

  private section.
    DATA carrier_id TYPE /dmo/carrier_id.
    DATA connection_id TYPE /dmo/connection_id.
    DATA airport_from_id TYPE /dmo/airport_from_id.
    DATA airport_to_id TYPE /dmo/airport_to_id.
    DATA conn TYPE  /dmo/connection.

endclass.

class lcl_connection implementation.

  method constructor.
       carrier_id = i_carrier_id.
       connection_id = i_connection_id.
     IF i_carrier_id is INITIAL or i_connection_id is INITIAL.
        RAISE EXCEPTION TYPE cx_abap_invalid_value.
     ENDIF.
    select single
        from /dmo/connection
        FIELDS airport_from_id, airport_to_id
        where carrier_id = @i_carrier_id
            and
            connection_id = @i_connection_id
        INTO  ( @airport_from_id, @airport_to_id ).

        carrier_id = i_carrier_id.
        connection_id = i_connection_id.
  endmethod.

  method get_output.
        APPEND |===========================================| to r_output.
        APPEND | Carrier id: { carrier_id } | to r_output.
        APPEND | Connect id: { connection_id } | to r_output.
        APPEND | Departture: { airport_from_id } | to r_output.
        APPEND | Distinatin: { airport_to_id } | to r_output.
        APPEND |==========================================| to r_output.


  endmethod.

endclass.
