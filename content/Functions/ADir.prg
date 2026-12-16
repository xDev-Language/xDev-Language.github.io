/*
 * $DOC$
 * $NAME$
 * ADir()
 *
 * $ONELINER$
 * Fill a series of arrays with directory information
 *
 * $SYNTAX$
 * ADir( [cFilespec], [aFilenames], [aSizes], [aDates], [aTimes], [aAttributes] ) --> nFiles
 *
 * $ARGUMENTS$
 * `cFilespec`: the files to find, for example `"*.txt"`. Without it the
 * result is 0.
 *
 * `aFilenames`: the array for the names.
 *
 * `aSizes`: the array for the sizes in bytes.
 *
 * `aDates`: the array for the dates of the last change.
 *
 * `aTimes`: the array for the times of the last change, `"hh:mm:ss"`.
 *
 * `aAttributes`: the array for the attributes. With it hidden and system
 * files and directories are found too.
 *
 * $RETURNS$
 * The number of files found.
 *
 * $DESCRIPTION$
 * ADir() fills arrays that already exist and does not make them longer. So
 * it is called twice: first for the number of files, then with arrays of
 * that length.
 *
 * The same position in each array is the same file. `NIL` in place of an
 * array skips that information.
 *
 * $NOTES$
 * Directory() does the same in one call and returns a ready array. Use it in
 * new programs.
 *
 * `cFilespec` that is not a string, or another argument that is not an
 * array, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * ADir( "adir_*.txt" )            OK
 * AScan( aNames, "adir_two.txt" ) OK
 * size of adir_two.txt            OK
 * ADir( "no_such_*.txt" )         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AScan(), Directory(), File()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nCount, aNames, aSizes

   MemoWrit( "adir_one.txt", "abc", .F. )
   MemoWrit( "adir_two.txt", "abcdef", .F. )

   nCount := ADir( "adir_*.txt" )
   aNames := Array( nCount )
   aSizes := Array( nCount )
   ADir( "adir_*.txt", aNames, aSizes )

   Check( 'ADir( "adir_*.txt" )            ', nCount, 2 )
   Check( 'AScan( aNames, "adir_two.txt" ) ', AScan( aNames, "adir_two.txt" ) > 0, .T. )
   Check( 'size of adir_two.txt            ', aSizes[ AScan( aNames, "adir_two.txt" ) ], 6 )
   Check( 'ADir( "no_such_*.txt" )         ', ADir( "no_such_*.txt" ), 0 )

   FErase( "adir_one.txt" )
   FErase( "adir_two.txt" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
