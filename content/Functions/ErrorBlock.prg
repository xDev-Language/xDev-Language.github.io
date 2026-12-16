/*
 * $DOC$
 * $NAME$
 * ErrorBlock()
 *
 * $ONELINER$
 * Set the code block that runs when a runtime error occurs
 *
 * $SYNTAX$
 * ErrorBlock( [bErrorHandler] ) --> bPreviousHandler
 *
 * $ARGUMENTS$
 * `bErrorHandler`: the new error block. It receives the Error object of
 * the error as its argument.
 *
 * $RETURNS$
 * The error block that was set before the call. Without an argument the
 * current block, which stays set.
 *
 * $DESCRIPTION$
 * When a runtime error occurs, the runtime makes an Error object and
 * evaluates the error block with it. The block decides what happens next:
 *
 * - It calls Break( oError ). Control leaves the failed operation and goes
 *   to RECOVER of the nearest BEGIN SEQUENCE, where RECOVER USING receives
 *   the object. This is the usual way to handle errors.
 * - It returns a value. When the error allows a substitute value
 *   (oError:canSubstitute is .T.), this value becomes the result of the
 *   failed operation and the program continues.
 * - It returns .F. for an error that allows the default action
 *   (oError:canDefault is .T.). The operation ends without a result and
 *   the program continues.
 *
 * In every other case the program ends. The runtime writes the error, such
 * as "Error BASE/1102  Argument error: UPPER", and the chain of calls to
 * the standard error output.
 *
 * Before a program sets its own block, a division by zero gives 0 and
 * every other error ends the program. ErrorBlock() without an argument
 * returns a block that does the same, so a program can save it and set it
 * back later.
 *
 * $NOTES$
 * Save the previous block and set it back when the protected code ends,
 * as the example does.
 *
 * An error inside the error block ends the program. The report then says
 * "(error in handler)".
 *
 * `bErrorHandler` that is not a code block raises an argument error, and
 * more than one argument raises error 3003.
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
 * Break(), ErrorNew(), BEGIN SEQUENCE
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL bPrevious
   LOCAL oError
   LOCAL xValue

   // A division by zero gives 0 before the program sets a block
   xValue := 10
   s_Check( 'Default: 10 / 0                ', xValue / 0, 0 )

   // The usual way: the block passes the error to RECOVER
   bPrevious := ErrorBlock( {| e | Break( e ) } )
   BEGIN SEQUENCE
      xValue := Upper( 1 )
   RECOVER USING oError
      xValue := "recovered"
   ENDSEQUENCE
   ErrorBlock( bPrevious )
   s_Check( 'Break( e ) reaches RECOVER     ', xValue, "recovered" )
   s_Check( 'oError:subCode                 ', oError:subCode, 1102 )
   s_Check( 'oError:operation               ', oError:operation, "UPPER" )

   // The block returns a substitute value for the failed operation
   bPrevious := ErrorBlock( {| e | "?" } )
   xValue := Upper( 1 )
   ErrorBlock( bPrevious )
   s_Check( 'Substitute value               ', xValue, "?" )

   // ErrorBlock() without an argument keeps the current block
   s_Check( 'ErrorBlock() is a block        ', ValType( ErrorBlock() ), "B" )
   xValue := 10
   s_Check( 'Restored block: 10 / 0         ', xValue / 0, 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
