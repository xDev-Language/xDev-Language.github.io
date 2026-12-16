/*
 * $DOC$
 * $NAME$
 * StrZero()
 *
 * $ONELINER$
 * Convert a number to a string padded with zeros
 *
 * $SYNTAX$
 * StrZero( nNumber, [nLength], [nDecimals] ) --> cNumber
 *
 * $ARGUMENTS$
 * `nNumber`: the number to convert.
 * `nLength`: the length of the result, as in Str().
 * `nDecimals`: the number of decimal places, as in Str().
 *
 * $RETURNS$
 * The text of Str() with zeros in place of its leading spaces.
 *
 * $DESCRIPTION$
 * StrZero() makes the same text as Str() with the same arguments and puts
 * zeros where Str() puts leading spaces. A minus sign goes to the first
 * position, so StrZero( -5, 4 ) is "-005". Without `nLength` the text has
 * 10 characters, as in Str(): StrZero( 42 ) is "0000000042".
 *
 * StrZero() is used for numbers of fixed width, such as invoice numbers or
 * parts of a date.
 *
 * $NOTES$
 * When the number does not fit, the asterisks of Str() stay.
 *
 * `nNumber` that is missing or not a number, and `nLength` or `nDecimals`
 * that is not a number raise an argument error.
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
 * Str(), Val(), Transform()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'StrZero( 5, 4 )                 ', StrZero( 5, 4 ), "0005" )
   s_Check( 'StrZero( -5, 4 )                ', StrZero( -5, 4 ), "-005" )
   s_Check( 'StrZero( 42 )                   ', StrZero( 42 ), "0000000042" )
   s_Check( 'StrZero( 3.14159, 8, 2 )        ', StrZero( 3.14159, 8, 2 ), "00003.14" )
   s_Check( 'StrZero( -3.5, 6, 1 )           ', StrZero( -3.5, 6, 1 ), "-003.5" )
   s_Check( 'StrZero( 1234, 4 )              ', StrZero( 1234, 4 ), "1234" )
   s_Check( 'StrZero( 123456, 3 )            ', StrZero( 123456, 3 ), "***" )
   s_Check( 'StrZero( "1" ): expected error  ', s_Fails( {|| StrZero( "1" ) } ), .T. )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
