/*
 * $DOC$
 * $NAME$
 * OsFileMask()
 *
 * $ONELINER$
 * Return the file mask that matches all files
 *
 * $SYNTAX$
 * OsFileMask( ) --> cMask
 *
 * $ARGUMENTS$
 * None. Arguments are ignored.
 *
 * $RETURNS$
 * The mask "*", on Windows and on Linux.
 *
 * $DESCRIPTION$
 * OsFileMask() gives a mask that matches every file name, with or without
 * an extension. Pass it to Directory() or ADir(), alone or after a path,
 * to list all files of a directory.
 *
 * The value is the same on every system. The mask "*" also matches names
 * without a dot, which "*.*" would miss on Linux.
 *
 * $NOTES$
 * OsFileMask() does not change FError().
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
 * Directory(), ADir(), OsPathSeparator(), Cwd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_test_dir"
   LOCAL cFile := "xdev_doc_test_file"
   LOCAL aFiles

   s_Check( 'ValType( OsFileMask() )           ', ValType( OsFileMask() ), "C" )
   s_Check( 'OsFileMask()                      ', OsFileMask(), "*" )

   /* a file without an extension in a new directory */
   DirMake( cDir )
   FClose( FCreate( cDir + OsPathSeparator() + cFile ) )

   aFiles := Directory( cDir + OsPathSeparator() + OsFileMask() )
   s_Check( 'Directory() finds one file        ', Len( aFiles ), 1 )
   s_Check( 'it is the file without extension  ', Len( aFiles ) == 1 .AND. aFiles[ 1 ][ 1 ] == cFile, .T. )

   FErase( cDir + OsPathSeparator() + cFile )
   DirRemove( cDir )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
