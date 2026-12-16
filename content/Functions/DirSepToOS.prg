/*
 * $DOC$
 * $NAME$
 * DirSepToOS()
 *
 * $ONELINER$
 * Change the directory separators of a path to those of the system
 *
 * $SYNTAX$
 * DirSepToOS( cPath ) --> cPath
 *
 * $ARGUMENTS$
 * `cPath`: the path to convert.
 *
 * $RETURNS$
 * A copy of `cPath` in which every "/" and every "\" is replaced by
 * OsPathSeparator(): "\" on Windows and "/" on Linux.
 *
 * $DESCRIPTION$
 * DirSepToOS() lets a program write paths with either separator and give
 * the system the one it uses. "data/2024\report.txt" becomes
 * "data\2024\report.txt" on Windows and "data/2024/report.txt" on Linux.
 *
 * Only the two separator characters are changed. The result has the same
 * length as `cPath`. Doubled separators stay doubled, a drive such as "C:"
 * stays as it is, and the path is not checked against the disk. An empty
 * string gives an empty string.
 *
 * On Linux a "\" is a valid character of a file name. DirSepToOS() changes
 * it to "/" all the same.
 *
 * $NOTES$
 * DirSepToOS() does not change FError().
 *
 * `cPath` that is missing or not a string raises an argument error (1102).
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
 * OsPathSeparator(), OsPathDelimiters(), FNameSplit(), Cwd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWindows := OS() == "Windows"
   LOCAL cPath := "data/2024\report.txt"

   s_Check( 'ValType( DirSepToOS( cPath ) )    ', ValType( DirSepToOS( cPath ) ), "C" )
   s_Check( 'Len() is not changed              ', Len( DirSepToOS( cPath ) ), Len( cPath ) )
   s_Check( 'DirSepToOS( "" )                  ', DirSepToOS( "" ), "" )
   s_Check( 'DirSepToOS( "report.txt" )        ', DirSepToOS( "report.txt" ), "report.txt" )

   IF lWindows
      s_Check( 'DirSepToOS( cPath ) on Windows    ', DirSepToOS( cPath ), "data\2024\report.txt" )
      s_Check( 'DirSepToOS( "C:/data/" )          ', DirSepToOS( "C:/data/" ), "C:\data\" )
      s_Check( 'DirSepToOS( "a//b" )              ', DirSepToOS( "a//b" ), "a\\b" )
   ELSE
      s_Check( 'DirSepToOS( cPath ) on Linux      ', DirSepToOS( cPath ), "data/2024/report.txt" )
      s_Check( 'DirSepToOS( "\home\data\" )       ', DirSepToOS( "\home\data\" ), "/home/data/" )
      s_Check( 'DirSepToOS( "a\\b" )              ', DirSepToOS( "a\\b" ), "a//b" )
   ENDIF

   s_Check( 'only OsPathSeparator() is left    ', StrTran( DirSepToOS( "/a\b/" ), OsPathSeparator(), "" ), "ab" )

   s_Check( 'DirSepToOS(): error 1102          ', s_ErrorCode( {|| DirSepToOS() } ), 1102 )
   s_Check( 'DirSepToOS( 1 ): error 1102       ', s_ErrorCode( {|| DirSepToOS( 1 ) } ), 1102 )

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
