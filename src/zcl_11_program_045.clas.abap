CLASS zcl_11_program_045 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_045 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  creating stucture
  TYPES: BEGIN OF st_connection,
            carrier_id type /dmo/carrier_id,
            connection_id TYPE /dmo/connection_id,
            carrier_name TYPE /dmo/carrier_name,
            airline_from_id TYPE /dmo/airport_from_id,
            END OF st_connection.

*   creating internal table
    TYPES connections TYPE  st_connection.

   TYPES  conn_tbl TYPE table of connections.

   DATA intr_tbl TYPE conn_tbl.

*    inserting values into internal table using VALUE keyword
    intr_tbl = VALUE #(
                            (
                            carrier_id = 'MA'
                            connection_id = '0012'
                            carrier_name = 'Moheb Ariline'
                            airline_from_id = '100'
                            )
                            (
                            carrier_id = 'LA'
                            connection_id = '0014'
                            carrier_name = 'Saf Ariline'
                            airline_from_id = '120'
                            )

                       ).


    out->write(
      EXPORTING
        data   = intr_tbl
*        name   =
*      RECEIVING
*        output =
    ).




  ENDMETHOD.
ENDCLASS.
