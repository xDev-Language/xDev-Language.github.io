/*
 * $DOC$
 * $NAME$
 * HGetAutoAdd()
 *
 * $ONELINER$
 * Tell if assignment adds new keys to a hash
 *
 * $SYNTAX$
 * HGetAutoAdd( hHash ) --> lAutoAdd
 *
 * $ARGUMENTS$
 * `hHash`: the hash to check.
 *
 * $RETURNS$
 * .T. when AutoAdd is on for `hHash`, .F. when it is off.
 *
 * $DESCRIPTION$
 * HGetAutoAdd() reads the AutoAdd attribute of `hHash`. The hash is not
 * changed.
 *
 * AutoAdd is on for every new hash: a `{ => }` literal, a literal with
 * pairs and a hash made by Hash().
 *
 * With AutoAdd on, `hHash[ xKey ] := xValue` with a key that is not in the
 * hash adds the pair at the end. With AutoAdd off, the same assignment
 * raises an error with code 1133. HSetAutoAdd() turns the attribute on or
 * off.
 *
 * HClone() keeps the attribute of the source. HCopy() and HMerge() do not
 * change the attribute of the target.
 *
 * $NOTES$
 * AutoAdd only matters for assignment with the index operator. Reading a
 * missing key with `hHash[ xKey ]` or HGet() raises an error with code 1132
 * in both modes. HSet() adds a new key in both modes.
 *
 * `hHash` that is not a hash raises an argument error.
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
 * HSetAutoAdd(), HGetCaseMatch(), HSet(), HGet(), HHasKey(), HClone()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hEmpty := { => }
   LOCAL hData := { "a" => 1 }
   LOCAL hMade := Hash( "x", 1 )

   s_Check( 'HGetAutoAdd( { => } )        ', HGetAutoAdd( hEmpty ), .T. )
   s_Check( 'HGetAutoAdd( hData )         ', HGetAutoAdd( hData ), .T. )
   s_Check( 'HGetAutoAdd( Hash(...) )     ', HGetAutoAdd( hMade ), .T. )

   HSetAutoAdd( hData, .F. )
   s_Check( 'After HSetAutoAdd( .F. )     ', HGetAutoAdd( hData ), .F. )
   s_Check( 'HClone() keeps .F.           ', HGetAutoAdd( HClone( hData ) ), .F. )

   HSetAutoAdd( hData, .T. )
   s_Check( 'After HSetAutoAdd( .T. )     ', HGetAutoAdd( hData ), .T. )

   s_Check( 'HGetAutoAdd( {} ): error     ', s_ErrorCode( {|| HGetAutoAdd( {} ) } ), 1102 )
   s_Check( 'HGetAutoAdd(): error         ', s_ErrorCode( {|| HGetAutoAdd() } ), 1102 )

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

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
