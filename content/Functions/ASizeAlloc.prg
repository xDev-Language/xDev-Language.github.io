/*
 * $DOC$
 * $NAME$
 * ASizeAlloc()
 *
 * $ONELINER$
 * Accept a hint to reserve room in an array
 *
 * $SYNTAX$
 * ASizeAlloc( aArray, nCount ) --> aArray
 *
 * $ARGUMENTS$
 * `aArray`: the array the hint is for.
 *
 * `nCount`: the number of elements to reserve room for. It must be a number
 * from 0 up.
 *
 * $RETURNS$
 * `aArray` itself, not a copy.
 *
 * $DESCRIPTION$
 * ASizeAlloc() checks its arguments and returns `aArray`. It changes
 * nothing else: the number of elements and the elements themselves stay the
 * same, and no memory is reserved in advance.
 *
 * xDev manages the memory of arrays automatically. When AAdd() or ASize()
 * need more room, the reserved space grows by about one half, so adding
 * elements one by one stays fast without a hint. A call of ASizeAlloc() may
 * stay in a program for compatibility, it does no harm.
 *
 * Because the same array is returned, a change made through the returned
 * value is visible in `aArray`.
 *
 * $NOTES$
 * ALenAlloc() computes its value from Len( `aArray` ) only, so it is the
 * same before and after ASizeAlloc().
 *
 * `aArray` that is missing or not an array raises argument error 1102. So
 * does `nCount` that is missing, not a number or negative. The example calls
 * the function with such values on purpose. s_ErrorCode() catches the error
 * so that the example continues. A missing or different error is reported
 * as ERROR.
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
 * ALenAlloc(), ASize(), AAdd(), Array(), Len()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aList := { "a", "b", "c" }
   LOCAL aResult
   LOCAL nStep := ALenAlloc( aList )

   aResult := ASizeAlloc( aList, 1000 )
   s_Check( 'Result is an array', ValType( aResult ), "A" )
   s_Check( 'Length unchanged', Len( aList ), 3 )
   s_Check( 'Elements unchanged', aList[ 1 ] + aList[ 2 ] + aList[ 3 ], "abc" )
   s_Check( 'ALenAlloc() unchanged', ALenAlloc( aList ), nStep )

   // The result is the same array, not a copy
   aResult[ 1 ] := "x"
   s_Check( 'Same array returned', aList[ 1 ], "x" )

   s_Check( 'Zero accepted', Len( ASizeAlloc( aList, 0 ) ), 3 )
   s_Check( 'Empty array', Len( ASizeAlloc( {}, 50 ) ), 0 )

   s_Check( 'Expected error: negative count', s_ErrorCode( {|| ASizeAlloc( aList, -1 ) } ), 1102 )
   s_Check( 'Expected error: string count', s_ErrorCode( {|| ASizeAlloc( aList, "10" ) } ), 1102 )
   s_Check( 'Expected error: missing count', s_ErrorCode( {|| ASizeAlloc( aList ) } ), 1102 )
   s_Check( 'Expected error: not an array', s_ErrorCode( {|| ASizeAlloc( "abc", 10 ) } ), 1102 )
   s_Check( 'Expected error: missing arguments', s_ErrorCode( {|| ASizeAlloc() } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
