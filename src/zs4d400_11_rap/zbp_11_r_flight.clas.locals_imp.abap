CLASS LHC_Z11_R_FLIGHT DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR Flight
        RESULT result,
      checkPrice FOR VALIDATE ON SAVE
           IMPORTING keys FOR Flight~checkPrice.
ENDCLASS.

CLASS LHC_Z11_R_FLIGHT IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.


  METHOD checkPrice.

    READ ENTITIES OF Z11_R_Flight IN LOCAL MODE
        ENTITY flight
        FIELDS ( price )
        WITH CORRESPONDING #( keys )
        RESULT DATA(flights).

       LOOP AT flights into DATA(flightList).
            if flightList-price <= 0.

                DATA(myMsg) = me->new_message(
                          id       = 'ZS4D400_11_MESSAGE'
                          number   = '004'
                          severity = ms-error
                        ).


                DATA rep_record LIKE LINE OF reported-flight.
                    rep_record-%tky = flightList-%tky.
                    rep_record-%msg = myMsg.
                    APPEND rep_record TO reported-flight.

                DATA fail_record LIKE LINE OF failed-flight.
                    fail_record-%tky = flightList-%tky.
                    APPEND fail_record TO failed-flight.

            ENDIF.
       ENDLOOP.


  ENDMETHOD.

ENDCLASS.
