/*
 * $DOC$
 * $NAME$
 * Descend()
 *
 * $ONELINER$
 * Create a value that sorts in the reverse order
 *
 * $SYNTAX$
 * Descend( xValue ) --> xInverted
 *
 * $ARGUMENTS$
 * `xValue`: a string or a number.
 *
 * $RETURNS$
 * For a string, a string of the same number of bytes with every byte
 * inverted. For a number, the number with the opposite sign.
 *
 * $DESCRIPTION$
 * For a string Descend() works on bytes, not on characters. Every byte `n`
 * becomes `255 - n`, so `"A"` (65) becomes `BChr( 190 )` and Chr( 0 )
 * becomes `BChr( 255 )`. An empty string stays empty.
 *
 * The byte order of UTF-8 text follows the order of the Unicode codes, so
 * after Descend() the operators `<` and `>` see two strings in the reverse
 * order. A string that is the start of another one stays before it, so
 * strings of the same length give the clean reverse order.
 *
 * The result is not readable text and is mostly not valid UTF-8. Descend()
 * of the result gives the original string back.
 *
 * For a number Descend() returns `-xValue`. Integers stay integers and
 * numbers with decimals keep them.
 *
 * A date or a logical value is not accepted. To sort dates in the reverse
 * order use `Descend( DToS( dDate ) )`, a string that sorts the later date
 * first. An empty date gives spaces and comes after all other dates.
 *
 * $NOTES$
 * **Descend() in an index**
 *
 * A numeric key keeps the exact reverse order, for example
 * `INDEX ON Descend( nAmount ) TO ...`.
 *
 * A character key is different. The DBF indexes of xDev compare character
 * keys by a character collation, not byte by byte. They read the inverted
 * bytes as UTF-8 characters, and the weights of these characters do not
 * always follow the byte order:
 *
 * - a key made only of the characters from the space to `?` (codes 32 to
 *   63: the space, the digits and signs such as `.`, `-`, `+`, `/` and
 *   `:`) keeps the exact reverse order. This covers
 *   `INDEX ON Descend( DToS( dDate ) ) TO ...` and
 *   `INDEX ON Descend( Str( nAmount ) ) TO ...`.
 * - a key with letters or other characters does not. The inverted bytes of
 *   the capital letters E, J, R and U get weights out of order, and a digit
 *   or a space before a letter is joined with it into one character. So
 *   `INDEX ON Descend( cName ) TO ...` gives no usable order.
 *
 * For a character key with letters use the DESCENDING clause of INDEX ON
 * or SET DESCENDING ON instead of Descend(). The comparison with `<` and
 * `>` and ASort() are not affected: they compare the bytes.
 *
 * A missing argument, or one that is not a string or a number, raises
 * argument error 1102. This includes dates, logical values, NIL and arrays.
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
 * ASort(), BChr(), DToS(), Str(), OrdDescend()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'ASCII letter', Descend( "A" ), BChr( 190 ) )
   s_Check( 'Zero byte', Descend( Chr( 0 ) ), BChr( 255 ) )
   s_Check( 'Empty string', Descend( "" ), "" )
   s_Check( 'Same number of bytes', BLen( Descend( "żółć" ) ), BLen( "żółć" ) )
   s_Check( 'Back to the original', Descend( Descend( "żółć" ) ), "żółć" )
   s_Check( 'Reverse order', Descend( "B" ) < Descend( "A" ), .T. )
   s_Check( 'Reverse order of UTF-8', Descend( "ż" ) < Descend( "z" ), .T. )
   s_Check( 'Reverse order of dates', Descend( DToS( Date() + 1 ) ) < Descend( DToS( Date() ) ), .T. )
   s_Check( 'Integer', Descend( 5 ), -5 )
   s_Check( 'Negative number', Descend( -2.5 ), 2.5 )
   s_Check( 'Zero', Descend( 0 ), 0 )
   s_Check( 'Reverse order of numbers', Descend( 10 ) < Descend( 2 ), .T. )

   s_Check( 'Expected argument error: date', s_ErrorCode( {|| Descend( Date() ) } ), 1102 )
   s_Check( 'Expected argument error: logical', s_ErrorCode( {|| Descend( .T. ) } ), 1102 )
   s_Check( 'Expected argument error: NIL', s_ErrorCode( {|| Descend( NIL ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Descend() } ), 1102 )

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
