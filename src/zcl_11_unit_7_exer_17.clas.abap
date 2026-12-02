CLASS zcl_11_unit_7_exer_17 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_UNIT_7_EXER_17 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  reading the data
*    DATA idValue TYPE TABLE FOR READ IMPORT /dmo/i_agencytp.
*   updating data
    DATA updateVal TYPE TABLE FOR update /dmo/i_agencytp.
    updateVal = VALUE #( ( agencyid = '070011' name = 'Mohebullah' ) ).

    MODIFY ENTITIES OF /dmo/i_agencytp
            ENTITY /dmo/agency
            update
            FIELDS (  name )
            WITH updateVal.

        COMMIT ENTITIES.


  ENDMETHOD.
ENDCLASS.
