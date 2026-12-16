/*
 * $DOC$
 * $NAME$
 * Sqrt()
 *
 * $ONELINER$
 * Return the square root of a number
 *
 * $SYNTAX$
 * Sqrt( nNumber ) --> nRoot
 *
 * $ARGUMENTS$
 * `nNumber`: a number, 0 or larger.
 *
 * $RETURNS$
 * The square root of `nNumber`, as a FLOAT64 value.
 *
 * $DESCRIPTION$
 * Sqrt() returns the non-negative number that multiplied by itself gives
 * `nNumber`. The result is a FLOAT64 value also for a perfect square:
 * Sqrt( 16 ) is 4.0. Use Round() to show it with fewer decimals.
 *
 * $NOTES$
 * A negative number raises no error. The result is then not a valid
 * number (NaN), so check the argument first.
 *
 * `nNumber` that is missing or not a number raises an argument error.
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
 * Exp(), Round(), Abs()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Sqrt( 16 )                        ', Sqrt( 16 ), 4 )
   s_Check( 'Sqrt( 0 )                         ', Sqrt( 0 ), 0 )
   s_Check( 'Sqrt( 0.25 )                      ', Sqrt( 0.25 ), 0.5 )
   s_Check( 'Round( Sqrt( 2 ), 6 )             ', Round( Sqrt( 2 ), 6 ), 1.414214 )
   s_Check( 'Sqrt( 3 ) * Sqrt( 3 )             ', Round( Sqrt( 3 ) * Sqrt( 3 ), 10 ), 3 )
   s_Check( 'Sqrt( "4" ): expected error       ', s_Fails( {|| Sqrt( "4" ) } ), .T. )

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
