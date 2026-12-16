/*
 * $DOC$
 * $NAME$
 * DirUnbuild()
 *
 * $ONELINER$
 * Remove an empty directory together with its empty parent directories
 *
 * $SYNTAX$
 * DirUnbuild( cDirName ) --> lSuccess
 *
 * $ARGUMENTS$
 * `cDirName`: the name of the directory to remove, with or without a path.
 *
 * $RETURNS$
 * .T. when every directory of the path was removed, or when `cDirName` does
 * not exist. Otherwise .F.
 *
 * $DESCRIPTION$
 * DirUnbuild() is the reverse of DirBuild(). It removes `cDirName`, then
 * its parent, then the parent of the parent, from the bottom up.
 * `DirUnbuild( "a/b/c" )` removes "a/b/c", then "a/b", then "a".
 *
 * DirUnbuild() stops without an error at the root of the path. The leading
 * separators are never removed. On Windows neither are the drive, such as
 * `"C:"`, nor the server and share of a network path. It also stops at a
 * part `"."` or `".."`, so `DirUnbuild( "./a/b" )` removes "a/b" and "a"
 * and keeps the current directory.
 *
 * Each directory must be empty. When a directory cannot be removed,
 * DirUnbuild() stops and returns .F. FError() holds the error code of the
 * operating system. The directories removed before stay removed. So for a
 * path whose parent holds other files, DirUnbuild() removes the empty part
 * and returns .F.
 *
 * Separators at the end of `cDirName` are ignored. On Windows both `"/"`
 * and `"\"` separate the directories. On Linux only `"/"` does.
 *
 * $NOTES$
 * A missing `cDirName` gives .T. and FError() is 0. Nothing is removed,
 * not even the empty parents. On Windows this holds only when the parent
 * exists. When the parent is missing too, DirUnbuild() returns .F. and
 * FError() is 3.
 *
 * When `cDirName` is a file, DirUnbuild() returns .F. and FError() is 5.
 *
 * For a full path the parents go up to the root, so DirUnbuild() returns
 * .F. at the first parent that is not empty.
 *
 * `cDirName` that is missing or not a string raises argument error 1102.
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
 * DirBuild(), DirRemove(), DirRemoveAll(), DirExists(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_dirunbuild_test"

   DirBuild( cDir + "/a/b" )
   s_Check( 'DirUnbuild( cDir + "/a/b" )         ', DirUnbuild( cDir + "/a/b" ), .T. )
   s_Check( 'DirExists( cDir )                   ', DirExists( cDir ), .F. )

   DirBuild( cDir + "/a/b" )
   FClose( FCreate( cDir + "/keep.txt" ) )
   s_Check( 'DirUnbuild() up to a full parent    ', DirUnbuild( cDir + "/a/b" ), .F. )
   s_Check( 'FError() after it is not 0          ', FError() != 0, .T. )
   s_Check( 'DirExists( cDir + "/a" )            ', DirExists( cDir + "/a" ), .F. )
   s_Check( 'DirExists( cDir )                   ', DirExists( cDir ), .T. )

   s_Check( 'DirUnbuild() of a missing name      ', DirUnbuild( cDir + "/missing" ), .T. )
   s_Check( 'FError() after it                   ', FError(), 0 )
   s_Check( 'DirUnbuild() of a file              ', DirUnbuild( cDir + "/keep.txt" ), .F. )
   s_Check( 'FError() after it                   ', FError(), 5 )

   FErase( cDir + "/keep.txt" )
   DirBuild( cDir + "/c/" )
   s_Check( 'DirUnbuild( "./" + cDir + "/c/" )   ', DirUnbuild( "./" + cDir + "/c/" ), .T. )
   s_Check( 'DirExists( cDir )                   ', DirExists( cDir ), .F. )
   s_Check( 'DirExists( "." )                    ', DirExists( "." ), .T. )

   s_Check( 'DirUnbuild( 1 ): error              ', s_ErrorCode( {|| DirUnbuild( 1 ) } ), 1102 )

   IF DirExists( cDir )
      DirRemoveAll( cDir )
   ENDIF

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
