/*
 * $DOC$
 * $NAME$
 * IsAlNum()
 *
 * $ONELINER$
 * Check if the first character of a string is alpha-numeric
 *
 * $SYNTAX$
 * IsAlNum( cString ) --> lIsAlphaNumeric
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the first character is a letter or a digit, `.F.` when it is
 * not.
 *
 * $DESCRIPTION$
 * IsAlNum() is IsAlpha() and IsDigit() together. It checks whether a code or
 * a name begins correctly.
 *
 * $NOTES$
 * Polish letters are letters too.
 *
 * Only the first character counts. An empty string gives `.F.`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * IsAlNum( "ABC" )   OK
 * IsAlNum( "123" )   OK
 * IsAlNum( " xDev" ) OK
 * IsAlNum( ".Net" )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsAlpha(), IsDigit(), IsPunct()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'IsAlNum( "ABC" )   ', IsAlNum( "ABC" ), .T. )
   Check( 'IsAlNum( "123" )   ', IsAlNum( "123" ), .T. )
   Check( 'IsAlNum( " xDev" ) ', IsAlNum( " xDev" ), .F. )
   Check( 'IsAlNum( ".Net" )  ', IsAlNum( ".Net" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
