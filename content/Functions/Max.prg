/*
 * $DOC$
 * $NAME$
 * Max()
 *
 * $ONELINER$
 * Return the larger of two numbers or dates
 *
 * $SYNTAX$
 * Max( xValue1, xValue2 ) --> xLarger
 *
 * $ARGUMENTS$
 * `xValue1`, `xValue2`: two numbers or two dates.
 *
 * $RETURNS$
 * The larger of the two values. When they are equal, `xValue1`.
 *
 * $DESCRIPTION$
 * Max() compares two numbers or two dates and returns one of them
 * unchanged, with its own type: Max( 3, 2.5 ) is the integer 3 and
 * Max( 1, 2.5 ) is 2.5. Integers are compared exactly, also beyond the
 * precision of a floating point number. For dates the later date is the
 * larger one.
 *
 * Max() is often used to set a lower limit, as in Max( nValue, 0 ).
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
 * Min(), Round(), Int()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Max( 3, 7 )                       ', Max( 3, 7 ), 7 )
   s_Check( 'Max( -3, -7 )                     ', Max( -3, -7 ), -3 )
   s_Check( 'Max( 1, 2.5 )                     ', Max( 1, 2.5 ), 2.5 )
   s_Check( 'Max( 3, 2.5 )                     ', Max( 3, 2.5 ), 3 )
   s_Check( 'Max( -5, 0 )                      ', Max( -5, 0 ), 0 )
   s_Check( 'Max( two dates )                  ', Max( Date( 2026, 1, 1 ), Date( 2026, 12, 15 ) ), Date( 2026, 12, 15 ) )
   s_Check( 'Max( 1, Date() ): expected error  ', s_Fails( {|| Max( 1, Date() ) } ), .T. )
   s_Check( 'Max( 1 ): expected error          ', s_Fails( {|| Max( 1 ) } ), .T. )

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
