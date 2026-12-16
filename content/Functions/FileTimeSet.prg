/*
 * $DOC$
 * $NAME$
 * FileTimeSet()
 *
 * $ONELINER$
 * Set the modification time of a file in milliseconds
 *
 * $SYNTAX$
 * FileTimeSet( cFileName, nTimeMs ) --> lSuccess
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file or directory, with a path when needed.
 *
 * `nTimeMs`: the new time as the number of milliseconds since
 * 1970-01-01 00:00:00 UTC. A negative number means a time before 1970.
 *
 * $RETURNS$
 * .T. when the time was set, .F. when it was not.
 *
 * $DESCRIPTION$
 * FileTimeSet() sets the time of the last change of the contents of
 * `cFileName`. Only this time changes. The contents of the file, the
 * creation time and the time of the last access stay as they are.
 *
 * `nTimeMs` is UTC, it does not depend on the time zone. FileTimeGet()
 * reads the same value back.
 *
 * `cFileName` may also name a directory. A symbolic link is followed, the
 * time of its target is set.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code, for example 2 when the file does not exist.
 * A time that the system cannot store gives FError() 13 without touching
 * the file. On Windows this is a time before the year 1601 or very far in
 * the future. On Linux it is a time outside the range of the system clock
 * type.
 *
 * $NOTES$
 * The file system decides how exact the stored time is. Some file systems
 * keep only whole seconds or two-second steps, so FileTimeGet() can return
 * a slightly smaller value than the one that was set.
 *
 * Setting the time needs the right to change the attributes of the file.
 * On Linux this usually means that the program runs as the owner of the
 * file.
 *
 * `cFileName` that is missing or not a string, or `nTimeMs` that is missing
 * or not numeric, raises argument error 1102.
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
 * FileTimeGet(), FileTime(), FileDate(), FileStats(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cName := "xdev_doc_filetimeset.txt"
   LOCAL nTime := 0

   MemoWrit( cName, "xDev", .F. )

   s_Check( 'FileTimeSet( cName, 1000000000000 )  ', FileTimeSet( cName, 1000000000000 ), .T. )
   s_Check( 'FError() after success               ', FError(), 0 )
   s_Check( 'FileTimeGet( cName, @nTime )         ', FileTimeGet( cName, @nTime ), .T. )
   s_Check( 'Whole second read back               ', nTime, 1000000000000 )
   s_Check( 'Time with milliseconds               ', FileTimeSet( cName, 1000000000123 ), .T. )
   s_Check( 'Read back                            ', FileTimeGet( cName, @nTime ), .T. )
   s_Check( 'Milliseconds kept or dropped         ', nTime >= 1000000000000 .AND. nTime <= 1000000000123, .T. )
   s_Check( 'Contents unchanged                   ', MemoRead( cName ), "xDev" )

   FErase( cName )

   s_Check( 'Missing file                         ', FileTimeSet( cName, 1000000000000 ), .F. )
   s_Check( 'FError() for a missing file          ', FError(), 2 )
   s_Check( 'FileTimeSet( 1, 0 ): error           ', s_ErrorCode( {|| FileTimeSet( 1, 0 ) } ), 1102 )
   s_Check( 'FileTimeSet( cName, "0" ): error     ', s_ErrorCode( {|| FileTimeSet( cName, "0" ) } ), 1102 )
   s_Check( 'FileTimeSet( cName ): error          ', s_ErrorCode( {|| FileTimeSet( cName ) } ), 1102 )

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
