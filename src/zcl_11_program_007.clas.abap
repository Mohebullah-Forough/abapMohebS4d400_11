CLASS zcl_11_program_007 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_11_PROGRAM_007 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*   reference of lcl_student class
   DATA student TYPE REF TO lcl_student.

*   internal table
    DATA students_list TYPE TABLE OF REF TO lcl_student.
    student = NEW #(  ).


*    assinging student values and appending to internal table (students_list)
    student->name = 'Mohebullah'.
    student->last_name = 'Forough'.
    student->age = 35.
    student->fee = 1500.
    lcl_student=>dept_name = 'Enterprise Application Development'.
    APPEND student to students_list.

    student = NEW #(  ).
    student->name = 'Michel'.
    student->last_name = 'Alex'.
    student->age = 34.
    student->fee = 1400.
    lcl_student=>dept_name = 'Mobile Application Development'.
    APPEND student to students_list.


    student = NEW #(  ).
    student->name = 'Niyaat'.
    student->last_name = 'Nikolow'.
    student->age = 37.
    student->fee = 1000.
    lcl_student=>dept_name = 'Database Development'.
    APPEND student to students_list.

*    showing list of students using write function
    out->write( students_list ).
    out->write( |========================================| ).

*    showing list of students using loop
*    loop at students_list into student.
*        out->write( | { student }| ).
*    ENDLOOP.



  ENDMETHOD.
ENDCLASS.
