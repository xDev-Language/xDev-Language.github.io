/*
 * $DOC$
 * $NAME$
 * Log()
 *
 * $ONELINER$
 * Return the natural logarithm of a number
 *
 * $SYNTAX$
 * Log( nNumber ) --> nLogarithm
 *
 * $ARGUMENTS$
 * `nNumber`: a number larger than 0.
 *
 * $RETURNS$
 * The natural logarithm of `nNumber`, as a FLOAT64 value.
 *
 * $DESCRIPTION$
 * Log() returns the power to which e, about 2.718281828, must be raised
 * to give `nNumber`. Log( 1 ) is 0 and Log( Exp( x ) ) is x. Exp() does
 * the reverse.
 *
 * The logarithm of another base b is Log( nNumber ) / Log( b ). Log10()
 * gives the base 10 directly.
 *
 * $NOTES$
 * 0 and a negative number raise no error, unlike Log10(). Log( 0 ) is
 * minus infinity and the logarithm of a negative number is not a valid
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
 * Log10(), Exp(), Sqrt()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Log( 1 )                          ', Log( 1 ), 0 )
   s_Check( 'Round( Log( 10 ), 6 )             ', Round( Log( 10 ), 6 ), 2.302585 )
   s_Check( 'Round( Log( Exp( 3 ) ), 10 )      ', Round( Log( Exp( 3 ) ), 10 ), 3 )
   s_Check( 'Round( Log( 8 ) / Log( 2 ), 10 )  ', Round( Log( 8 ) / Log( 2 ), 10 ), 3 )
   s_Check( 'Round( Log( 0.5 ), 6 )            ', Round( Log( 0.5 ), 6 ), -0.693147 )
   s_Check( 'Log( "1" ): expected error        ', s_Fails( {|| Log( "1" ) } ), .T. )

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
