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


    METHODS show_details RETURNING VALUE(result) TYPE string_table.

  protected section.

  private section.
    DATA carrierid TYPE /dmo/carrier_id.
    DATA connectionid TYPE /dmo/connection_id.
    DATA airportfromid TYPE /dmo/airport_from_id.
    DATA airporttoid TYPE /dmo/airport_to_id.

    DATA airlinename TYPE /dmo/carrier_name.


endclass.

class lcl_connection implementation.

  method constructor.
    IF i_carrier_id IS INITIAL or i_connection_id IS INITIAL.
        RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.

     Select SINGLE
        FROM z11_i_connection
        FIELDS CarrierId, ConnectionId, AirportFromId, AirportToId, \_Airline-Name
        WHERE CarrierId = @i_carrier_id
        and
        ConnectionId = @i_connection_id
        into ( @carrierid,@connectionid, @airportfromid, @airporttoid, @airlinename ).



  endmethod.

  method show_details.
        APPEND |=============================================| TO result.
        APPEND |CarrierId: { carrierid } Name: { airlinename } | To result.
        APPEND |Connection Id: { connectionid } | To result.
        APPEND |From: { airportfromid } | To result.
        APPEND |To: { airporttoid } | To result.

  endmethod.

endclass.

