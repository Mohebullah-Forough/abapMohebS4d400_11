CLASS LHC_Z11_R_CONNECTION DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR Connections
        RESULT result,
      checkKey FOR VALIDATE ON SAVE
           IMPORTING keys FOR Connections~checkKey.
ENDCLASS.

CLASS LHC_Z11_R_CONNECTION IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.

  METHOD checkKey.

    READ ENTITIES OF Z11_r_connection IN LOCAL MODE
        ENTITY Connections FIELDS ( uuid carrierid connectionid )
        WITH CORRESPONDING #( keys )
        RESULT DATA(connection).


    LOOP AT connection into DATA(connections).

        SELECT FROM z11_connection
        FIELDS uuid
        WHERE carrier_id = @connections-carrierid and
              connection_id = @connections-connectionid and
              uuid          <> @connections-uuid

       union

       SELECT FROM z11_d_connection
       FIELDS uuid
       WHERE carrierid = @connections-carrierid
       and   connectionid = @connections-connectionid
       and   uuid      <> @connections-uuid

       INTO TABLE @DATA(check_result).


    IF check_result IS NOT INITIAL.
        DATA(message) = me->new_message(
                          id       = 'ZS4D400_11_MESSAGE'
                          number   = '001'
                          severity = ms-error
                          v1       = connections-carrierid
                          v2       = connections-connectionid
*                          v3       =
*                          v4       =
                        ).


      DATA reported_record LIKE LINE OF reported-connections.
        reported_record-%tky = connections-%tky.
        reported_record-%msg = message.
        reported_record-%element-carrierid = if_abap_behv=>mk-on.
        reported_record-%element-connectionid = if_abap_behv=>mk-on.
        APPEND reported_record to reported-connections.


     DATA failed_record LIKE LINE OF failed-connections.
        failed_record-%tky = connections-%tky.
        APPEND failed_record TO failed-connections.

    ENDIF.
    ENDLOOP.


  ENDMETHOD.

ENDCLASS.
