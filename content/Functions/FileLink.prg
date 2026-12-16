/*
 * $DOC$
 * $NAME$
 * FileLink()
 *
 * $ONELINER$
 * Create a hard link to an existing file
 *
 * $SYNTAX$
 * FileLink( cExisting, cNewName ) --> nResult
 *
 * $ARGUMENTS$
 * `cExisting`: the name of an existing file, with a path when needed.
 *
 * `cNewName`: the new name for the same file, with a path when needed.
 *
 * $RETURNS$
 * 0 when the link was created, -1 when it was not.
 *
 * $DESCRIPTION$
 * FileLink() gives the file `cExisting` a second name `cNewName`. Both
 * names lead to the same data. Nothing is copied. After FErase() of one
 * name the data stays reachable through the other name.
 *
 * `cNewName` must not exist yet. An existing name is not replaced and the
 * call fails. A hard link to a directory is not possible and fails too.
 * Both names must be on the same volume and the file system must support
 * hard links.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code, for example 2 when `cExisting` does not exist.
 *
 * $NOTES$
 * On Windows the link is made by the system call for hard links, on Linux
 * by the link system call. A hard link does not need special rights on
 * either system.
 *
 * `cExisting` or `cNewName` that is missing or not a string raises an
 * argument error.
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
 * FileLinkSym(), FileLinkRead(), FileCopy(), FRename(), FErase(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cSource := "xdev_doc_filelink_src.txt"
   LOCAL cLink := "xdev_doc_filelink_new.txt"
   LOCAL cMissing := "xdev_doc_filelink_missing.txt"
   LOCAL nResult

   MemoWrit( cSource, "xDev", .F. )

   nResult := FileLink( cSource, cLink )

   s_Check( 'FileLink( cSource, cLink ) is 0 or -1 ',nResult == 0 .OR. nResult == -1, .T. )

   IF nResult == 0
      s_Check( 'FError() after success                ', FError(), 0 )
      s_Check( 'MemoRead( cLink )                     ', MemoRead( cLink ), "xDev" )
      s_Check( 'FileLink() onto an existing name      ', FileLink( cSource, cLink ), -1 )
      s_Check( 'FError() after that failure           ', FError() <> 0, .T. )
      FErase( cSource )
      s_Check( 'MemoRead( cLink ) after FErase()      ', MemoRead( cLink ), "xDev" )
   ELSE
      s_Check( 'FError() after failure                ', FError() <> 0, .T. )
   ENDIF

   s_Check( 'FileLink() of a missing file          ', FileLink( cMissing, cMissing + ".lnk" ), -1 )
   s_Check( 'FError() for a missing file           ', FError(), 2 )
   s_Check( 'FileLink( 1, cLink ): error           ', s_ErrorCode( {|| FileLink( 1, cLink ) } ), 1102 )
   s_Check( 'FileLink( cSource ): error            ', s_ErrorCode( {|| FileLink( cSource ) } ), 1102 )

   FErase( cSource )
   FErase( cLink )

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
