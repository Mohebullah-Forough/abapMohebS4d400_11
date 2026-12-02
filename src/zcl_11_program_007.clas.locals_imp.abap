*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

class lcl_student definition.

  public section.
  DATA name TYPE string.
  DATA last_name type string.
  DATA age TYPE i.
  DATA fee TYPE p DECIMALS 3.

  CLASS-DATA dept_name TYPE string.

  protected section.
  private section.

endclass.

class lcl_student implementation.

endclass.

