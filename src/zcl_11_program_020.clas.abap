CLASS zcl_11_program_020 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_020 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

   DATA input_radius TYPE f VALUE '15'.
   DATA input_diameter TYPE f VALUE '30'.

   DATA area TYPE f.
   DATA circumference TYPE f.
   DATA diameter TYPE f.
   DATA radius TYPE f.

   area = lcl_calculation_of_circle=>circlearaa( raduis = input_radius ).
   circumference = lcl_calculation_of_circle=>circlecircumference( raduis =  input_radius ).
   diameter = lcl_calculation_of_circle=>circlediameter( raduis =  input_radius ).
   radius = lcl_calculation_of_circle=>circleradius( diameter = input_diameter ).

   out->write( |Calcuclation of Circle having Radius = { input_radius } | ).
   out->write( |Area : { area }| ).
   out->write( |Cirm : { circumference }| ).
   out->write( |Diam : { diameter }| ).
   out->write( |Radu : { radius }| ).











  ENDMETHOD.
ENDCLASS.
