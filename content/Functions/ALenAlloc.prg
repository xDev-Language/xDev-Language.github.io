/*
 * $DOC$
 * $NAME$
 * ALenAlloc()
 *
 * $ONELINER$
 * Return the pre-allocation step of an array
 *
 * $SYNTAX$
 * ALenAlloc( aArray ) --> nStep
 *
 * $ARGUMENTS$
 * `aArray`: the array to inspect.
 *
 * $RETURNS$
 * A positive integer: half the number of elements of `aArray`, rounded
 * down, plus one.
 *
 * $DESCRIPTION$
 * xDev manages the memory of arrays automatically. When an array needs
 * more room, its reserved space grows by about one half, and when it shrinks
 * to a small part of its space, the unused memory is given back.
 * ALenAlloc() reports this growth step as a number computed from the
 * current length only:
 *
 *    Int( Len( aArray ) / 2 ) + 1
 *
 * An empty array and an array of one element give 1, ten or eleven elements
 * give 6. The value changes with Len( `aArray` ) and with nothing else.
 *
 * $NOTES$
 * ALenAlloc() does not read the memory that is really reserved for the
 * array. ASizeAlloc() reserves nothing, so it never changes the value
 * returned by ALenAlloc(). Use Len() for the number of elements.
 *
 * A missing argument, NIL or any value that is not an array raises
 * argument error 1102. The example calls the function with such values on
 * purpose. s_ErrorCode() catches the error so that the example continues. A
 * missing or different error is reported as ERROR.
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
 * ASizeAlloc(), Len(), ASize(), AAdd(), Array()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aList := {}
   LOCAL nItem

   s_Check( 'Empty array', ALenAlloc( {} ), 1 )
   s_Check( 'One element', ALenAlloc( { "a" } ), 1 )
   s_Check( 'Two elements', ALenAlloc( { "a", "b" } ), 2 )
   s_Check( 'Ten elements', ALenAlloc( Array( 10 ) ), 6 )
   s_Check( 'Eleven elements', ALenAlloc( Array( 11 ) ), 6 )
   s_Check( 'Thousand elements', ALenAlloc( Array( 1000 ) ), 501 )

   // The value follows the length of the array
   FOR nItem := 1 TO 20
      AAdd( aList, nItem )
   NEXT
   s_Check( 'After AAdd()', ALenAlloc( aList ), 11 )
   ASize( aList, 5 )
   s_Check( 'After ASize()', ALenAlloc( aList ), 3 )

   // ASizeAlloc() reserves nothing, so the value stays the same
   ASizeAlloc( aList, 1000 )
   s_Check( 'After ASizeAlloc()', ALenAlloc( aList ), 3 )
   s_Check( 'Length unchanged', Len( aList ), 5 )

   s_Check( 'Expected error: string', s_ErrorCode( {|| ALenAlloc( "abc" ) } ), 1102 )
   s_Check( 'Expected error: NIL', s_ErrorCode( {|| ALenAlloc( NIL ) } ), 1102 )
   s_Check( 'Expected error: missing argument', s_ErrorCode( {|| ALenAlloc() } ), 1102 )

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
