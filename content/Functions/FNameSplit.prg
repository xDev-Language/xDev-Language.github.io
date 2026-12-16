/*
 * $DOC$
 * $NAME$
 * FNameSplit()
 *
 * $ONELINER$
 * Split a file name into path, name and extension
 *
 * $SYNTAX$
 * FNameSplit( cString, [@cPath], [@cFileName], [@cExtension] ) --> NIL
 *
 * $ARGUMENTS$
 * `cString`: the file name to split.
 *
 * `cPath`: an optional variable passed by reference. It gets the path part,
 * with its last separator.
 *
 * `cFileName`: an optional variable passed by reference. It gets the name
 * without the path and without the extension.
 *
 * `cExtension`: an optional variable passed by reference. It gets the
 * extension with its leading dot.
 *
 * $RETURNS$
 * NIL. The parts are returned in the variables passed by reference.
 *
 * $DESCRIPTION$
 * FNameSplit() works only on the text. It does not access the disk and
 * does not change FError(). `cPath` + `cFileName` + `cExtension` always
 * gives back `cString` exactly.
 *
 * The path part ends with the last separator. On Linux the separator is
 * "/". On Windows "\" and the drive colon ":" end the path too, so on
 * Linux "C:\data\a.txt" has no path part.
 *
 * The extension starts at the last dot after the path part. When that dot
 * is the first character of the name, there is no extension, so ".profile"
 * is a name. A trailing dot gives the extension ".". A dot inside the path
 * part does not count.
 *
 * The split works on bytes. All separators and the dot are single bytes, so
 * UTF-8 names are split correctly.
 *
 * $NOTES$
 * Each variable that is passed by reference gets its part. Arguments that
 * are not passed by reference are ignored and do not raise an error.
 *
 * `cString` that is missing or not a string raises an argument error.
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
 * FNameMerge(), FileNameExists(), FileExists()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cName := NIL

   s_Check( 'FNameSplit( "dir/sub/file.txt" )       ', s_Split( "dir/sub/file.txt" ), "dir/sub/|file|.txt" )
   s_Check( 'FNameSplit( "archive.tar.gz" )         ', s_Split( "archive.tar.gz" ), "|archive.tar|.gz" )
   s_Check( 'FNameSplit( ".profile" )               ', s_Split( ".profile" ), "|.profile|" )
   s_Check( 'FNameSplit( "dir/.profile" )           ', s_Split( "dir/.profile" ), "dir/|.profile|" )
   s_Check( 'FNameSplit( "dir.v2/readme" )          ', s_Split( "dir.v2/readme" ), "dir.v2/|readme|" )
   s_Check( 'FNameSplit( "file." )                  ', s_Split( "file." ), "|file|." )
   s_Check( 'FNameSplit( "dir/" )                   ', s_Split( "dir/" ), "dir/||" )
   s_Check( 'FNameSplit( "/" )                      ', s_Split( "/" ), "/||" )
   s_Check( 'FNameSplit( "" )                       ', s_Split( "" ), "||" )
   s_Check( 'FNameSplit( "zażółć/gęślą.jaźń" )      ', s_Split( "zażółć/gęślą.jaźń" ), "zażółć/|gęślą|.jaźń" )
   s_Check( 'FNameSplit( "a/b.c" ) returns NIL      ', FNameSplit( "a/b.c" ), NIL )

   FNameSplit( "a/b.c", NIL, @cName )

   s_Check( 'Only cFileName by reference            ', cName, "b" )
   s_Check( 'FNameSplit( 1 ): error                 ', s_ErrorCode( {|| FNameSplit( 1 ) } ), 1102 )
   s_Check( 'FNameSplit(): error                    ', s_ErrorCode( {|| FNameSplit() } ), 1102 )

RETURN

STATIC FUNCTION s_Split( cString )

   LOCAL cPath := NIL
   LOCAL cName := NIL
   LOCAL cExtension := NIL

   FNameSplit( cString, @cPath, @cName, @cExtension )

RETURN cPath + "|" + cName + "|" + cExtension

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
