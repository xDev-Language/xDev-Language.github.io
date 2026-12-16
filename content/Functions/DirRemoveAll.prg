/*
 * $DOC$
 * $NAME$
 * DirRemoveAll()
 *
 * $ONELINER$
 * Remove a directory with all its files and subdirectories
 *
 * $SYNTAX$
 * DirRemoveAll( cDirName ) --> lSuccess
 *
 * $ARGUMENTS$
 * `cDirName`: the name of the directory to remove, with or without a path.
 * It must not be empty. A separator at the end is allowed.
 *
 * $RETURNS$
 * .T. when the directory and everything in it, or the link, were removed.
 * Otherwise .F.
 *
 * $DESCRIPTION$
 * DirRemoveAll() removes every file of `cDirName`, every subdirectory with
 * its contents, at every depth, and finally `cDirName` itself. Hidden and
 * system entries are removed too.
 *
 * A link to a directory is removed as a link, both inside the tree and as
 * `cDirName` itself. It is not followed, so the directory it points to
 * keeps its files.
 *
 * DirRemoveAll() stops at the first entry that cannot be removed and
 * returns .F. The entries removed before that are gone. FError() holds the
 * error code of the operating system.
 *
 * A name without a path is looked up in the current directory. On Windows
 * both `"/"` and `"\"` separate the directories. On Linux only `"/"` does.
 *
 * $NOTES$
 * Use DirRemoveAll() with care. The files are deleted, not moved to a
 * recycle bin.
 *
 * On Windows a read-only file is not removed, so DirRemoveAll() stops and
 * returns .F. On Linux a read-only file is removed when its directory can be
 * written.
 *
 * A missing directory gives .F. and FError() is not 0. When `cDirName` is a
 * file, DirRemoveAll() returns .F. and the file stays.
 *
 * `cDirName` that is missing, not a string or an empty string raises
 * argument error 1102. So DirRemoveAll() never empties the current
 * directory by mistake.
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
 * DirRemove(), DirUnbuild(), DirBuild(), DirExists(), FileLinkSym(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_dirremoveall_test"
   LOCAL cLink := "xdev_doc_dirremoveall_link"

   s_MakeTree( cDir )
   s_Check( 'DirRemoveAll( cDir )                ', DirRemoveAll( cDir ), .T. )
   s_Check( 'DirExists( cDir )                   ', DirExists( cDir ), .F. )

   s_Check( 'DirRemoveAll( cDir ) when missing   ', DirRemoveAll( cDir ), .F. )
   s_Check( 'FError() after it is not 0          ', FError() != 0, .T. )

   s_MakeTree( cDir )
   s_Check( 'DirRemoveAll( cDir + "/" )          ', DirRemoveAll( cDir + "/" ), .T. )
   s_Check( 'DirExists( cDir )                   ', DirExists( cDir ), .F. )

   s_MakeTree( cDir )
   s_Check( 'DirRemoveAll( cDir + "/a.txt" )     ', DirRemoveAll( cDir + "/a.txt" ), .F. )
   s_Check( 'The file stays                      ', FileExists( cDir + "/a.txt" ), .T. )

   // Windows creates a link only with the right to do it
   IF FileLinkSym( cDir, cLink, .T. ) == 0
      s_Check( 'DirRemoveAll( cLink + "/" )         ', DirRemoveAll( cLink + "/" ), .T. )
      s_Check( 'The link is gone                    ', DirExists( cLink ), .F. )
      s_Check( 'The files it pointed to stay        ', FileExists( cDir + "/sub/b.txt" ), .T. )
   ENDIF

   s_Check( 'DirRemoveAll( 1 ): error            ', s_ErrorCode( {|| DirRemoveAll( 1 ) } ), 1102 )

   DirRemoveAll( cDir )

RETURN

// The test directory with a file and two levels of subdirectories
STATIC PROCEDURE s_MakeTree( cDir )

   DirBuild( cDir + "/sub/deep" )
   FClose( FCreate( cDir + "/a.txt" ) )
   FClose( FCreate( cDir + "/sub/b.txt" ) )
   FClose( FCreate( cDir + "/sub/deep/c.txt" ) )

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
