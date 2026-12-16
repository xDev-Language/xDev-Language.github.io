/*
 * $DOC$
 * $NAME$
 * AltD()
 *
 * $ONELINER$
 * Invoke the xDev debugger
 *
 * $SYNTAX$
 * AltD( [nAction] ) --> NIL
 *
 * $ARGUMENTS$
 * `nAction`: a number, not used yet.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * xDev has no debugger yet. AltD() does nothing, so older programs that call
 * it can be compiled without changes.
 *
 * $NOTES$
 * `nAction` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * AltD()     OK
 * AltD( 1 )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ProcLine(), ProcName()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'AltD()     ', AltD(), NIL )
   Check( 'AltD( 1 )  ', AltD( 1 ), NIL )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
