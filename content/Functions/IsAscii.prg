/*
 * $DOC$
 * $NAME$
 * IsAscii()
 *
 * $ONELINER$
 * Check if the first character of a string is a 7-bit ASCII character
 *
 * $SYNTAX$
 * IsAscii( cString ) --> lIs7BitChar
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the code of the first character is from 0 to 127, `.F.` when it
 * is greater.
 *
 * $DESCRIPTION$
 * An ASCII character takes one byte in UTF-8. Polish letters, drawing signs
 * and other characters take more and give `.F.`.
 *
 * $NOTES$
 * Only the first character counts. An empty string gives `.F.`.
 *
 * To check a whole string use `Len( cString ) == BLen( cString )`. It is
 * `.T.` when every character takes one byte.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * IsAscii( "xDev" )   OK
 * IsAscii( " xDev" )  OK
 * IsAscii( "Łódź" )   OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Asc(), IsPrint(), StrIsUTF8()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'IsAscii( "xDev" )   ', IsAscii( "xDev" ), .T. )
   Check( 'IsAscii( " xDev" )  ', IsAscii( " xDev" ), .T. )
   Check( 'IsAscii( "Łódź" )   ', IsAscii( "Łódź" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
