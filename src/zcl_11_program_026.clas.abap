CLASS zcl_11_program_026 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_026 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  list of variables for the columns
  DATA airportfrom TYPE /dmo/airport_from_id.
  DATA airportto TYPE /dmo/airport_to_id.

  SELECT SINGLE
        FROM /dmo/connection            "getting data from /dmo/connection
        FIELDS airport_from_id, airport_to_id
        WHERE carrier_id = 'LH'
            AND connection_id = '0400'
        INTO (@airportfrom, @airportto).

*    checking for success or failure message
        if sy-subrc <> 0.
             out->write( 'Sorry, no data is found!!' ).
        ELSE.

            out->write( airportfrom && |  | && airportto ).
        ENDIF.




  ENDMETHOD.
ENDCLASS.
