CLASS zcl_11_program_014 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_014 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  " declaring local variable of first name, last name and age
  Data fistName type string.
  Data lastName type string.
  Data age type i.

  " Assigning values to the variables
  fistName = 'Mohebullah'.
  lastName = 'Forough'.
  age = 35.

  " printing the values of the variables
  out->write( 'Name: ' && fistName ).
  out->write( 'Last: ' && lastName ).
  out->write( 'Age: ' && age ).
  " ============================================
  " using complete write function
  out->write( 'Printing the values using the complete form of write method..' ).
  out->write(
    EXPORTING
      data   = 'Name: ' && | | && fistName && | | && 'Last Name: ' && lastName && | | && 'Age: ' && age
*      name   =
*    RECEIVING
*      output =
  ).



  ENDMETHOD.
ENDCLASS.
