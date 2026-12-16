/*
 * $DOC$
 * $NAME$
 * FileLinkSym()
 *
 * $ONELINER$
 * Create a symbolic link to a file or directory
 *
 * $SYNTAX$
 * FileLinkSym( cTarget, cNewName, [lDir] ) --> nResult
 *
 * $ARGUMENTS$
 * `cTarget`: the path the link points to. It is stored as given.
 *
 * `cNewName`: the name of the new link, with a path when needed.
 *
 * `lDir`: `.T.` when `cTarget` is a directory. Omitted or NIL means `.F.`.
 *
 * $RETURNS$
 * 0 when the link was created, -1 when it was not.
 *
 * $DESCRIPTION$
 * FileLinkSym() creates `cNewName` as a symbolic link that holds the path
 * `cTarget`. Opening the link opens the target. `cTarget` is not checked
 * and need not exist. A relative `cTarget` is resolved by the system from
 * the directory of the link, not from the current directory.
 *
 * `cNewName` must not exist yet. An existing name is not replaced and the
 * call fails.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code.
 *
 * On Windows `lDir` marks a link to a directory. Without it a link to a
 * directory is created as a link to a file and does not work as a
 * directory. On Linux `lDir` is ignored.
 *
 * $NOTES$
 * On Windows a symbolic link normally needs the right to create symbolic
 * links. FileLinkSym() asks Windows to create the link without that right,
 * which Windows allows only when Developer Mode is on. Otherwise the call
 * returns -1 and FError() holds the Windows error code, usually 1314.
 *
 * A link to a file is removed with FErase(). On Windows a link to a
 * directory is removed with DirRemove(), on Linux with FErase().
 *
 * `cTarget` or `cNewName` that is missing or not a string raises an
 * argument error. `lDir` that is not NIL and not logical raises an
 * argument error too.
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
 * FileLinkRead(), FileLink(), FileNameExists(), FErase(), DirRemove(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cSource := "xdev_doc_linksym_src.txt"
   LOCAL cLink := "xdev_doc_linksym_file.lnk"
   LOCAL cMissing := "xdev_doc_linksym_missing.txt"
   LOCAL cDangling := "xdev_doc_linksym_dangling.lnk"
   LOCAL cDir := "xdev_doc_linksym_dir"
   LOCAL cDirLink := "xdev_doc_linksym_dir.lnk"
   LOCAL nResult

   MemoWrit( cSource, "xDev", .F. )
   DirMake( cDir )

   nResult := FileLinkSym( cSource, cLink )

   s_Check( 'FileLinkSym( cSource, cLink ) is 0 or -1 ', nResult == 0 .OR. nResult == -1, .T. )

   IF nResult == 0
      s_Check( 'FError() after success                   ', FError(), 0 )
      s_Check( 'MemoRead( cLink )                        ', MemoRead( cLink ), "xDev" )
      s_Check( 'FileLinkRead( cLink )                    ', FileLinkRead( cLink ), cSource )
      s_Check( 'FileLinkSym() onto an existing name      ', FileLinkSym( cSource, cLink ), -1 )
      s_Check( 'FileLinkSym( cMissing, cDangling )       ', FileLinkSym( cMissing, cDangling ), 0 )
      s_Check( 'FileLinkRead( cDangling )                ', FileLinkRead( cDangling ), cMissing )
      s_Check( 'FileLinkSym( cDir, cDirLink, .T. )       ', FileLinkSym( cDir, cDirLink, .T. ), 0 )
      s_Check( 'DirExists( cDirLink )                    ', DirExists( cDirLink ), .T. )
   ELSE
      s_Check( 'FError() after failure                   ', FError() <> 0, .T. )
   ENDIF

   s_Check( 'FileLinkSym( 1, cLink ): error           ', s_ErrorCode( {|| FileLinkSym( 1, cLink ) } ), 1102 )
   s_Check( 'FileLinkSym( cSource ): error            ', s_ErrorCode( {|| FileLinkSym( cSource ) } ), 1102 )
   s_Check( 'FileLinkSym( cDir, cDirLink, 1 ): error  ', s_ErrorCode( {|| FileLinkSym( cDir, cDirLink, 1 ) } ), 1102 )

   FErase( cLink )
   FErase( cDangling )
   IF DirRemove( cDirLink ) <> 0
      FErase( cDirLink )
   ENDIF
   DirRemove( cDir )
   FErase( cSource )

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
