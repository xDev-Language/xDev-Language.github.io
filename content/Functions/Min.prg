/*
 * $DOC$
 * $NAME$
 * Min()
 *
 * $ONELINER$
 * Return the smaller of two numbers or dates
 *
 * $SYNTAX$
 * Min( xValue1, xValue2 ) --> xSmaller
 *
 * $ARGUMENTS$
 * `xValue1`, `xValue2`: two numbers or two dates.
 *
 * $RETURNS$
 * The smaller of the two values. When they are equal, `xValue1`.
 *
 * $DESCRIPTION$
 * Min() compares two numbers or two dates and returns one of them
 * unchanged, with its own type: Min( 3, 2.5 ) is 2.5 and Min( 1, 2.5 ) is
 * the integer 1. Integers are compared exactly, also beyond the precision
 * of a floating point number. For dates the earlier date is the smaller
 * one.
 *
 * Min() is often used to set an upper limit, as in Min( nValue, 100 ).
 *
 * $NOTES$
 * A missing argument, a value of another type, or a number with a date
 * raises an argument error.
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
 * Max(), Round(), Int()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Min( 3, 7 )                       ', Min( 3, 7 ), 3 )
   s_Check( 'Min( -3, -7 )                     ', Min( -3, -7 ), -7 )
   s_Check( 'Min( 3, 2.5 )                     ', Min( 3, 2.5 ), 2.5 )
   s_Check( 'Min( 1, 2.5 )                     ', Min( 1, 2.5 ), 1 )
   s_Check( 'Min( 150, 100 )                   ', Min( 150, 100 ), 100 )
   s_Check( 'Min( two dates )                  ', Min( Date( 2026, 1, 1 ), Date( 2026, 12, 15 ) ), Date( 2026, 1, 1 ) )
   s_Check( 'Min( 1, Date() ): expected error  ', s_Fails( {|| Min( 1, Date() ) } ), .T. )
   s_Check( 'Min( 1 ): expected error          ', s_Fails( {|| Min( 1 ) } ), .T. )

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
