/*
 * $DOC$
 * $NAME$
 * AddAscii()
 *
 * $ONELINER$
 * Add a number to one byte of a string, optionally with carry
 *
 * $SYNTAX$
 * AddAscii( cString, nValue, [nPos], [lCarry] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to change. Given with `@`, it also gets the result.
 *
 * `nValue`: the number to add. A negative number subtracts. The fractional
 * part is discarded towards zero.
 *
 * `nPos`: the byte position, counted from 1. Omitted or NIL means the last
 * byte. The fractional part is discarded towards zero.
 *
 * `lCarry`: `.T.` passes a carry or a borrow to the bytes on the left.
 * Omitted, NIL or `.F.` changes only the byte at `nPos`.
 *
 * $RETURNS$
 * A string with the same number of bytes as `cString`.
 *
 * $DESCRIPTION$
 * AddAscii() works on bytes, not on characters.
 *
 * Without `lCarry` only the byte at `nPos` changes. The new byte is the old
 * byte plus `nValue`, modulo 256. A result above 255 starts again from 0 and
 * a result below 0 starts again from 255. Adding 256 changes nothing.
 *
 * With `lCarry` set to `.T.` the bytes from 1 to `nPos` act as one number
 * in base 256, with the first byte as the most significant one. `nValue` is
 * added to this number. A carry or a borrow moves to the byte on the left.
 * A carry or a borrow beyond the first byte is lost. The bytes after `nPos`
 * never change.
 *
 * A position below 1 or after the last byte returns the string unchanged.
 * A position of 0 does not mean the last byte.
 *
 * $NOTES$
 * A letter outside ASCII has 2 to 4 bytes in UTF-8. AddAscii() changes only
 * one of them, so the result may be another character or broken UTF-8. For
 * a byte from 128 up use BChr(), because Chr() gives more than one byte
 * there.
 *
 * A `cString` that is not a string, a missing or non-numeric `nValue`, an
 * `nPos` that is not numeric or NIL, or an `lCarry` that is not logical or
 * NIL raises argument error 1102.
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
 * AsciiSum(), BAsc(), BChr(), CharAdd(), CharSub()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "AB"

   s_Check( 'Last byte', AddAscii( "ABC", 1 ), "ABD" )
   s_Check( 'First byte', AddAscii( "ABC", 1, 1 ), "BBC" )
   s_Check( 'Digit', AddAscii( "0", 1 ), "1" )
   s_Check( 'Subtract', AddAscii( "AB", -1 ), "AA" )
   s_Check( 'Wrap above 255', AddAscii( "A" + BChr( 255 ), 1 ), "A" + BChr( 0 ) )
   s_Check( 'Wrap below 0', AddAscii( "A" + BChr( 0 ), -1 ), "A" + BChr( 255 ) )
   s_Check( 'Add 257 without carry', AddAscii( "AA", 257, 2 ), "AB" )
   s_Check( 'Add 256 without carry', AddAscii( "AA", 256, 2 ), "AA" )
   s_Check( 'Carry', AddAscii( "A" + BChr( 255 ), 1, NIL, .T. ), "B" + BChr( 0 ) )
   s_Check( 'Borrow', AddAscii( "B" + BChr( 0 ), -1, 2, .T. ), "A" + BChr( 255 ) )
   s_Check( 'Add 257 with carry', AddAscii( "AA", 257, 2, .T. ), "BB" )
   s_Check( 'Carry lost at the start', AddAscii( BChr( 255 ), 1, 1, .T. ), BChr( 0 ) )
   s_Check( 'Bytes after nPos stay', AddAscii( "A" + BChr( 255 ) + "C", 1, 2, .T. ), "B" + BChr( 0 ) + "C" )
   s_Check( 'Position 0', AddAscii( "ABC", 1, 0 ), "ABC" )
   s_Check( 'Position after the end', AddAscii( "ABC", 1, 4 ), "ABC" )
   s_Check( 'Empty string', AddAscii( "", 1 ), "" )
   s_Check( 'Fractional value', AddAscii( "A", 1.9 ), "B" )
   s_Check( 'Last byte of a UTF-8 letter', AddAscii( "ż", 1 ), "Ž" )

   AddAscii( @cText, 1 )
   s_Check( 'By reference', cText, "AC" )

   s_Check( 'Expected argument error: non-string text', s_ErrorCode( {|| AddAscii( 1, 1 ) } ), 1102 )
   s_Check( 'Expected argument error: missing value', s_ErrorCode( {|| AddAscii( "A" ) } ), 1102 )
   s_Check( 'Expected argument error: non-numeric value', s_ErrorCode( {|| AddAscii( "A", "1" ) } ), 1102 )
   s_Check( 'Expected argument error: non-numeric position', s_ErrorCode( {|| AddAscii( "A", 1, "1" ) } ), 1102 )
   s_Check( 'Expected argument error: non-logical carry', s_ErrorCode( {|| AddAscii( "A", 1, 1, 1 ) } ), 1102 )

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
