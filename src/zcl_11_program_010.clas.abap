CLASS zcl_11_program_010 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_010 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  explict declaration of varaibles
    DATA: my_var1 TYPE string,
         my_var2 TYPE i,
         my_var3 TYPE i,
         my_var4 TYPE i.

*   assinging values to the varaibles
    my_var1 = `Mohebullah`.
    my_var2 = 12.
    my_var3 = my_var2.
    my_var4 = my_var2 + my_var3.
    out->write( '-------------------------------------' ).
    out->write( '    printing explicit variable' ).
    out->write( '------------------------------------' ).
    out->write( my_var1 && |  | && my_var2 && |  | && my_var3 && |  | && my_var4    ).


*    in-line declaration of variables
    DATA(my_var5) = 'Forough'.
    DATA(my_var6) = 45.
    DATA(my_var7) = my_var6.
    DATA(my_var8) = my_var6 + my_var7.

*    printing the in-line declaration varaibles
    out->write( '-------------------------------------' ).
    out->write( '    printing inline variable' ).
    out->write( '------------------------------------' ).
    out->write( my_var5 && |  | && my_var6 && |  | && my_var7 && |  | && my_var8    ).



  ENDMETHOD.
ENDCLASS.
