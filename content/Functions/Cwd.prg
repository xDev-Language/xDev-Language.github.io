/*
 * $DOC$
 * $NAME$
 * Cwd()
 *
 * $ONELINER$
 * Return the full path of the current directory
 *
 * $SYNTAX$
 * Cwd( ) --> cDirectory
 *
 * $ARGUMENTS$
 * None. Arguments are ignored.
 *
 * $RETURNS$
 * The full path of the current directory, with the drive on Windows and
 * always with a directory separator at the end.
 *
 * $DESCRIPTION$
 * When the current directory is "/home/user/data", Cwd() returns
 * "/home/user/data/". On Windows, for "C:\Data\Work" it returns
 * "C:\Data\Work\".
 *
 * The separator at the end is OsPathSeparator(). It is added only when the
 * path does not already end with it, so the root directory gives "/" on
 * Linux and "C:\" on Windows.
 *
 * Cwd() only reads the current directory. It never changes it, also not
 * when an argument is passed. Use DirChange() to change it.
 *
 * Cwd() differs from CurDir(). CurDir() returns the path without the drive,
 * without the separator at the start and without the separator at the end,
 * and it can ask about another drive. Cwd() returns the whole path of the
 * current drive, ready to have a file name appended.
 *
 * $NOTES$
 * Cwd() does not change FError().
 *
 * When the operating system cannot give the directory, Cwd() returns only
 * the separator.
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
 * CurDir(), DirChange(), DirName(), DefPath(), DiskName(), OsPathSeparator()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWindows := OS() == "Windows"
   LOCAL cDir := "xdev_doc_test_dir"
   LOCAL cStart := Cwd()
   LOCAL nError

   s_Check( 'ValType( Cwd() )                  ', ValType( Cwd() ), "C" )
   s_Check( 'Right( Cwd(), 1 ) is a separator  ', Right( Cwd(), 1 ), OsPathSeparator() )

   IF lWindows
      s_Check( 'Left( Cwd(), 1 ) == DiskName()    ', Left( Cwd(), 1 ) == DiskName(), .T. )
      s_Check( 'SubStr( Cwd(), 2, 1 ) == ":"      ', SubStr( Cwd(), 2, 1 ), ":" )
   ELSE
      s_Check( 'Left( Cwd(), 1 ) == "/"           ', Left( Cwd(), 1 ), "/" )
   ENDIF

   DirMake( cDir )
   DirChange( cDir )

   s_Check( 'Cwd() ends with the new directory ', Right( Cwd(), Len( cDir ) + 1 ), cDir + OsPathSeparator() )
   s_Check( 'Cwd() is cStart plus cDir         ', Cwd(), cStart + cDir + OsPathSeparator() )

   /* the same directory as CurDir(), with the drive and both separators */
   IF lWindows
      s_Check( 'Cwd() compared with CurDir()      ', Cwd(), DiskName() + ":\" + CurDir() + "\" )
   ELSE
      s_Check( 'Cwd() compared with CurDir()      ', Cwd(), "/" + CurDir() + "/" )
   ENDIF

   /* an argument does not change the directory */
   s_Check( 'Cwd( ".." ) ignores the argument  ', Cwd( ".." ), cStart + cDir + OsPathSeparator() )

   DirChange( ".." )
   DirRemove( cDir )

   s_Check( 'Cwd() back at the start           ', Cwd(), cStart )

   /* FError() is not touched */
   DirChange( "xdev_doc_test_missing" )
   nError := FError()
   Cwd()
   s_Check( 'FError() kept after Cwd()         ', FError() == nError .AND. nError != 0, .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
