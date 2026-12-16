/*
 * $DOC$
 * $NAME$
 * Str()
 *
 * $ONELINER$
 * Convert a number to a string
 *
 * $SYNTAX$
 * Str( nNumber, [nLength], [nDecimals] ) --> cNumber
 *
 * $ARGUMENTS$
 * `nNumber`: the number to convert.
 * `nLength`: the length of the result. A negative value is 0.
 * `nDecimals`: the number of decimal places, at most 255. The default is 0
 * when `nLength` is given. A negative value is 0.
 *
 * $RETURNS$
 * The number as text, aligned to the right and padded with spaces.
 *
 * $DESCRIPTION$
 * Without `nLength`, Str() writes an integer in full and any other number
 * with up to 15 significant digits, without zeros at the end. The text is
 * aligned to the right in 10 columns. A longer number makes the text
 * longer. Str( 42 ) is "        42" and Str( 3.14 ) is "      3.14".
 *
 * With `nLength`, the number is rounded to `nDecimals` places and the text
 * has exactly `nLength` characters. When the integer part does not fit,
 * Str() uses the scientific form if it fits, such as "1.5e+30". Otherwise
 * and when only the decimals do not fit, the text is made of asterisks.
 *
 * LTrim( Str( n ) ) or AllTrim( Str( n ) ) gives the number without the
 * leading spaces.
 *
 * $NOTES$
 * The decimal point is always a dot.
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
 * StrZero(), Val(), Transform(), NToC(), LTrim(), AllTrim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Str( 42 )                    ', Str( 42 ), "        42" )
   s_Check( 'Str( -5 )                    ', Str( -5 ), "        -5" )
   s_Check( 'Str( 3.14 )                  ', Str( 3.14 ), "      3.14" )
   s_Check( 'Str( 0.1 + 0.2 )             ', Str( 0.1 + 0.2 ), "       0.3" )
   s_Check( 'Str( 12345678901 )           ', Str( 12345678901 ), "12345678901" )
   s_Check( 'Str( 42, 5 )                 ', Str( 42, 5 ), "   42" )
   s_Check( 'Str( 3.14159, 8, 2 )         ', Str( 3.14159, 8, 2 ), "    3.14" )
   s_Check( 'Str( 3.7, 4 )                ', Str( 3.7, 4 ), "   4" )
   s_Check( 'Str( 1.5e30, 10 )            ', Str( 1.5e30, 10 ), "   1.5e+30" )
   s_Check( 'Str( 123456, 3 )             ', Str( 123456, 3 ), "***" )
   s_Check( 'Str( 1.23, 3, 2 )            ', Str( 1.23, 3, 2 ), "***" )
   s_Check( 'AllTrim( Str( 42 ) )         ', AllTrim( Str( 42 ) ), "42" )
   s_Check( 'Str( "1" ): expected error   ', s_Fails( {|| Str( "1" ) } ), .T. )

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
