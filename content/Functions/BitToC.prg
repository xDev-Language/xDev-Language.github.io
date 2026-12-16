/*
 * $DOC$
 * $NAME$
 * BitToC()
 *
 * $ONELINER$
 * Show the set bits of an integer as letters of a bit pattern
 *
 * $SYNTAX$
 * BitToC( nInteger, cBitPattern, [lSpaces] ) --> cResult
 *
 * $ARGUMENTS$
 * `nInteger`: the number whose bits are shown.
 *
 * `cBitPattern`: one byte for each bit, at most 64. The last byte stands for
 * bit 0, the lowest one, the byte before it for bit 1, and so on.
 *
 * `lSpaces`: .T. puts a space in place of each bit that is 0. The default
 * .F. leaves these positions out.
 *
 * $RETURNS$
 * A string with the bytes of `cBitPattern` whose bits are 1, in the order of
 * the pattern. With `lSpaces` set to .T. the result has the length of the
 * pattern.
 *
 * $DESCRIPTION$
 * BitToC() turns a number of yes or no settings into readable letters. With
 * the pattern "ADVSHR" the letter R stands for 1, H for 2, S for 4, V for 8,
 * D for 16 and A for 32. BitToC( 33, "ADVSHR" ) gives "AR", and
 * BitToC( 33, "ADVSHR", .T. ) gives "A    R".
 *
 * Only as many low bits as the pattern has bytes are looked at. Higher bits
 * of the number are ignored. BitToC( 9, "AB" ) shows only the bits 1 and 0
 * of 9 and gives "B". An empty pattern gives an empty string.
 *
 * The number is taken as a signed 64-bit integer, so a negative number has
 * all its high bits set: BitToC( -1, "ABCD" ) gives "ABCD". The decimals of
 * the number are cut off toward zero, with no error.
 *
 * CToBit() is the reverse.
 *
 * $NOTES$
 * The pattern is read byte by byte, not character by character. A UTF-8
 * character from code 128 up takes two to four bytes and so stands for as
 * many bits. Use letters below code 128 in the pattern.
 *
 * A missing argument, a first argument that is not a number in the signed
 * 64-bit range, a second argument that is not a string, a pattern longer
 * than 64 bytes, or a third argument that is neither NIL nor a logical value
 * raises argument error 1102.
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
 * CToBit(), BitIsSet(), BitSet(), BitAnd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // The last letter stands for bit 0
   s_Check( 'Bit 0', BitToC( 1, "ADVSHR" ), "R" )
   s_Check( 'Bit 5', BitToC( 32, "ADVSHR" ), "A" )
   s_Check( 'Two bits', BitToC( 33, "ADVSHR" ), "AR" )
   s_Check( 'All bits', BitToC( 63, "ADVSHR" ), "ADVSHR" )
   s_Check( 'No bit', BitToC( 0, "ADVSHR" ), "" )

   // .T. keeps the positions of the bits that are 0
   s_Check( 'Spaces for bits that are 0', BitToC( 33, "ADVSHR", .T. ), "A    R" )
   s_Check( 'No bit with spaces', BitToC( 0, "ADVSHR", .T. ), "      " )
   s_Check( '.F. leaves them out', BitToC( 33, "ADVSHR", .F. ), "AR" )
   s_Check( 'NIL leaves them out', BitToC( 33, "ADVSHR", NIL ), "AR" )

   // Bits above the length of the pattern are ignored
   s_Check( 'High bits ignored', BitToC( 9, "AB" ), "B" )
   s_Check( 'Empty pattern', BitToC( 255, "" ), "" )
   s_Check( 'Negative number', BitToC( -1, "ABCD" ), "ABCD" )
   s_Check( 'Decimals cut off', BitToC( 5.9, "ABC" ), "AC" )

   s_Check( 'Reverse of CToBit()', BitToC( CToBit( "RA", "ADVSHR" ), "ADVSHR" ), "AR" )
   s_Check( '64 bytes allowed', BitToC( 1, Replicate( "A", 63 ) + "B" ), "B" )

   s_Check( 'Expected argument error: pattern of 65 bytes', s_ErrorCode( {|| BitToC( 1, Replicate( "A", 65 ) ) } ), 1102 )
   s_Check( 'Expected argument error: too large', s_ErrorCode( {|| BitToC( 1e30, "AB" ) } ), 1102 )
   s_Check( 'Expected argument error: string number', s_ErrorCode( {|| BitToC( "1", "AB" ) } ), 1102 )
   s_Check( 'Expected argument error: number pattern', s_ErrorCode( {|| BitToC( 1, 2 ) } ), 1102 )
   s_Check( 'Expected argument error: number for lSpaces', s_ErrorCode( {|| BitToC( 1, "AB", 1 ) } ), 1102 )
   s_Check( 'Expected argument error: missing pattern', s_ErrorCode( {|| BitToC( 1 ) } ), 1102 )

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
