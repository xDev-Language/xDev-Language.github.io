/*
 * $DOC$
 * $NAME$
 * Eval()
 *
 * $ONELINER$
 * Evaluate a code block
 *
 * $SYNTAX$
 * Eval( bBlock, [xArg1, ..., xArgN] ) --> xResult
 *
 * $ARGUMENTS$
 * `bBlock`: the code block to evaluate.
 * `xArg1, ..., xArgN`: the values for the parameters of the block, in
 * their order.
 *
 * $RETURNS$
 * The value of the last expression of the block.
 *
 * $DESCRIPTION$
 * Eval() runs a code block, such as {| a, b | a + b }, with the given
 * arguments. The expressions of the block, separated by commas, are
 * evaluated from left to right, and the value of the last one is the
 * result.
 *
 * A parameter without an argument is NIL. A block can use the local
 * variables of the function that made it, also after that function
 * returned. Code blocks let a program pass code to another function,
 * as AEval() and ErrorBlock() do.
 *
 * $NOTES$
 * `bBlock` that is missing or not a code block raises an argument error.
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
 * AEval(), ErrorBlock()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL bAdd := {| a, b | a + b }
   LOCAL bCounter := s_Counter()
   LOCAL nTotal := 0

   s_Check( 'Eval( bAdd, 2, 3 )                ', Eval( bAdd, 2, 3 ), 5 )
   s_Check( 'Eval( {|| 42 } )                  ', Eval( {|| 42 } ), 42 )
   s_Check( 'Last expression                   ', Eval( {| n | nTotal := n, n * 2 }, 7 ), 14 )
   s_Check( 'Side effect                       ', nTotal, 7 )
   s_Check( 'Missing argument is NIL           ', Eval( {| a, b | ValType( b ) }, 1 ), "U" )
   s_Check( 'Counter, first call               ', Eval( bCounter ), 1 )
   s_Check( 'Counter, second call              ', Eval( bCounter ), 2 )
   s_Check( 'Eval( 1 ): expected error         ', s_Fails( {|| Eval( 1 ) } ), .T. )

RETURN

// The block keeps the local variable nCount after s_Counter() returns
STATIC FUNCTION s_Counter()

   LOCAL nCount := 0

RETURN {|| ++nCount }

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
