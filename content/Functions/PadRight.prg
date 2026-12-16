/*
 * $DOC$
 * $NAME$
 * PadRight()
 *
 * $ONELINER$
 * Pad a character string on the right
 *
 * $SYNTAX$
 * PadRight( cString, nLength, [xChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to pad.
 *
 * `nLength`: the length of the result, in characters.
 *
 * `xChar`: the character to pad with, as a string or a code. The default is a
 * space.
 *
 * $RETURNS$
 * A string of exactly `nLength` characters. An empty string when `nLength` is
 * 0 or less.
 *
 * $DESCRIPTION$
 * PadRight() adds characters behind the string until it is long enough. This
 * gives columns of the same width.
 *
 * A string that is too long loses its last characters, the first ones stay.
 *
 * $NOTES$
 * PadR() does the same, but it takes the pad character only as a string.
 *
 * `cString` that is not a string or `nLength` that is not a number raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PadRight( "123456", 4 )      OK
 * PadRight( "123456", 8 )      OK
 * PadRight( "123456", 8, "." ) OK
 * PadRight( "123456", -1 )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Center(), JustLeft(), PadLeft(), PadR()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'PadRight( "123456", 4 )      ', PadRight( "123456", 4 ), "1234" )
   Check( 'PadRight( "123456", 8 )      ', PadRight( "123456", 8 ), "123456  " )
   Check( 'PadRight( "123456", 8, "." ) ', PadRight( "123456", 8, "." ), "123456.." )
   Check( 'PadRight( "123456", -1 )     ', PadRight( "123456", -1 ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
