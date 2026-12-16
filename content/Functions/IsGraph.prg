/*
 * $DOC$
 * $NAME$
 * IsGraph()
 *
 * $ONELINER$
 * Check if the first character of a string is a 7-bit graphical ASCII character
 *
 * $SYNTAX$
 * IsGraph( cString ) --> lIs7BitGraphicalChar
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the first character is an ASCII letter, digit or sign, `.F.`
 * when it is not.
 *
 * $DESCRIPTION$
 * These are the characters from `"!"` to `"~"`, the codes 33 to 126. They
 * leave a mark on the screen. A space does not, and this is the only
 * difference from IsPrint().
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
 * IsGraph( "!" )      OK
 * IsGraph( "~" )      OK
 * IsGraph( " " )      OK
 * IsGraph( Chr( 9 ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsAscii(), IsPrint(), IsPunct()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'IsGraph( "!" )      ', IsGraph( "!" ), .T. )
   Check( 'IsGraph( "~" )      ', IsGraph( "~" ), .T. )
   Check( 'IsGraph( " " )      ', IsGraph( " " ), .F. )
   Check( 'IsGraph( Chr( 9 ) ) ', IsGraph( Chr( 9 ) ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
