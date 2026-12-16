/*
 * $DOC$
 * $NAME$
 * IsPrint()
 *
 * $ONELINER$
 * Check if the first character of a string is a printable 7-bit ASCII character
 *
 * $SYNTAX$
 * IsPrint( cString ) --> lIs7BitPrintableChar
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the first character is a printable ASCII character, `.F.` when
 * it is not.
 *
 * $DESCRIPTION$
 * These are the space, the letters, the digits and the signs, the codes 32
 * to 126. Control characters such as the tab give `.F.`.
 *
 * $NOTES$
 * Polish letters give `.F.`, because they are not ASCII characters.
 *
 * Only the first character counts. An empty string gives `.F.`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * IsPrint( " " )      OK
 * IsPrint( "A" )      OK
 * IsPrint( Chr( 7 ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsAscii(), IsCntrl(), IsGraph()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'IsPrint( " " )      ', IsPrint( " " ), .T. )
   Check( 'IsPrint( "A" )      ', IsPrint( "A" ), .T. )
   Check( 'IsPrint( Chr( 7 ) ) ', IsPrint( Chr( 7 ) ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
