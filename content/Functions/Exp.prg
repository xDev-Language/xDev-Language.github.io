/*
 * $DOC$
 * $NAME$
 * Exp()
 *
 * $ONELINER$
 * Return e raised to a power
 *
 * $SYNTAX$
 * Exp( nExponent ) --> nValue
 *
 * $ARGUMENTS$
 * `nExponent`: the power of e.
 *
 * $RETURNS$
 * e raised to `nExponent`, as a FLOAT64 value.
 *
 * $DESCRIPTION$
 * Exp() is the exponential function. e, the base of natural logarithms,
 * is about 2.718281828. Exp( 0 ) is 1 and Exp( 1 ) is e. Log() does the
 * reverse.
 *
 * Exp() is used for growth and decay, such as continuous interest:
 * nCapital * Exp( nRate * nYears ).
 *
 * $NOTES$
 * A result too large for FLOAT64, from about Exp( 710 ) up, raises no
 * error. It is then not a valid number (infinity).
 *
 * `nExponent` that is missing or not a number raises an argument error.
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
 * Sqrt(), Round()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Exp( 0 )                          ', Exp( 0 ), 1 )
   s_Check( 'Round( Exp( 1 ), 6 )              ', Round( Exp( 1 ), 6 ), 2.718282 )
   s_Check( 'Round( Exp( 2 ), 4 )              ', Round( Exp( 2 ), 4 ), 7.3891 )
   s_Check( 'Round( Exp( -1 ), 4 )             ', Round( Exp( -1 ), 4 ), 0.3679 )
   s_Check( 'Round( 1000 * Exp( 0.05 * 2 ), 2 )', Round( 1000 * Exp( 0.05 * 2 ), 2 ), 1105.17 )
   s_Check( 'Exp( "1" ): expected error        ', s_Fails( {|| Exp( "1" ) } ), .T. )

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
