*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_flight definition.

  public section.
*    attributes list
    DATA pass_name TYPE string.
    DATA trl_class TYPE string.
    DATA conn_id TYPE /dmo/connection_id.

    CLASS-DATA bookedSeats TYPE i.

*    method to set the value to variables
    METHODS set_passenger
                IMPORTING
                    i_pass_name TYPE string
                    i_trl_class TYPE string
                    i_conn_id TYPE /dmo/connection_id.


*    method to get the value of variables
    METHODS get_passenger
        EXPORTING
            e_pass_name TYPE string
             e_trl_class TYPE string
            e_conn_id TYPE /dmo/connection_id.



  protected section.
  private section.

endclass.

class lcl_flight implementation.

*   set_passenger method implementation
  method set_passenger.
        me->pass_name = i_pass_name.
        me->trl_class = i_trl_class.
        me->conn_id = i_conn_id.
        bookedSeats = bookedSeats + 1.
  endmethod.

*    get_passenger method implementation
  method get_passenger.
        e_pass_name = me->pass_name.
        e_trl_class = me->trl_class.
        e_conn_id = me->conn_id.
  endmethod.

endclass.
