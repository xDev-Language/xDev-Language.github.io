/*
 * $DOC$
 * $NAME$
 * FileTimeGet()
 *
 * $ONELINER$
 * Read the modification time of a file in milliseconds
 *
 * $SYNTAX$
 * FileTimeGet( cFileName, @nTimeMs ) --> lSuccess
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file or directory, with a path when needed.
 *
 * `nTimeMs`: a variable passed by reference. It receives the time.
 *
 * $RETURNS$
 * .T. when the time was read, .F. when it was not.
 *
 * $DESCRIPTION$
 * FileTimeGet() reads the time of the last change of the contents of
 * `cFileName`. The time is stored in `nTimeMs` as the number of
 * milliseconds since 1970-01-01 00:00:00 UTC. A time before that moment
 * gives a negative number.
 *
 * The value is UTC, it does not depend on the time zone. It is the same
 * value that FileTimeSet() sets.
 *
 * `cFileName` may also name a directory. A symbolic link is followed, the
 * time of its target is returned.
 *
 * After a failure `nTimeMs` keeps its old value. FError() is set after
 * each call. It is 0 after success. After a failure it holds the error
 * code, for example 2 when the file does not exist.
 *
 * $NOTES$
 * Parts of a millisecond are dropped. The file system decides how exact
 * the stored time is. Some file systems keep only whole seconds or even
 * two-second steps, so the last digits can be 0.
 *
 * `cFileName` that is missing or not a string, or `nTimeMs` that is not
 * passed by reference, raises argument error 1102.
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
 * FileTimeSet(), FileTime(), FileDate(), FileStats(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cName := "xdev_doc_filetimeget.txt"
   LOCAL nTime := -7

   MemoWrit( cName, "xDev", .F. )

   s_Check( 'FileTimeGet( cName, @nTime )     ', FileTimeGet( cName, @nTime ), .T. )
   s_Check( 'FError() after success           ', FError(), 0 )
   s_Check( 'nTime is numeric                 ', ValType( nTime ), "N" )
   s_Check( 'nTime is after 1970              ', nTime > 0, .T. )
   s_Check( 'Set a known time                 ', FileTimeSet( cName, 1000000000000 ), .T. )
   s_Check( 'Read the known time              ', FileTimeGet( cName, @nTime ), .T. )
   s_Check( 'nTime                            ', nTime, 1000000000000 )
   s_Check( 'Directory                        ', FileTimeGet( ".", @nTime ), .T. )

   FErase( cName )
   nTime := -7

   s_Check( 'Missing file                     ', FileTimeGet( cName, @nTime ), .F. )
   s_Check( 'FError() for a missing file      ', FError(), 2 )
   s_Check( 'nTime is unchanged               ', nTime, -7 )
   s_Check( 'FileTimeGet( 1, @nTime ): error  ', s_ErrorCode( {|| FileTimeGet( 1, @nTime ) } ), 1102 )
   s_Check( 'nTime not by reference: error    ', s_ErrorCode( {|| FileTimeGet( cName, nTime ) } ), 1102 )
   s_Check( 'FileTimeGet( cName ): error      ', s_ErrorCode( {|| FileTimeGet( cName ) } ), 1102 )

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
