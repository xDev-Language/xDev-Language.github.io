/*
 * $DOC$
 * $NAME$
 * Mod()
 *
 * $ONELINER$
 * Return the remainder of a division, with the sign of the divisor
 *
 * $SYNTAX$
 * Mod( nDividend, nDivisor ) --> nRemainder
 *
 * $ARGUMENTS$
 * `nDividend`: the number to divide.
 * `nDivisor`: the number to divide by.
 *
 * $RETURNS$
 * The remainder of `nDividend` divided by `nDivisor`. It has the sign of
 * `nDivisor`, or it is 0.
 *
 * $DESCRIPTION$
 * Mod() works as the modulus of dBASE III PLUS: a non-zero remainder
 * always has the sign of the divisor. Mod( -7, 3 ) is 2 and Mod( 7, -3 )
 * is -2. With a positive divisor the result lies from 0 up to the divisor,
 * which suits cyclic counting, such as days of a week.
 *
 * Integers give an integer. Numbers with decimals are allowed:
 * Mod( 5.5, 2 ) is 1.5.
 *
 * $NOTES$
 * A divisor 0 raises error 1341. When the error block lets the program
 * continue, Mod() returns `nDividend`, and without an own error block
 * Mod( 5, 0 ) is 5.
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
 * Int(), Round(), Abs()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Mod( 7, 3 )                       ', Mod( 7, 3 ), 1 )
   s_Check( 'Mod( -7, 3 )                      ', Mod( -7, 3 ), 2 )
   s_Check( 'Mod( 7, -3 )                      ', Mod( 7, -3 ), -2 )
   s_Check( 'Mod( -7, -3 )                     ', Mod( -7, -3 ), -1 )
   s_Check( 'Mod( 6, 3 )                       ', Mod( 6, 3 ), 0 )
   s_Check( 'Mod( 5.5, 2 )                     ', Mod( 5.5, 2 ), 1.5 )
   s_Check( 'Mod( 5, 0 )                       ', Mod( 5, 0 ), 5 )
   s_Check( 'Mod( "7", 3 ): expected error     ', s_Fails( {|| Mod( "7", 3 ) } ), .T. )
   s_Check( 'Mod( 7 ): expected error          ', s_Fails( {|| Mod( 7 ) } ), .T. )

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
