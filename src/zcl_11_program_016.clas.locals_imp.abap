*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_travel definition.

  public section.

  DATA connectionId type /dmo/connection_id.
  DATA carrier_id TYPE /dmo/carrier_id.
  DATA srcName TYPE string VALUE 'Frankfort'.
  DATA destName TYPE string.

  CLASS-DATA conn_counter TYPE i.
  class-DATA passengerName TYPE string.

  protected section.
  private section.

endclass.

class lcl_travel implementation.

endclass.
