/*
 * $DOC$
 * $NAME$
 * ErrorLevel()
 *
 * $ONELINER$
 * Set the exit code of the program
 *
 * $SYNTAX$
 * ErrorLevel( [nNewReturnCode] ) --> nCurrentReturnCode
 *
 * $ARGUMENTS$
 * `nNewReturnCode`: the new exit code of the program. When it is omitted
 * the exit code does not change.
 *
 * $RETURNS$
 * The exit code as it was before the call. It is 0 until a program sets
 * another value.
 *
 * $DESCRIPTION$
 * ErrorLevel() reads and sets the exit code the program gives to the
 * operating system when it ends. Without an argument it only returns the
 * current value. With `nNewReturnCode` it stores the new value and returns
 * the previous one.
 *
 * The stored value is used when:
 *
 * - Main() ends and does not return an integer number, for example a
 *   PROCEDURE Main() or a RETURN without a value,
 * - Quit(), the command QUIT or the command CANCEL ends the program.
 *
 * When Main() returns an integer number, that number is the exit code and
 * the value of ErrorLevel() is not used. A runtime error that ends the
 * program, or an error in an EXIT procedure, makes the exit code 1.
 *
 * The value is stored as a 32-bit integer number. A fraction is dropped,
 * 2.9 is stored as 2. Negative numbers are accepted. The operating system
 * decides what the caller sees: on Linux only the low 8 bits are kept, so
 * the caller sees 0 to 255.
 *
 * $NOTES$
 * `nNewReturnCode` that is given but is not a number raises error 1102 and
 * the exit code does not change.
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
 * Quit(), Run(), RunCapture()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'ErrorLevel() at the start         ', ErrorLevel(), 0 )
   s_Check( 'ErrorLevel( 5 ) gives the old 0   ', ErrorLevel( 5 ), 0 )
   s_Check( 'ErrorLevel() after 5              ', ErrorLevel(), 5 )
   s_Check( 'ErrorLevel( 2.9 ) gives the old 5 ', ErrorLevel( 2.9 ), 5 )
   s_Check( 'The fraction is dropped           ', ErrorLevel(), 2 )
   s_Check( 'ErrorLevel( -1 ) gives the old 2  ', ErrorLevel( -1 ), 2 )
   s_Check( 'ErrorLevel() after -1             ', ErrorLevel(), -1 )
   s_Check( 'ErrorLevel( "1" ): error 1102     ', s_ErrorCode( {|| ErrorLevel( "1" ) } ), 1102 )
   s_Check( 'No change after the error         ', ErrorLevel(), -1 )

   // Restore 0, so the program ends with the exit code 0
   s_Check( 'ErrorLevel( 0 ) gives the old -1  ', ErrorLevel( 0 ), -1 )
   s_Check( 'ErrorLevel() at the end           ', ErrorLevel(), 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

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
