/*
 * $DOC$
 * $NAME$
 * BPeek()
 *
 * $ONELINER$
 * Return the value of the byte at a position of a string
 *
 * $SYNTAX$
 * BPeek( cString, nPos ) --> nByte
 *
 * $ARGUMENTS$
 * `cString`: any string, also binary data with Chr( 0 ).
 * `nPos`: the byte position, counted from 1. Its fractional part is
 * dropped.
 *
 * $RETURNS$
 * The value of the byte, from 0 to 255. 0 when `nPos` is outside the string.
 *
 * $DESCRIPTION$
 * BPeek() reads one byte of `cString`. The position counts bytes, not
 * characters. A UTF-8 character above Chr( 127 ) takes two to four bytes,
 * and BPeek() returns each of them on its own.
 *
 * A position below 1, after the last byte, or in an empty string gives 0.
 * So 0 is either a zero byte in the string or a position outside it. BLen()
 * tells which one.
 *
 * The string does not change.
 *
 * $NOTES$
 * BPeek( cString, nPos ) gives the same value as BAsc( BSubStr( cString,
 * nPos, 1 ) ) inside the string.
 *
 * `cString` that is not a string, and `nPos` that is missing or not a number
 * raise error 1102.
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
 * BPoke(), BAsc(), BChr(), BLen(), BSubStr(), StrPeek()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // Bytes inside the string
   s_Check( 'First byte', BPeek( "ABC", 1 ), 65 )
   s_Check( 'Last byte', BPeek( "ABC", 3 ), 67 )
   s_Check( 'Fractional position', BPeek( "ABC", 1.9 ), 65 )
   s_Check( 'Zero byte', BPeek( "A" + Chr( 0 ) + "B", 2 ), 0 )
   s_Check( 'Byte 255', BPeek( BChr( 255 ), 1 ), 255 )

   // A UTF-8 character has more than one byte
   s_Check( 'First byte of a UTF-8 character', BPeek( "ą", 1 ), 196 )
   s_Check( 'Second byte of a UTF-8 character', BPeek( "ą", 2 ), 133 )
   s_Check( 'Byte after a UTF-8 character', BPeek( "ąb", 3 ), 98 )

   // Positions outside the string
   s_Check( 'Empty string', BPeek( "", 1 ), 0 )
   s_Check( 'Position 0', BPeek( "ABC", 0 ), 0 )
   s_Check( 'Position 0.5', BPeek( "ABC", 0.5 ), 0 )
   s_Check( 'Negative position', BPeek( "ABC", -1 ), 0 )
   s_Check( 'After the end', BPeek( "ABC", 4 ), 0 )
   s_Check( 'Huge position', BPeek( "ABC", 1e30 ), 0 )

   // Wrong arguments
   s_Check( 'Expected error: string is a number', s_ErrorCode( {|| BPeek( 1, 1 ) } ), 1102 )
   s_Check( 'Expected error: position is a string', s_ErrorCode( {|| BPeek( "ABC", "1" ) } ), 1102 )
   s_Check( 'Expected error: missing position', s_ErrorCode( {|| BPeek( "ABC" ) } ), 1102 )
   s_Check( 'Expected error: no arguments', s_ErrorCode( {|| BPeek() } ), 1102 )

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
