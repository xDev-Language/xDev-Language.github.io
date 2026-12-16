/*
 * $DOC$
 * $NAME$
 * AscPos()
 *
 * $ONELINER$
 * Return the Unicode code of the character at a position
 *
 * $SYNTAX$
 * AscPos( cString, [nPos] ) --> nCode
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * `nPos`: the character position, counted from 1. Omitted or NIL means the
 * last character. The fractional part is discarded towards zero.
 *
 * $RETURNS$
 * The Unicode code of the character at `nPos`. 0 when `nPos` is below 1 or
 * after the last character, and for an empty string.
 *
 * $DESCRIPTION$
 * AscPos() works on characters, not on bytes. Positions count UTF-8
 * characters, so in `"żółć"` position 2 is `"ó"`, code 243, although
 * `"ż"` has 2 bytes.
 *
 * Each Unicode code counts as one character. A combining mark, such as
 * the accent in `"e" + Chr( 769 )`, is a character of its own.
 *
 * A byte that is not correct UTF-8 counts as one character and gives 65533,
 * as in Asc(). The next byte is the next character.
 *
 * `AscPos( cString, 1 )` gives the same as `Asc( cString )`.
 *
 * $NOTES$
 * A result of 0 can mean Chr( 0 ) at that position or a position outside
 * the string.
 *
 * To read a byte at a byte position use BAsc() with BSubStr().
 *
 * A `cString` that is missing or not a string, or an `nPos` that is not
 * numeric or NIL, raises argument error 1102.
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
 * Asc(), BAsc(), Chars(), Chr(), SubStr(), ValPos()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Last character', AscPos( "ABC" ), 67 )
   s_Check( 'NIL position', AscPos( "ABC", NIL ), 67 )
   s_Check( 'First character', AscPos( "ABC", 1 ), 65 )
   s_Check( 'Same as Asc()', AscPos( "żółć", 1 ), Asc( "żółć" ) )
   s_Check( 'UTF-8 character', AscPos( "żółć", 2 ), 243 )
   s_Check( 'UTF-8 last character', AscPos( "żółć" ), 263 )
   s_Check( 'Four-byte character', AscPos( "a" + Chr( 128512 ), 2 ), 128512 )
   s_Check( 'Combining mark', AscPos( "e" + Chr( 769 ), 2 ), 769 )
   s_Check( 'Fractional position', AscPos( "ABC", 2.9 ), 66 )
   s_Check( 'Broken byte', AscPos( "A" + BChr( 255 ) + "B", 2 ), 65533 )
   s_Check( 'After a broken byte', AscPos( "A" + BChr( 255 ) + "B", 3 ), 66 )
   s_Check( 'Zero byte', AscPos( "A" + Chr( 0 ), 2 ), 0 )
   s_Check( 'Position 0', AscPos( "ABC", 0 ), 0 )
   s_Check( 'Negative position', AscPos( "ABC", -1 ), 0 )
   s_Check( 'After the end', AscPos( "ABC", 4 ), 0 )
   s_Check( 'Empty string', AscPos( "" ), 0 )

   s_Check( 'Expected argument error: non-string', s_ErrorCode( {|| AscPos( 1 ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| AscPos() } ), 1102 )
   s_Check( 'Expected argument error: non-numeric position', s_ErrorCode( {|| AscPos( "ABC", "1" ) } ), 1102 )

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
