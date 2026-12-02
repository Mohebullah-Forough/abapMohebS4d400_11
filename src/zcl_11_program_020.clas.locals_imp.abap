*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_calculation_of_circle definition create private.

  public section.
  CONSTANTS pi TYPE f VALUE '3.14'.
  DATA radius TYPE f.

  class-METHODS: circleAraa
                    IMPORTING
                        raduis TYPE f
                    RETURNING VALUE(area) TYPE f.

    class-METHODS: circleCircumference
                    IMPORTING
                        raduis TYPE f
                    RETURNING VALUE(circumference) TYPE f.

    class-METHODS: circleDiameter
                    IMPORTING
                           raduis TYPE f
                    RETURNING VALUE(diameter) TYPE f.

    class-METHODS: circleRadius
                    IMPORTING
                        diameter TYPE f
                    RETURNING VALUE(raduis) TYPE f.

  protected section.
  private section.

endclass.

class lcl_calculation_of_circle implementation.

  method circlearaa.
        area = pi * raduis ** 2.
  endmethod.

  method circlecircumference.
        circumference = 2 * pi * raduis.
  endmethod.

  method circlediameter.
        diameter = 2 * raduis.
  endmethod.

  method circleradius.
        raduis =  diameter / 2.
  endmethod.

endclass.
