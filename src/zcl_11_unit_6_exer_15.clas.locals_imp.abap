*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_connection definition.

  public section.
    CLASS-METHODS class_constructor.
  protected section.
  private section.

*  structure declaration
  TYPES: BEGIN OF st_airport,
        airportid TYPE /dmo/airport_id,
        name      TYPE /dmo/airport_name,
        END OF st_airport.

   TYPES  tt_airport TYPE STANDARD TABLE OF st_airport
                     WITH NON-UNIQUE DEFAULT KEY.

  DATA airports TYPE tt_airport.

  CLASS-DATA airport TYPE TABLE of /dmo/airport_id.

endclass.

class lcl_connection implementation.

  method class_constructor.

  endmethod.



endclass.
