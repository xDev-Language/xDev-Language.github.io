/*
 * $DOC$
 * $NAME$
 * AsciiSum()
 *
 * $ONELINER$
 * Return the sum of the byte values of a string
 *
 * $SYNTAX$
 * AsciiSum( cString ) --> nSum
 *
 * $ARGUMENTS$
 * `cString`: the string to add up.
 *
 * $RETURNS$
 * The sum of all bytes as an integer. 0 for an empty string.
 *
 * $DESCRIPTION$
 * AsciiSum() works on bytes, not on characters. Every byte counts with its
 * value from 0 to 255, including Chr( 0 ).
 *
 * For ASCII text the byte is the character code, so `AsciiSum( "ABC" )` is
 * 65 + 66 + 67. A letter outside ASCII has 2 to 4 bytes in UTF-8 and adds
 * the value of every byte, not its Unicode code. `"ż"` is the bytes 197 and
 * 188, so it adds 385, while `Asc( "ż" )` is 380.
 *
 * The order of the bytes does not change the sum, so `"AB"` and `"BA"` give
 * the same result.
 *
 * $NOTES$
 * A missing argument or one that is not a string raises argument error
 * 1102.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'Expected argument error'.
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
 * AddAscii(), Asc(), BAsc(), CheckSum()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'ASCII text', AsciiSum( "ABC" ), 198 )
   s_Check( 'Order does not matter', AsciiSum( "BA" ), AsciiSum( "AB" ) )
   s_Check( 'Empty string', AsciiSum( "" ), 0 )
   s_Check( 'Zero byte', AsciiSum( Chr( 0 ) ), 0 )
   s_Check( 'High bytes', AsciiSum( BChr( 255 ) + BChr( 1 ) ), 256 )
   s_Check( 'UTF-8 letter counts its bytes', AsciiSum( "ż" ), 385 )
   s_Check( 'Long string', AsciiSum( Replicate( BChr( 255 ), 1000 ) ), 255000 )

   s_Check( 'Expected argument error: non-string', s_ErrorCode( {|| AsciiSum( 1 ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| AsciiSum() } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
