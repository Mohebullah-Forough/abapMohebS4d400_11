CLASS zcl_11_program_039 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_039 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  standard local internal table with unique key
  DATA internal_1 TYPE TABLE OF /dmo/connection.

*  standard table without unique key
  DATA internal_2 TYPE STANDARD TABLE OF /dmo/connection
                   with NON-UNIQUE DEFAULT KEY.

* sorted local internal table
 DATA internal_3 TYPE SORTED TABLE OF /dmo/connection
                 WITH NON-UNIQUE KEY airport_from_id.

*  hashed local internal table
  DATA internal_4 TYPE HASHED TABLE OF /dmo/connection
                  WITH UNIQUE KEY carrier_id connection_id.


    out->write( internal_1 ).
    out->write( internal_2 ).
    out->write( internal_3 ).
    out->write( internal_4 ).
  ENDMETHOD.
ENDCLASS.
