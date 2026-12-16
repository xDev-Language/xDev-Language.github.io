/*
 * $DOC$
 * $NAME$
 * PadLeft()
 *
 * $ONELINER$
 * Pad a character string on the left
 *
 * $SYNTAX$
 * PadLeft( cString, nLength, [xChar] ) --> cResult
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
 * PadLeft() puts characters in front of the string until it is long enough.
 * This aligns a text to the right or adds leading zeros.
 *
 * A string that is too long loses its first characters, the last ones stay.
 *
 * $NOTES$
 * PadL() pads in the same way, but of a string that is too long it keeps the
 * first characters.
 *
 * `cString` that is not a string or `nLength` that is not a number raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * PadLeft( "123456", 4 )      OK
 * PadLeft( "123456", 8 )      OK
 * PadLeft( "123456", 8, "." ) OK
 * PadLeft( "7", 3, 48 )       OK
 * PadLeft( "123456", -1 )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Center(), JustRight(), PadL(), PadRight()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'PadLeft( "123456", 4 )      ', PadLeft( "123456", 4 ), "3456" )
   Check( 'PadLeft( "123456", 8 )      ', PadLeft( "123456", 8 ), "  123456" )
   Check( 'PadLeft( "123456", 8, "." ) ', PadLeft( "123456", 8, "." ), "..123456" )
   Check( 'PadLeft( "7", 3, 48 )       ', PadLeft( "7", 3, 48 ), "007" )
   Check( 'PadLeft( "123456", -1 )     ', PadLeft( "123456", -1 ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
