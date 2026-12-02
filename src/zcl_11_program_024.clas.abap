CLASS zcl_11_program_024 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_024 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* variable to store the single data of the columns
  DATA airportfrom TYPE /dmo/airport_from_id.

  SELECT SINGLE
        FROM /dmo/connection            " getting data from /dmo/connection database table
        FIELDS airport_from_id
        WHERE carrier_id = 'LH'
            AND connection_id = '0400'
        INTO @airportfrom.

        out->write( airportfrom ).

  ENDMETHOD.
ENDCLASS.
