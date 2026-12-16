/*
 * $DOC$
 * $NAME$
 * DefaultValue()
 *
 * $ONELINER$
 * Return a value, or a default when the value is NIL
 *
 * $SYNTAX$
 * DefaultValue( xValue, xDefault ) --> xResult
 *
 * $ARGUMENTS$
 * `xValue`: a value of any type, including NIL.
 *
 * `xDefault`: the value to return when `xValue` is NIL or missing.
 *
 * $RETURNS$
 * `xValue` when it is not NIL, otherwise `xDefault`.
 *
 * $DESCRIPTION$
 * DefaultValue() picks a value inside an expression, for example for an
 * optional parameter:
 *
 * nCopies := DefaultValue( nCopies, 1 )
 *
 * Only NIL is replaced. Any other value, also "", 0, .F., an empty date or
 * an empty array, is returned unchanged. The types of `xValue` and
 * `xDefault` are not compared, so DefaultValue( 1, "one" ) is 1.
 *
 * DefaultValue() does not change any variable. Pass the value itself, not
 * a reference. Default( @xVariable, xDefault ) is the function that assigns
 * the default to a variable.
 *
 * Both arguments are evaluated before the call. A function call written as
 * `xDefault` runs even when `xValue` is not NIL.
 *
 * $NOTES$
 * DefaultValue() raises no errors. Arguments after the second are ignored.
 * DefaultValue() without arguments and DefaultValue( NIL ) give NIL.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Default(), Empty(), ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nCopies
   LOCAL cTitle := "Sales"

   s_Check( 'NIL gives the default', DefaultValue( nCopies, 1 ), 1 )
   s_Check( 'Variable unchanged', nCopies, NIL )
   s_Check( 'A value stays', DefaultValue( cTitle, "Report" ), "Sales" )
   s_Check( 'Empty string stays', DefaultValue( "", "none" ), "" )
   s_Check( 'Zero stays', DefaultValue( 0, 1 ), 0 )
   s_Check( 'False stays', DefaultValue( .F., .T. ), .F. )
   s_Check( 'Empty date stays', DefaultValue( SToD( "" ), Date() ), SToD( "" ) )
   s_Check( 'Types not compared', DefaultValue( 1, "one" ), 1 )
   s_Check( 'NIL default', DefaultValue( NIL, NIL ), NIL )
   s_Check( 'One argument', DefaultValue( NIL ), NIL )
   s_Check( 'No arguments', DefaultValue(), NIL )
   s_Check( 'Extra argument ignored', DefaultValue( NIL, 2, 3 ), 2 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
