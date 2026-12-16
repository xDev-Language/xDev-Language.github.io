/*
 * $DOC$
 * $NAME$
 * Int()
 *
 * $ONELINER$
 * Return the integer part of a number
 *
 * $SYNTAX$
 * Int( nNumber ) --> nInteger
 *
 * $ARGUMENTS$
 * `nNumber`: the number to convert.
 *
 * $RETURNS$
 * The integer part of `nNumber`, as an INT64 value when it fits.
 *
 * $DESCRIPTION$
 * Int() cuts off the decimals towards zero, without rounding:
 * Int( 3.7 ) is 3 and Int( -3.7 ) is -3. An integer is returned unchanged.
 *
 * The result is an integer of type INT64. A whole part outside the INT64
 * range, such as 1e20, stays a FLOAT64 number.
 *
 * Round( nNumber, 0 ) rounds to the nearest integer instead.
 *
 * $NOTES$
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
 * Round(), Max(), Min()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Int( 3.7 )                        ', Int( 3.7 ), 3 )
   s_Check( 'Int( -3.7 )                       ', Int( -3.7 ), -3 )
   s_Check( 'Int( 0.999 )                      ', Int( 0.999 ), 0 )
   s_Check( 'Int( 42 )                         ', Int( 42 ), 42 )
   s_Check( 'Int( 7 / 2 )                      ', Int( 7 / 2 ), 3 )
   s_Check( 'Int( 1e20 )                       ', Int( 1e20 ), 1e20 )
   s_Check( 'Round( 3.7, 0 )                   ', Round( 3.7, 0 ), 4 )
   s_Check( 'Int( "3" ): expected error        ', s_Fails( {|| Int( "3" ) } ), .T. )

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
