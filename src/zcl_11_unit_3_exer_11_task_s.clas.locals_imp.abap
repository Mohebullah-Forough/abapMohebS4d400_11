*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_connection definition.

  public section.
   METHODS: constructor
                IMPORTING
                    carrier_id TYPE /dmo/carrier_id
                    connection_id TYPE /dmo/connection_id.

    METHODS: get_attribute RETURNING VALUE(con_result) TYPE string_table.

    METHODS: get_number_of_booking
                    RETURNING VALUE(bookings) TYPE i.


  protected section.


  private section.
    DATA carrier_id TYPE /dmo/carrier_id.
    DATA connection_id TYPE  /dmo/connection_id.

    CLASS-DATA number_of_booking TYPE i.
    class-DATA list TYPE i.

endclass.

class lcl_connection implementation.

  method constructor.
        me->carrier_id = carrier_id.
        me->connection_id = connection_id.
        number_of_booking = number_of_booking + 1.
  endmethod.

  method get_attribute.
         list = list + 1.
        APPEND | { list }-   { carrier_id }   { connection_id }  | to con_result.

  endmethod.



  method get_number_of_booking.
        bookings = number_of_booking.
  endmethod.

endclass.

