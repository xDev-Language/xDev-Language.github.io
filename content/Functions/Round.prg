/*
 * $DOC$
 * $NAME$
 * Round()
 *
 * $ONELINER$
 * Round a number to a given number of decimal places
 *
 * $SYNTAX$
 * Round( nNumber, nDecimals ) --> nRounded
 *
 * $ARGUMENTS$
 * `nNumber`: the number to round.
 * `nDecimals`: the number of decimal places to keep. A negative value
 * rounds to tens, hundreds and so on: -2 rounds to hundreds.
 *
 * $RETURNS$
 * The rounded number, as a FLOAT64 value. A UINT64 value stays UINT64.
 *
 * $DESCRIPTION$
 * Round() rounds half away from zero: Round( 2.5, 0 ) is 3 and
 * Round( -2.5, 0 ) is -3. Round( 123.456, 2 ) is 123.46 and
 * Round( 1250, -2 ) is 1300.
 *
 * A decimal fraction such as 0.1 has no exact binary form. Round() adds a
 * tiny correction, so that a value like 1.005 written in the program is
 * rounded as the decimal number it stands for.
 *
 * Int() cuts off the decimals without rounding. Str() with decimals rounds
 * the same way as Round().
 *
 * $NOTES$
 * A number so large that it has no decimal places in FLOAT64 is returned
 * unchanged.
 *
 * Both arguments are required. An argument that is missing or not a
 * number raises an argument error.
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
 * Int(), Str(), Max(), Min()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Round( 123.456, 2 )               ', Round( 123.456, 2 ), 123.46 )
   s_Check( 'Round( 123.456, 0 )               ', Round( 123.456, 0 ), 123 )
   s_Check( 'Round( 2.5, 0 )                   ', Round( 2.5, 0 ), 3 )
   s_Check( 'Round( -2.5, 0 )                  ', Round( -2.5, 0 ), -3 )
   s_Check( 'Round( 1250, -2 )                 ', Round( 1250, -2 ), 1300 )
   s_Check( 'Round( 1249, -2 )                 ', Round( 1249, -2 ), 1200 )
   s_Check( 'Round( 1.005, 2 )                 ', Round( 1.005, 2 ), 1.01 )
   s_Check( 'Round( 0.1 + 0.2, 2 )             ', Round( 0.1 + 0.2, 2 ), 0.3 )
   s_Check( 'Round( 1.5 ): expected error      ', s_Fails( {|| Round( 1.5 ) } ), .T. )
   s_Check( 'Round( "1", 0 ): expected error   ', s_Fails( {|| Round( "1", 0 ) } ), .T. )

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
