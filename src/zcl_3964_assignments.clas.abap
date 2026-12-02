CLASS zcl_3964_assignments DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_3964_assignments IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

**********************************************************************
* Successful Assignments

DATA var_string TYPE string.
DATA var_int TYPE i.
DATA var_date TYPE d.
DATA var_pack type p length 3 decimals 2.

var_string = `12345`.
var_int = var_string.

out->write( 'Conversion successful' ).

var_string = `20230101`.
var_date = var_string.

out->write( |String value: { var_string }| ).
out->write( |Date Value: { var_date date = user }| ).
out->write( '-------------------------------------' ).
**********************************************************************
* Truncation and Rounding

DATA long_char TYPE c LENGTH 10.
DATA short_char TYPE c LENGTH 5.

DATA result TYPE p LENGTH 3 DECIMALS 2.

long_char = 'ABCDEFGHIJ'.
short_char = long_char.

out->write( 'Truncation' ).
out->write( long_char ).
out->write( short_char ).

out->write( '-------------------------------------' ).
**********************************************************************

result = 1 / 8.
out->write( 'Rounding' ).
out->write( |1 / 8 is rounded to { result NUMBER = USER }| ).

out->write( '-------------------------------------' ).
**********************************************************************

* Unexpected Results of Assignments

DATA var_date2 TYPE d.
DATA var_int2 TYPE i.
DATA var_string2 TYPE string.
DATA var_n TYPE n LENGTH 4.

var_date2 = cl_abap_context_info=>get_system_date( ).
var_int2 = var_date2.

out->write( 'Unexpected Results of Assignments' ).
out->write( |Date as date| ).
out->write( var_date2 ).
out->write( |Date assigned to integer| ).
out->write( var_int2 ).

var_string2 = `R2D2`.
var_n = var_string2.

out->write( |String| ).
out->write( var_string2 ).
out->write( |String assigned to type N| ).
out->write( var_n ).
out->write( '-------------------------------------' ).

**********************************************************************
* Conversions of Forced Type

   out->write( 'Conversions of Forced Type' ).

   out->write( 'result1 has type C.and is displayed unformatted in the console' ).

   DATA(result1) = '20230101'.
   out->write( result1 ).

   out->write( 'result2 is forced to have type D and is displayed with date formatting in the console' ).

   DATA(result2) = CONV d( '20230101' ).
   out->write( result2 ).

* The method do_something( ) has an importing parameter of type string.
* Attempting to pass var results in a syntax error
* The CONV #( ) expression converts var into the expected type
* Note that CONV #( ) can lead to conversion exceptions

* lcl_class=>do_something( var ).
out->write( '-------------------------------------' ).




  ENDMETHOD.
ENDCLASS.
