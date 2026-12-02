CLASS zcl_11_program_029 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_029 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  list of variables for the columns
    DATA connect TYPE /dmo/connection.

*    creating internal table
    DATA conn_tbl TYPE TABLE OF /dmo/connection.

  SELECT  *
        FROM /dmo/connection
        WHERE carrier_id = 'LH'
        INTO TABLE @conn_tbl.

*    getting the data using the connect workarea
*    loop AT conn_tbl into connect.
*        out->write( connect ).
*    ENDLOOP.

*    getting the data using the internal table
    loop AT conn_tbl into connect.
        out->write( conn_tbl ).
    ENDLOOP.






  ENDMETHOD.
ENDCLASS.
