CLASS zcl_11_program_002 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_002 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  " VARAIBLE DECLARATION IN SAP ABAL
  DATA first_name type c length 20.
  DATA last_name type string.
  DATA age type i.

  " ASSINGING VALUES TO THE VARIBALES
  first_name = ' Mohebullah '.
  last_name = ' Forough '.
  age =  35.

  out->write( 'Name: ' && first_name && last_name && '  ' && age && ' Years old' ).


  ENDMETHOD.
ENDCLASS.
