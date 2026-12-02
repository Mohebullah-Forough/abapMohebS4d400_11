*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations


class lcl_connection definition.

  public section.

    CLASS-DATA counter TYPE i VALUE 0 READ-ONLY.


  METHODS: constructor
            IMPORTING
                i_carrier_id TYPE /dmo/carrier_id
            RAISING
              cx_abap_invalid_value.

   METHODS: get_connections RETURNING VALUE(con_result) TYPE string_table.

  protected section.
  private section.
    DATA carrierid TYPE /dmo/carrier_id.
    DATA connectionid TYPE /dmo/connection_id.
    DATA airportname TYPE /dmo/carrier_name.
    DATA airportfromid TYPE /dmo/airport_from_id.
    DATA airporttoid TYPE /dmo/airport_to_id.
    DATA depCity TYPE /dmo/city.
    DATA desCity TYPE /dmo/city.


endclass.

class lcl_connection implementation.

  method constructor.
        IF i_carrier_id IS INITIAL.
            RAISE EXCEPTION TYPE cx_abap_invalid_value.
        ENDIF.

        SELECT carrierId, connectionid, airportfromid, airporttoid, \_AirlineAssociation-name, \_depAirport-city
            FROM zmoheb_connection_view
            WHERE carrierid = @i_carrier_id
            INTO @DATA(connection).
        ENDSELECT.

        IF sy-subrc = 0.
                 carrierid  = connection-CarrierId.
                 connectionid = connection-ConnectionId.
                 airportname = connection-name.
                 airportfromid = connection-AirportFromId.
                 airporttoid = connection-AirportToId.
                 depCity = connection-city.

        ENDIF.

        counter = counter + 1.
*
  endmethod.

  method get_connections.
        APPEND |        ============ Connection Information ===========| to con_result.
        APPEND |            Carrier id:\t { carrierid } | TO con_result.
        APPEND |            Airport id:\t { airportfromid } | TO con_result.
        APPEND |            Airline Nme: { airportname } | TO con_result.
        APPEND |            Connect id:\t { connectionid } | TO con_result.

        APPEND |        ============ Departure Information ===========| to con_result.

        APPEND |           Departure Id:\t { airportfromid } | TO con_result.
        APPEND |           Departure Airport:\t { airportname } | TO con_result.

        APPEND |        ============ Destination Information =============| to con_result.
        APPEND |           Destination Id:\t { airporttoid } | TO con_result.
        APPEND |           Destination Airport:\t { desCity } | TO con_result.
        APPEND |====================================================================================| TO con_result.
  endmethod.

endclass.
