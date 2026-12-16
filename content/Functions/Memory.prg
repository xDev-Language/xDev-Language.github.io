/*
 * $DOC$
 * $NAME$
 * Memory()
 *
 * $ONELINER$
 * Return the amount of free memory in kilobytes
 *
 * $SYNTAX$
 * Memory( nExp ) --> nKbytes
 *
 * $ARGUMENTS$
 * `nExp`: the kind of memory to report:
 *
 * - 0: memory for character values.
 * - 1: the largest block that can be allocated.
 * - 2: memory for a program started with RUN.
 *
 * $RETURNS$
 * The free memory in kilobytes (units of 1024 bytes), as an integer. Any
 * other `nExp` gives 0.
 *
 * $DESCRIPTION$
 * Older xBase systems had a fixed memory pool, and Memory() reported
 * different parts of it. xDev has no fixed pool: character values, single
 * blocks and programs started with RUN can all use the free physical memory
 * of the computer. So 0, 1 and 2 all return the same measurement, the free
 * physical memory at the moment of the call:
 *
 * - Windows: the available physical memory reported by the system.
 * - Linux: the number of free memory pages times the page size. Memory that
 *   the system uses as a file cache is not counted as free.
 *
 * The value is real and changes from call to call as programs use memory,
 * so two calls rarely give exactly the same number. The result is cut down
 * to whole kilobytes. When the system cannot report the free memory, the
 * result is 0.
 *
 * A number with decimals is cut towards zero, so Memory( 1.9 ) is the same
 * as Memory( 1 ). Negative values and values above 2 give 0.
 *
 * $NOTES$
 * A missing argument or an argument that is not a number raises argument
 * error 1102. The example catches deliberate argument errors and verifies
 * their error codes. A missing or different error fails the check.
 *
 * The example checks only that the real values are positive integers,
 * because the amount of free memory differs between computers and runs.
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
 * Run(), DiskSpace()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Memory( 0 ) is a number', ValType( Memory( 0 ) ), "N" )
   s_Check( 'Memory( 0 ) is positive', Memory( 0 ) > 0, .T. )
   s_Check( 'Memory( 0 ) is an integer', s_IsInteger( Memory( 0 ) ), .T. )
   s_Check( 'Memory( 1 ) is positive', Memory( 1 ) > 0, .T. )
   s_Check( 'Memory( 2 ) is positive', Memory( 2 ) > 0, .T. )
   s_Check( 'Memory( 1.9 ) is positive', Memory( 1.9 ) > 0, .T. )
   s_Check( 'Memory( 3 ) is 0', Memory( 3 ), 0 )
   s_Check( 'Memory( -1 ) is 0', Memory( -1 ), 0 )
   s_Check( 'Memory( 104 ) is 0', Memory( 104 ), 0 )

   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Memory() } ), 1102 )
   s_Check( 'Expected argument error: string', s_ErrorCode( {|| Memory( "0" ) } ), 1102 )

RETURN

STATIC FUNCTION s_IsInteger( nValue )

RETURN Int( nValue ) == nValue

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
