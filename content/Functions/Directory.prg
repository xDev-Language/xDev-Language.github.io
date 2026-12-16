/*
 * $DOC$
 * $NAME$
 * Directory()
 *
 * $ONELINER$
 * Create an array of directory and file information
 *
 * $SYNTAX$
 * Directory( cDirSpec, [cAttributes] ) --> aDirectory
 *
 * $ARGUMENTS$
 * `cDirSpec`: a file mask, such as `"*.dbf"`, with or without a path before
 * it. The mask can use the wildcards `*` and `?`. An empty string means
 * `"*"`. A mask without a path is looked up in the current directory.
 *
 * `cAttributes`: the kinds of entries to add to the normal files. `"H"` adds
 * hidden entries, `"S"` adds system entries and `"D"` adds directories. The
 * letters `"R"`, `"A"` and `"L"` are accepted and ignored. Upper and lower
 * case are the same. Omitted or NIL means `""`, normal files only.
 *
 * $RETURNS$
 * An array with one row for each matching entry. Each row is an array of 5
 * elements. The constants of directry.ch name them:
 *
 * `F_NAME` (1): the name of the entry, without the path.
 * `F_SIZE` (2): the size in bytes.
 * `F_DATE` (3): the date of the last change, local time.
 * `F_TIME` (4): the time of the last change as `"hh:mm:ss"`.
 * `F_ATTR` (5): the attributes, made of the letters `"R"` (read-only),
 * `"H"` (hidden), `"S"` (system), `"D"` (directory), `"A"` (archive) and
 * `"L"` (link), in this order.
 *
 * An empty array when nothing matches or the directory cannot be read.
 *
 * $DESCRIPTION$
 * Directory() reads one directory, the one given in the path of
 * `cDirSpec`, and returns the entries whose names match the mask. It does
 * not enter subdirectories. The order of the rows is the order in which the
 * operating system gives them, so sort the array when the order matters.
 *
 * An entry that is hidden, system or a directory is returned only when
 * `cAttributes` holds each of its letters. A hidden directory needs both
 * `"H"` and `"D"`. With `"D"` the entries `"."` and `".."` are returned
 * too, when the operating system lists them.
 *
 * `cDirSpec` that ends with a separator lists the whole directory, as if it
 * ended with `"*"`.
 *
 * On Windows both `"/"` and `"\"` separate the directories and the mask
 * ignores the case of the letters. On Linux only `"/"` does, the mask is
 * case-sensitive and `"*.*"` means `"*"`, so it matches names without a
 * dot too.
 *
 * On Linux a name that starts with a dot is hidden, an entry without any
 * write permission is read-only, a regular file gets `"A"` and a symbolic
 * link gets `"L"`. A link is not followed, so its size and date are those
 * of the link itself. There are no system entries on Linux.
 *
 * $NOTES$
 * Directory() sets FError(). It is 0 when the directory was read, also when
 * nothing matched. It is the error code of the operating system when the
 * directory cannot be read, for example when it does not exist.
 *
 * A letter in `cAttributes` other than H, S, D, R, A and L, a space
 * included, sets FError() to 50 and returns an empty array.
 *
 * The size of a directory depends on the operating system.
 *
 * Directory() does not use the SET DEFAULT and SET PATH directories.
 *
 * `cDirSpec` that is missing or not a string, and `cAttributes` that is not
 * a string, raise argument error 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * directry.ch
 *
 * $SEEALSO$
 * DirectoryRecurse(), ADir(), DirExists(), FileExists(), FError()
 *
 * $DOCEND$
 */

#include "directry.ch"

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_directory_test"
   LOCAL aFiles
   LOCAL nRow

   DirBuild( cDir + "/sub" )
   s_MakeFile( cDir + "/a.txt", "12345" )
   s_MakeFile( cDir + "/b.txt", "" )

   aFiles := Directory( cDir + "/*.txt" )
   nRow := s_Find( aFiles, "a.txt" )
   s_Check( 'Directory( "*.txt" ) rows       ', Len( aFiles ), 2 )
   s_Check( 'FError() after it               ', FError(), 0 )
   s_Check( 'a.txt is in the array           ', nRow > 0, .T. )
   s_Check( 'Length of a row                 ', Len( aFiles[ nRow ] ), F_LEN )
   s_Check( 'F_SIZE of a.txt                 ', aFiles[ nRow ][ F_SIZE ], 5 )
   s_Check( 'ValType( F_DATE )               ', ValType( aFiles[ nRow ][ F_DATE ] ), "D" )
   s_Check( 'Len( F_TIME )                   ', Len( aFiles[ nRow ][ F_TIME ] ), 8 )
   s_Check( '"D" $ F_ATTR of a file          ', "D" $ aFiles[ nRow ][ F_ATTR ], .F. )

   s_Check( 'Directory( "*" ) skips sub      ', Len( Directory( cDir + "/*" ) ), 2 )
   s_Check( 'Directory( "*.*" )              ', Len( Directory( cDir + "/*.*" ) ), 2 )
   s_Check( 'Directory( cDir + "/" )         ', Len( Directory( cDir + "/" ) ), 2 )

   aFiles := Directory( cDir + "/*", "D" )
   nRow := s_Find( aFiles, "sub" )
   s_Check( 'Directory( "*", "D" ) has sub   ', nRow > 0, .T. )
   s_Check( '"D" $ F_ATTR of sub             ', nRow > 0 .AND. "D" $ aFiles[ nRow ][ F_ATTR ], .T. )

   s_Check( 'No match gives {}               ', Len( Directory( cDir + "/*.xyz" ) ), 0 )
   s_Check( 'FError() after it               ', FError(), 0 )
   s_Check( 'Missing directory gives {}      ', Len( Directory( cDir + "/missing/*" ) ), 0 )
   s_Check( 'FError() after it is not 0      ', FError() != 0, .T. )
   s_Check( 'Unknown attribute gives {}      ', Len( Directory( cDir + "/*", "X" ) ), 0 )
   s_Check( 'FError() after it               ', FError(), 50 )

   s_Check( 'Directory( 1 ): error           ', s_ErrorCode( {|| Directory( 1 ) } ), 1102 )
   s_Check( 'Directory( "*", 1 ): error      ', s_ErrorCode( {|| Directory( "*", 1 ) } ), 1102 )

   DirRemoveAll( cDir )

RETURN

// The row of a name in a Directory() array, 0 when it is not there
STATIC FUNCTION s_Find( aFiles, cName )
RETURN AScan( aFiles, {| aRow | aRow[ F_NAME ] == cName } )

// A file with the given contents
STATIC PROCEDURE s_MakeFile( cName, cText )

   LOCAL nHandle := FCreate( cName )

   FWrite( nHandle, cText )
   FClose( nHandle )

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
