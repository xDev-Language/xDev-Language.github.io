/*
 * $DOC$
 * $NAME$
 * IsBlock()
 *
 * $ONELINER$
 * Test if a value is a code block
 *
 * $SYNTAX$
 * IsBlock( xValue ) --> lIsBlock
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is a code block, otherwise .F.
 *
 * $DESCRIPTION$
 * IsBlock() checks the type of `xValue`. It returns .T. only for a code
 * block, for example `{|| NIL }` or `{| n | n + 1 }`. The block is not
 * evaluated.
 *
 * A string with the text of a block, like `"{|| 1 }"`, is a string and
 * gives .F. An array, an object, NIL and the other types also give .F.
 *
 * `IsBlock( xValue )` gives the same answer as `ValType( xValue ) == "B"`.
 *
 * Only the first argument is tested. Further arguments are ignored.
 *
 * $NOTES$
 * IsBlock() never raises an error. Without an argument it returns .F.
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
 * Eval(), AEval(), ValType(), IsObject()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL bAdd := {| n | n + 1 }

   s_Check( 'IsBlock( {|| NIL } )          ', IsBlock( {|| NIL } ), .T. )
   s_Check( 'IsBlock( bAdd )               ', IsBlock( bAdd ), .T. )
   s_Check( 'IsBlock( Eval( bAdd, 1 ) )    ', IsBlock( Eval( bAdd, 1 ) ), .F. )
   s_Check( 'IsBlock( "{|| 1 }" )          ', IsBlock( "{|| 1 }" ), .F. )
   s_Check( 'IsBlock( { bAdd } )           ', IsBlock( { bAdd } ), .F. )
   s_Check( 'IsBlock( 0 )                  ', IsBlock( 0 ), .F. )
   s_Check( 'IsBlock( NIL )                ', IsBlock( NIL ), .F. )
   s_Check( 'IsBlock()                     ', IsBlock(), .F. )
   s_Check( 'IsBlock( 1, bAdd )            ', IsBlock( 1, bAdd ), .F. )
   s_Check( 'IsBlock(): no error           ', s_ErrorCode( {|| IsBlock() } ), 0 )
   s_Check( 'Same as ValType() == "B"      ', IsBlock( bAdd ), ValType( bAdd ) == "B" )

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
