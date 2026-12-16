/*
 * $DOC$
 * $NAME$
 * DirectoryRecurse()
 *
 * $ONELINER$
 * Load file information of a directory and all its subdirectories
 *
 * $SYNTAX$
 * DirectoryRecurse( [cDirSpec], [cAttributes] ) --> aDirectory
 *
 * $ARGUMENTS$
 * `cDirSpec`: a file mask, such as `"*.prg"`, with or without a path before
 * it. The path names the directory where the search starts. Omitted, NIL or
 * an empty string means `"*"` in the current directory. A path that ends with
 * a separator means all files of that directory.
 *
 * `cAttributes`: the kinds of entries to add to the normal files, as in
 * Directory(): `"H"` hidden, `"S"` system, `"D"` directories. Omitted or NIL
 * means `""`.
 *
 * $RETURNS$
 * An array with one row for each matching entry, in the same layout as
 * Directory(): `F_NAME`, `F_SIZE`, `F_DATE`, `F_TIME` and `F_ATTR` of
 * directry.ch. `F_NAME` holds the name with its path relative to the start
 * directory, such as `"sub\a.txt"` on Windows or `"sub/a.txt"` on Linux.
 *
 * An empty array when nothing matches.
 *
 * $DESCRIPTION$
 * DirectoryRecurse() applies the mask to the start directory and then to
 * each of its subdirectories, at every depth. The rows of a directory come
 * before the rows of its subdirectories. Inside one directory the order is
 * the order of the operating system.
 *
 * The mask is used only for the rows. Every subdirectory is searched,
 * whatever its name. A hidden subdirectory is searched only when
 * `cAttributes` holds `"H"`, a system one only with `"S"`. A link to a
 * directory is not followed.
 *
 * With `"D"` the subdirectories that match the mask are rows too. The
 * entries `"."` and `".."` are never returned.
 *
 * Names in the array use the separator of the operating system. DirSepToOS()
 * turns a path with `"/"` into the same form.
 *
 * $NOTES$
 * The last part of `cDirSpec` is always the mask. `DirectoryRecurse( "src" )`
 * looks for entries named `"src"` in the current directory and in all its
 * subdirectories. To list the files of a directory, write
 * `DirectoryRecurse( "src/" )`.
 *
 * A subdirectory that cannot be read adds no rows and raises no error.
 *
 * A letter in `cAttributes` other than H, S, D, R, A and L, a space
 * included, gives an empty array and sets FError() to 50.
 *
 * Without arguments DirectoryRecurse() reads the whole tree of the current
 * directory, which can take long.
 *
 * `cDirSpec` or `cAttributes` that is not a string raises argument error
 * 1102.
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
 * Directory(), ADir(), DirExists(), DirRemoveAll(), FError()
 *
 * $DOCEND$
 */

#include "directry.ch"

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_directoryrecurse_test"
   LOCAL aFiles

   DirBuild( cDir + "/sub/deep" )
   s_MakeFile( cDir + "/a.txt" )
   s_MakeFile( cDir + "/b.prg" )
   s_MakeFile( cDir + "/sub/c.txt" )
   s_MakeFile( cDir + "/sub/deep/d.txt" )

   aFiles := DirectoryRecurse( cDir + "/*.txt" )
   s_Check( 'DirectoryRecurse( "*.txt" ) rows ', Len( aFiles ), 3 )
   s_Check( 'Row 1                            ', aFiles[ 1 ][ F_NAME ], "a.txt" )
   s_Check( 'Row 2                            ', aFiles[ 2 ][ F_NAME ], DirSepToOS( "sub/c.txt" ) )
   s_Check( 'Row 3                            ', aFiles[ 3 ][ F_NAME ], DirSepToOS( "sub/deep/d.txt" ) )
   s_Check( 'Length of a row                  ', Len( aFiles[ 1 ] ), F_LEN )

   s_Check( 'DirectoryRecurse( "*" )          ', Len( DirectoryRecurse( cDir + "/*" ) ), 4 )
   s_Check( 'DirectoryRecurse( cDir + "/" )   ', Len( DirectoryRecurse( cDir + "/" ) ), 4 )
   s_Check( 'DirectoryRecurse( "*", "D" )     ', Len( DirectoryRecurse( cDir + "/*", "D" ) ), 6 )
   s_Check( 'No match gives {}                ', Len( DirectoryRecurse( cDir + "/*.xyz" ) ), 0 )
   s_Check( 'Unknown attribute gives {}       ', Len( DirectoryRecurse( cDir + "/*", "X" ) ), 0 )
   s_Check( 'FError() after it                ', FError(), 50 )

   s_Check( 'DirectoryRecurse( 1 ): error     ', s_ErrorCode( {|| DirectoryRecurse( 1 ) } ), 1102 )
   s_Check( 'DirectoryRecurse( "*", 1 ): error', s_ErrorCode( {|| DirectoryRecurse( "*", 1 ) } ), 1102 )

   DirRemoveAll( cDir )

RETURN

// An empty file
STATIC PROCEDURE s_MakeFile( cName )

   FClose( FCreate( cName ) )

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
